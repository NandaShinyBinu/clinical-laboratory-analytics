
-- ==========================================
-- PROJECT: Clinical Laboratory Analytics
-- STEP 4: INSERT SYNTHETIC DATA
-- ==========================================


-- TABLE 1: LAB TECHNICIANS (10 RECORDS)

INSERT INTO lab_technicians
(technician_id, first_name, last_name, specialization, shift)
VALUES
(1, 'Emily', 'Carter', 'Hematology', 'Morning'),
(2, 'Daniel', 'Smith', 'Clinical Chemistry', 'Evening'),
(3, 'Sophia', 'Johnson', 'Microbiology', 'Morning'),
(4, 'Michael', 'Brown', 'Immunology', 'Night'),
(5, 'Olivia', 'Davis', 'Hematology', 'Evening'),
(6, 'James', 'Wilson', 'Clinical Chemistry', 'Morning'),
(7, 'Ava', 'Miller', 'Molecular Diagnostics', 'Night'),
(8, 'William', 'Taylor', 'Microbiology', 'Evening'),
(9, 'Isabella', 'Anderson', 'Immunology', 'Morning'),
(10, 'Benjamin', 'Thomas', 'Molecular Diagnostics', 'Night');


-- TABLE 2: TEST CATALOG (10 RECORDS)

INSERT INTO test_catalog
(test_id, test_name, test_category, specimen_type,
 standard_cost, expected_turnaround_hours)
VALUES
(1, 'Complete Blood Count', 'Hematology', 'Blood', 25.00, 4),
(2, 'Blood Glucose', 'Biochemistry', 'Blood', 15.00, 2),
(3, 'Lipid Profile', 'Biochemistry', 'Blood', 35.00, 6),
(4, 'Thyroid Function Test', 'Endocrinology', 'Blood', 45.00, 8),
(5, 'Urine Analysis', 'Clinical Pathology', 'Urine', 20.00, 3),
(6, 'Liver Function Test', 'Biochemistry', 'Blood', 40.00, 6),
(7, 'Kidney Function Test', 'Biochemistry', 'Blood', 38.00, 6),
(8, 'Vitamin D Test', 'Immunology', 'Blood', 55.00, 24),
(9, 'HbA1c Test', 'Biochemistry', 'Blood', 30.00, 8),
(10, 'COVID-19 PCR', 'Molecular Diagnostics', 'Swab', 65.00, 12);


-- TABLE 3: SPECIMENS (10 RECORDS)

INSERT INTO specimens
(specimen_id, patient_code, specimen_type,
 collection_date, collection_location)
VALUES
(1, 'PT001', 'Blood', '2026-11-01 08:00:00', 'Collection Room A'),
(2, 'PT002', 'Blood', '2026-11-01 08:30:00', 'Collection Room B'),
(3, 'PT003', 'Urine', '2026-11-01 09:00:00', 'Collection Room A'),
(4, 'PT004', 'Blood', '2026-11-02 08:15:00', 'Collection Room C'),
(5, 'PT005', 'Blood', '2026-11-02 09:00:00', 'Collection Room B'),
(6, 'PT006', 'Blood', '2026-11-03 08:00:00', 'Collection Room A'),
(7, 'PT007', 'Blood', '2026-11-03 10:00:00', 'Collection Room C'),
(8, 'PT008', 'Blood', '2026-11-04 08:30:00', 'Collection Room B'),
(9, 'PT009', 'Swab', '2026-11-04 09:00:00', 'Collection Room A'),
(10, 'PT010', 'Blood', '2026-11-05 08:00:00', 'Collection Room C');


-- TABLE 4: TEST ORDERS (12 RECORDS)

INSERT INTO test_orders
(order_id, specimen_id, test_id, technician_id, order_date, status)
VALUES
(1, 1, 1, 1, '2026-11-01 08:30:00', 'Completed'),
(2, 2, 2, 2, '2026-11-01 09:00:00', 'Completed'),
(3, 3, 5, 3, '2026-11-01 09:30:00', 'Completed'),
(4, 4, 3, 5, '2026-11-02 08:45:00', 'Completed'),
(5, 5, 4, 4, '2026-11-02 09:30:00', 'Completed'),
(6, 6, 6, 6, '2026-11-03 08:30:00', 'Completed'),
(7, 7, 7, 2, '2026-11-03 10:30:00', 'Completed'),
(8, 8, 8, 9, '2026-11-04 09:00:00', 'Completed'),
(9, 9, 10, 7, '2026-11-04 09:30:00', 'Completed'),
(10, 10, 9, 10, '2026-11-05 08:30:00', 'Completed'),
(11, 1, 2, 1, '2026-11-05 10:00:00', 'Pending'),
(12, 2, 3, 5, '2026-11-05 11:00:00', 'Cancelled');


-- TABLE 5: TEST RESULTS (10 RECORDS)

INSERT INTO test_results
(result_id, order_id, result_value, result_unit,
 result_status, completion_date)
VALUES
(1, 1, '7.2', '10^9/L', 'Final', '2026-11-01 11:00:00'),
(2, 2, '98', 'mg/dL', 'Final', '2026-11-01 10:30:00'),
(3, 3, 'Normal', 'Qualitative', 'Final', '2026-11-01 11:00:00'),
(4, 4, '185', 'mg/dL', 'Final', '2026-11-02 14:00:00'),
(5, 5, '3.5', 'mIU/L', 'Final', '2026-11-02 15:30:00'),
(6, 6, '32', 'U/L', 'Final', '2026-11-03 11:30:00'),
(7, 7, '0.9', 'mg/dL', 'Final', '2026-11-03 13:00:00'),
(8, 8, '28', 'ng/mL', 'Final', '2026-11-04 17:00:00'),
(9, 9, 'Negative', 'Qualitative', 'Final', '2026-11-04 13:00:00'),
(10, 10, '5.8', '%', 'Final', '2026-11-05 12:00:00');


-- ==========================================
-- UPDATE SEQUENCES AFTER EXPLICIT IDs
-- ==========================================

SELECT setval(pg_get_serial_sequence('lab_technicians', 'technician_id'),
              (SELECT MAX(technician_id) FROM lab_technicians));

SELECT setval(pg_get_serial_sequence('test_catalog', 'test_id'),
              (SELECT MAX(test_id) FROM test_catalog));

SELECT setval(pg_get_serial_sequence('specimens', 'specimen_id'),
              (SELECT MAX(specimen_id) FROM specimens));

SELECT setval(pg_get_serial_sequence('test_orders', 'order_id'),
              (SELECT MAX(order_id) FROM test_orders));

SELECT setval(pg_get_serial_sequence('test_results', 'result_id'),
              (SELECT MAX(result_id) FROM test_results));

-- ==========================================
-- END OF DATA INSERTION
-- ==========================================
