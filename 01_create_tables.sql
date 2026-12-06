
-- ==========================================
-- PROJECT: Clinical Laboratory Analytics
-- STEP 3: CREATE DATABASE TABLES
-- ==========================================

-- TABLE 1: LAB TECHNICIANS

CREATE TABLE lab_technicians (
    technician_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    shift VARCHAR(20) NOT NULL
        CHECK (shift IN ('Morning', 'Evening', 'Night'))
);


-- TABLE 2: TEST CATALOG

CREATE TABLE test_catalog (
    test_id SERIAL PRIMARY KEY,
    test_name VARCHAR(100) NOT NULL,
    test_category VARCHAR(50) NOT NULL,
    specimen_type VARCHAR(50) NOT NULL,
    standard_cost NUMERIC(10,2) NOT NULL
        CHECK (standard_cost >= 0),
    expected_turnaround_hours INTEGER NOT NULL
        CHECK (expected_turnaround_hours > 0)
);


-- TABLE 3: SPECIMENS

CREATE TABLE specimens (
    specimen_id SERIAL PRIMARY KEY,
    patient_code VARCHAR(20) NOT NULL,
    specimen_type VARCHAR(50) NOT NULL,
    collection_date TIMESTAMP NOT NULL,
    collection_location VARCHAR(100) NOT NULL
);


-- TABLE 4: TEST ORDERS

CREATE TABLE test_orders (
    order_id SERIAL PRIMARY KEY,

    specimen_id INTEGER NOT NULL,
    test_id INTEGER NOT NULL,
    technician_id INTEGER NOT NULL,

    order_date TIMESTAMP NOT NULL,

    status VARCHAR(20) NOT NULL
        CHECK (status IN ('Completed', 'Pending', 'Cancelled')),

    CONSTRAINT fk_specimen
        FOREIGN KEY (specimen_id)
        REFERENCES specimens(specimen_id),

    CONSTRAINT fk_test
        FOREIGN KEY (test_id)
        REFERENCES test_catalog(test_id),

    CONSTRAINT fk_technician
        FOREIGN KEY (technician_id)
        REFERENCES lab_technicians(technician_id)
);


-- TABLE 5: TEST RESULTS

CREATE TABLE test_results (
    result_id SERIAL PRIMARY KEY,

    order_id INTEGER NOT NULL UNIQUE,

    result_value VARCHAR(100) NOT NULL,
    result_unit VARCHAR(30) NOT NULL,

    result_status VARCHAR(30) NOT NULL,

    completion_date TIMESTAMP NOT NULL,

    CONSTRAINT fk_order
        FOREIGN KEY (order_id)
        REFERENCES test_orders(order_id)
);


-- ==========================================
-- END OF TABLE CREATION
-- ==========================================
