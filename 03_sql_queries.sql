SELECT
    o.order_id,
    s.patient_code,
    t.test_name,
    t.test_category,
    l.first_name || ' ' || l.last_name AS technician_name,
    o.order_date,
    o.status
FROM test_orders o
JOIN specimens s
    ON o.specimen_id = s.specimen_id
JOIN test_catalog t
    ON o.test_id = t.test_id
JOIN lab_technicians l
    ON o.technician_id = l.technician_id
ORDER BY o.order_id;


SELECT
    COUNT(*) AS total_orders
FROM test_orders;


SELECT
    status,
    COUNT(*) AS total_orders
FROM test_orders
GROUP BY status
ORDER BY total_orders DESC;


SELECT
    t.test_name,
    COUNT(o.order_id) AS number_of_orders
FROM test_catalog t
JOIN test_orders o
    ON t.test_id = o.test_id
GROUP BY t.test_name
ORDER BY number_of_orders DESC, t.test_name;



SELECT
    t.test_name,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM
                (r.completion_date - o.order_date)
            ) / 3600
        )::NUMERIC,
        2
    ) AS average_turnaround_hours
FROM test_orders o
JOIN test_results r
    ON o.order_id = r.order_id
JOIN test_catalog t
    ON o.test_id = t.test_id
WHERE o.status = 'Completed'
GROUP BY t.test_name
ORDER BY average_turnaround_hours DESC;



SELECT
    l.technician_id,
    l.first_name || ' ' || l.last_name AS technician_name,
    l.specialization,
    l.shift,
    COUNT(o.order_id) AS total_assigned_orders
FROM lab_technicians l
LEFT JOIN test_orders o
    ON l.technician_id = o.technician_id
GROUP BY
    l.technician_id,
    l.first_name,
    l.last_name,
    l.specialization,
    l.shift
ORDER BY total_assigned_orders DESC;



SELECT
    t.test_category,
    COUNT(o.order_id) AS total_tests,
    SUM(t.standard_cost) AS total_standard_cost,
    ROUND(AVG(t.standard_cost), 2) AS average_test_cost
FROM test_catalog t
JOIN test_orders o
    ON t.test_id = o.test_id
GROUP BY t.test_category
ORDER BY total_standard_cost DESC;




SELECT
    o.order_id,
    t.test_name,
    t.expected_turnaround_hours,
    ROUND(
        (EXTRACT(EPOCH FROM
            (r.completion_date - o.order_date)
        ) / 3600)::NUMERIC,
        2
    ) AS actual_turnaround_hours
FROM test_orders o
JOIN test_catalog t
    ON o.test_id = t.test_id
JOIN test_results r
    ON o.order_id = r.order_id
WHERE
    EXTRACT(EPOCH FROM
        (r.completion_date - o.order_date)
    ) / 3600 > t.expected_turnaround_hours
ORDER BY actual_turnaround_hours DESC;



SELECT
    COUNT(*) AS completed_tests,
    ROUND(
        AVG(
            EXTRACT(EPOCH FROM
                (r.completion_date - o.order_date)
            ) / 3600
        )::NUMERIC,
        2
    ) AS overall_average_turnaround_hours
FROM test_orders o
JOIN test_results r
    ON o.order_id = r.order_id
WHERE o.status = 'Completed';


ALTER TABLE test_orders
ADD COLUMN priority VARCHAR(20) DEFAULT 'Normal'
CHECK (priority IN ('Normal', 'Urgent'));


UPDATE test_orders
SET priority = 'Urgent'
WHERE order_id = 11;


SELECT
    order_id,
    status,
    priority
FROM test_orders
ORDER BY order_id;