CREATE DATABASE BrickFactoryDB;
USE BrickFactoryDB;


CREATE TABLE Suppliers (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    city VARCHAR(50)
);

DESCRIBE Suppliers;



-- =====================================================
-- BRICK FACTORY DATABASE PROJECT
-- Database: BrickFactoryDB
-- MySQL 8.4 / AWS RDS
-- =====================================================

CREATE DATABASE IF NOT EXISTS BrickFactoryDB;
USE BrickFactoryDB;



-- =====================================================
-- 2. RAW MATERIAL
-- =====================================================

CREATE TABLE Raw_Material (
    material_id INT AUTO_INCREMENT PRIMARY KEY,
    material_name VARCHAR(100) NOT NULL UNIQUE,
    unit VARCHAR(30) NOT NULL
);


-- =====================================================
-- 3. PURCHASES
-- =====================================================

CREATE TABLE Purchases (
    purchase_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT NOT NULL,
    material_id INT NOT NULL,
    purchase_date DATE NOT NULL,
    qty_ordered DECIMAL(12,2) NOT NULL,
    qty_received DECIMAL(12,2) NOT NULL,
    qty_accepted DECIMAL(12,2) NOT NULL,
    total_amount DECIMAL(12,2) NOT NULL,
    refund_amount DECIMAL(12,2) DEFAULT 0,

    FOREIGN KEY (supplier_id)
        REFERENCES Suppliers(supplier_id),

    FOREIGN KEY (material_id)
        REFERENCES Raw_Material(material_id),

    CHECK (qty_ordered > 0),
    CHECK (qty_received >= 0),
    CHECK (qty_accepted >= 0),
    CHECK (qty_received <= qty_ordered),
    CHECK (qty_accepted <= qty_received),
    CHECK (total_amount >= 0),
    CHECK (refund_amount >= 0)
);


-- =====================================================
-- 4. FAMILIES
-- =====================================================

CREATE TABLE Families (
    family_id INT AUTO_INCREMENT PRIMARY KEY,
    family_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL
);


-- =====================================================
-- 5. MANUFACTURING SEASONS
-- =====================================================

CREATE TABLE Manufacturing_Seasons (
    season_id INT AUTO_INCREMENT PRIMARY KEY,
    season_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    rate_per_brick DECIMAL(8,2) NOT NULL,

    CHECK (end_date >= start_date),
    CHECK (rate_per_brick > 0)
);


-- =====================================================
-- 6. DAILY PRODUCTION
-- =====================================================

CREATE TABLE Daily_Production (
    production_id INT AUTO_INCREMENT PRIMARY KEY,
    family_id INT NOT NULL,
    season_id INT NOT NULL,
    production_date DATE NOT NULL,
    quantity_produced INT NOT NULL,

    FOREIGN KEY (family_id)
        REFERENCES Families(family_id),

    FOREIGN KEY (season_id)
        REFERENCES Manufacturing_Seasons(season_id),

    CHECK (quantity_produced > 0),

    UNIQUE (family_id, season_id, production_date)
);


-- =====================================================
-- 7. KILN ROUNDS
-- =====================================================

CREATE TABLE Kiln_Rounds (
    round_id INT AUTO_INCREMENT PRIMARY KEY,
    total_bricks_loaded INT NOT NULL,
    coal_quantity_used DECIMAL(12,2) NOT NULL,
    season_id INT NOT NULL,

    FOREIGN KEY (season_id)
        REFERENCES Manufacturing_Seasons(season_id),

    CHECK (total_bricks_loaded > 0),
    CHECK (total_bricks_loaded <= 750000),
    CHECK (coal_quantity_used >= 0)
);


-- =====================================================
-- 8. CUSTOMERS
-- =====================================================

CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_type VARCHAR(50) NOT NULL,
    contact_number VARCHAR(15) NOT NULL,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,

    CHECK (
        customer_type IN (
            'Builder',
            'Contractor',
            'Construction Company',
            'Individual',
            'Government'
        )
    )
);


-- =====================================================
-- 9. ORDERS
-- =====================================================

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    quantity_ordered INT NOT NULL,
    price_per_brick DECIMAL(8,2) NOT NULL,
    transport_charge DECIMAL(12,2) DEFAULT 0,
    advance_amount DECIMAL(12,2) NOT NULL,
    total_amount DECIMAL(14,2) NOT NULL,
    total_paid DECIMAL(14,2) NOT NULL,
    balance_due DECIMAL(14,2) NOT NULL,
    transport_mode VARCHAR(30) NOT NULL,

    FOREIGN KEY (customer_id)
        REFERENCES Customers(customer_id),

    CHECK (quantity_ordered > 0),
    CHECK (price_per_brick > 0),
    CHECK (transport_charge >= 0),
    CHECK (advance_amount > 0),
    CHECK (total_amount >= 0),
    CHECK (total_paid >= advance_amount),
    CHECK (balance_due >= 0),

    CHECK (
        transport_mode IN (
            'Factory Vehicle',
            'Customer Vehicle'
        )
    )
);


-- =====================================================
-- 10. DISPATCHES
-- =====================================================

CREATE TABLE Dispatches (
    dispatch_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    challan_number VARCHAR(50) NOT NULL UNIQUE,
    dispatch_date DATE NOT NULL,
    quantity_dispatched INT NOT NULL,
    vehicle_number VARCHAR(30) NOT NULL,
    driver_name VARCHAR(100) NOT NULL,

    FOREIGN KEY (order_id)
        REFERENCES Orders(order_id),

    CHECK (quantity_dispatched > 0)
);


-- =====================================================
-- SAMPLE MASTER DATA
-- =====================================================


-- SUPPLIERS

INSERT INTO Suppliers
(supplier_name, contact_number, address)
VALUES
('Patel Soil Suppliers', '9876500001', 'Ahmedabad'),
('Shree Clay Traders', '9876500002', 'Gandhinagar'),
('Gujarat Chaff Suppliers', '9876500003', 'Mehsana'),
('Coal India Traders', '9876500004', 'Surat'),
('Mahadev Raw Materials', '9876500005', 'Vadodara');


-- RAW MATERIAL

INSERT INTO Raw_Material
(material_name, unit)
VALUES
('Black Soil', 'Tonnes'),
('Red Soil', 'Tonnes'),
('Yellow Soil', 'Tonnes'),
('Chaff', 'Tonnes'),
('Coal', 'Tonnes');


-- FAMILIES

INSERT INTO Families
(family_name, contact_number, address)
VALUES
('Sharma Family', '9876510001', 'Ahmedabad'),
('Patel Family', '9876510002', 'Mehsana'),
('Yadav Family', '9876510003', 'Gandhinagar'),
('Verma Family', '9876510004', 'Anand'),
('Singh Family', '9876510005', 'Vadodara');


-- MANUFACTURING SEASONS

INSERT INTO Manufacturing_Seasons
(season_name, start_date, end_date, rate_per_brick)
VALUES
('Season 2022', '2022-10-01', '2023-05-31', 1.20),
('Season 2023', '2023-10-01', '2024-05-31', 1.25),
('Season 2024', '2024-10-01', '2025-05-31', 1.30),
('Season 2025', '2025-10-01', '2026-05-31', 1.35),
('Season 2026', '2026-10-01', '2027-05-31', 1.40);


-- CUSTOMERS

INSERT INTO Customers
(customer_name, customer_type, contact_number, address, city)
VALUES
('ABC Builders', 'Builder', '9898000001', 'SG Highway', 'Ahmedabad'),
('Patel Construction', 'Contractor', '9898000002', 'Sector 10', 'Gandhinagar'),
('Royal Infrastructure', 'Construction Company', '9898000003', 'Ring Road', 'Surat'),
('Rahul Shah', 'Individual', '9898000004', 'Satellite', 'Ahmedabad'),
('Government Works Department', 'Government', '9898000005', 'Civil Lines', 'Vadodara');


-- =====================================================
-- SAMPLE TRANSACTION DATA
-- =====================================================


-- PURCHASES (10 RECORDS)

INSERT INTO Purchases
(supplier_id, material_id, purchase_date,
 qty_ordered, qty_received, qty_accepted,
 total_amount, refund_amount)
VALUES
(1, 1, '2026-01-01', 100, 100, 98, 50000, 1000),
(1, 2, '2026-01-05', 120, 120, 118, 60000, 1000),
(1, 3, '2026-01-10', 90, 90, 90, 45000, 0),
(2, 1, '2026-01-15', 110, 110, 108, 55000, 1000),
(2, 2, '2026-01-20', 130, 130, 130, 65000, 0),
(3, 4, '2026-01-25', 80, 80, 78, 40000, 1000),
(3, 4, '2026-02-01', 100, 100, 100, 50000, 0),
(4, 5, '2026-02-05', 150, 150, 148, 90000, 1200),
(4, 5, '2026-02-10', 140, 140, 140, 84000, 0),
(5, 3, '2026-02-15', 100, 100, 98, 50000, 1000);


-- DAILY PRODUCTION (10 RECORDS)

INSERT INTO Daily_Production
(family_id, season_id, production_date, quantity_produced)
VALUES
(1, 5, '2026-10-05', 12000),
(2, 5, '2026-10-05', 11000),
(3, 5, '2026-10-06', 10000),
(4, 5, '2026-10-06', 12500),
(5, 5, '2026-10-07', 11500),
(1, 5, '2026-10-08', 13000),
(2, 5, '2026-10-08', 12000),
(3, 5, '2026-10-09', 10500),
(4, 5, '2026-10-09', 11000),
(5, 5, '2026-10-10', 12500);


-- KILN ROUNDS (10 RECORDS)

INSERT INTO Kiln_Rounds
(total_bricks_loaded, coal_quantity_used, season_id)
VALUES
(700000, 120, 1),
(720000, 125, 1),
(710000, 122, 2),
(730000, 130, 2),
(700000, 118, 3),
(740000, 135, 3),
(725000, 128, 4),
(750000, 140, 4),
(715000, 125, 5),
(735000, 132, 5);


-- ORDERS (10 RECORDS)

INSERT INTO Orders
(customer_id, order_date, quantity_ordered,
 price_per_brick, transport_charge, advance_amount,
 total_amount, total_paid, balance_due, transport_mode)
VALUES
(1, '2026-10-11', 20000, 8.00, 3000, 50000, 163000, 100000, 63000, 'Factory Vehicle'),
(2, '2026-10-12', 25000, 8.00, 4000, 60000, 204000, 120000, 84000, 'Factory Vehicle'),
(3, '2026-10-13', 30000, 8.50, 5000, 70000, 260000, 150000, 110000, 'Factory Vehicle'),
(4, '2026-10-14', 10000, 9.00, 0, 30000, 90000, 90000, 0, 'Customer Vehicle'),
(5, '2026-10-15', 40000, 8.00, 6000, 100000, 326000, 200000, 126000, 'Factory Vehicle'),
(1, '2026-10-16', 15000, 8.50, 2500, 40000, 130000, 80000, 50000, 'Factory Vehicle'),
(2, '2026-10-17', 18000, 8.00, 3000, 40000, 147000, 90000, 57000, 'Factory Vehicle'),
(3, '2026-10-18', 22000, 8.50, 3500, 50000, 190500, 100000, 90500, 'Factory Vehicle'),
(4, '2026-10-19', 12000, 9.00, 0, 30000, 108000, 60000, 48000, 'Customer Vehicle'),
(5, '2026-10-20', 35000, 8.00, 5000, 80000, 285000, 180000, 105000, 'Factory Vehicle');


-- DISPATCHES (10 RECORDS)

INSERT INTO Dispatches
(order_id, challan_number, dispatch_date,
 quantity_dispatched, vehicle_number, driver_name)
VALUES
(1, 'CH-001', '2026-10-12', 20000, 'GJ01AB1234', 'Ramesh Patel'),
(2, 'CH-002', '2026-10-13', 25000, 'GJ01CD5678', 'Suresh Sharma'),
(3, 'CH-003', '2026-10-14', 15000, 'GJ02EF9012', 'Mahesh Yadav'),
(3, 'CH-004', '2026-10-15', 15000, 'GJ02EF9012', 'Mahesh Yadav'),
(4, 'CH-005', '2026-10-15', 10000, 'CUSTOMER', 'Customer Vehicle'),
(5, 'CH-006', '2026-10-16', 20000, 'GJ03GH3456', 'Amit Singh'),
(5, 'CH-007', '2026-10-17', 20000, 'GJ03GH3456', 'Amit Singh'),
(6, 'CH-008', '2026-10-17', 15000, 'GJ01AB1234', 'Ramesh Patel'),
(7, 'CH-009', '2026-10-18', 18000, 'GJ01CD5678', 'Suresh Sharma'),
(8, 'CH-010', '2026-10-19', 22000, 'GJ02EF9012', 'Mahesh Yadav');


-- =====================================================
-- VERIFICATION
-- =====================================================

SHOW TABLES;

SELECT * FROM Suppliers;
SELECT * FROM Raw_Material;
SELECT * FROM Purchases;
SELECT * FROM Families;
SELECT * FROM Manufacturing_Seasons;
SELECT * FROM Daily_Production;
SELECT * FROM Kiln_Rounds;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Dispatches;


-- CHECK RECORD COUNTS IN ALL TABLES

SELECT 'Suppliers' AS Table_Name, COUNT(*) AS Total_Records FROM Suppliers
UNION ALL
SELECT 'Raw_Material', COUNT(*) FROM Raw_Material
UNION ALL
SELECT 'Purchases', COUNT(*) FROM Purchases
UNION ALL
SELECT 'Families', COUNT(*) FROM Families
UNION ALL
SELECT 'Manufacturing_Seasons', COUNT(*) FROM Manufacturing_Seasons
UNION ALL
SELECT 'Daily_Production', COUNT(*) FROM Daily_Production
UNION ALL
SELECT 'Kiln_Rounds', COUNT(*) FROM Kiln_Rounds
UNION ALL
SELECT 'Customers', COUNT(*) FROM Customers
UNION ALL
SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL
SELECT 'Dispatches', COUNT(*) FROM Dispatches;


SELECT
    C.customer_name,
    O.order_id,
    O.quantity_ordered,
    O.total_amount,
    O.balance_due
FROM Customers C
INNER JOIN Orders O
ON C.customer_id = O.customer_id;  
