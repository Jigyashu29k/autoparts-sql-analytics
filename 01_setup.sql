-- Run once in a new, empty MySQL 8 schema.
-- Create tables

-- Customer Table
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20)
);

-- Staff Table
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    role VARCHAR(30),
    email VARCHAR(100) UNIQUE
);

-- Part Table
CREATE TABLE Part (
    part_id INT AUTO_INCREMENT PRIMARY KEY,
    part_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL,
    brand VARCHAR(50),
    warranty_months INT CHECK (warranty_months >= 0)
);

-- Supplier Table
CREATE TABLE Supplier (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20)
);

-- VehicleModel Table
CREATE TABLE VehicleModel (
    model_id INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(50),
    model VARCHAR(50),
    year_from INT,
    year_to INT,
    engine_code VARCHAR(30)
);

-- Inventory Table
CREATE TABLE Inventory (
    part_id INT PRIMARY KEY,
    qty_on_hand INT NOT NULL,
    reorder_level INT NOT NULL,
    location_code VARCHAR(20),
    FOREIGN KEY (part_id) REFERENCES Part(part_id)
);

-- SalesOrder Table
CREATE TABLE SalesOrder (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE NOT NULL,
    status VARCHAR(20),
    customer_id INT,
    staff_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id)
);

-- SalesOrderLine Table
CREATE TABLE SalesOrderLine (
    order_id INT,
    part_id INT,
    quantity INT NOT NULL,
    sell_price_each DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (order_id, part_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder(order_id),
    FOREIGN KEY (part_id) REFERENCES Part(part_id)
);

-- PartSupplier Table (Many-to-Many)
CREATE TABLE PartSupplier (
    part_id INT,
    supplier_id INT,
    supplier_part_no VARCHAR(50),
    cost_price DECIMAL(10,2),
    lead_time_days INT,
    PRIMARY KEY (part_id, supplier_id),
    FOREIGN KEY (part_id) REFERENCES Part(part_id),
    FOREIGN KEY (supplier_id) REFERENCES Supplier(supplier_id)
);

-- PartCompatibility Table (Many-to-Many)
CREATE TABLE PartCompatibility (
    part_id INT,
    model_id INT,
    PRIMARY KEY (part_id, model_id),
    FOREIGN KEY (part_id) REFERENCES Part(part_id),
    FOREIGN KEY (model_id) REFERENCES VehicleModel(model_id)
);

-- Insert sample data

-- Customers
INSERT INTO Customer (first_name, last_name, email, phone) VALUES
('Amit', 'Sharma', 'amit@example.com', NULL),
('Sara', 'Lee', 'sara@example.com', NULL),
('John', 'Brown', 'john@example.com', NULL);

-- Staff
INSERT INTO Staff (first_name, last_name, role, email) VALUES
('Mark', 'Taylor', 'Manager', 'mark@example.com'),
('Nina', 'Patel', 'Sales', 'nina@example.com');

-- Parts
INSERT INTO Part (part_name, category, unit_price, brand, warranty_months) VALUES
('Brake Pad Set', 'Brakes', 79.99, 'Bosch', 12),
('Oil Filter', 'Engine', 15.50, 'Ryco', 6),
('Car Battery', 'Electrical', 180.00, 'Exide', 24),
('Air Filter', 'Engine', 22.00, 'Bosch', 6),
('Spark Plug', 'Engine', 12.00, 'NGK', 12);

-- Inventory
INSERT INTO Inventory VALUES
(1, 10, 5, 'A1'),
(2, 25, 10, 'A2'),
(3, 4, 6, 'B1'),
(4, 30, 10, 'A3'),
(5, 50, 20, 'A4');

-- Suppliers
INSERT INTO Supplier (supplier_name, email, phone) VALUES
('AutoSupply Co', 'auto@example.com', NULL),
('FastParts Ltd', 'fast@example.com', NULL),
('CarParts Hub', 'hub@example.com', NULL);

-- PartSupplier
INSERT INTO PartSupplier VALUES
(1, 1, 'BP100', 50.00, 3),
(2, 2, 'OF200', 9.00, 2),
(3, 3, 'CB300', 140.00, 5),
(4, 1, 'AF400', 14.00, 3),
(5, 2, 'SP500', 6.00, 2);

-- VehicleModel
INSERT INTO VehicleModel (make, model, year_from, year_to, engine_code) VALUES
('Toyota', 'Corolla', 2015, 2020, '1.8L'),
('Honda', 'Civic', 2016, 2021, '2.0L'),
('Mazda', '3', 2014, 2019, '2.0L');

-- PartCompatibility
INSERT INTO PartCompatibility VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 3),
(5, 2),
(1, 3),
(2, 2),
(4, 1);

-- SalesOrders
INSERT INTO SalesOrder (order_date, status, customer_id, staff_id) VALUES
('2025-10-01', 'Completed', 1, 1),
('2025-10-02', 'Completed', 2, 2),
('2025-10-03', 'Pending', 3, 1);

-- SalesOrderLine
INSERT INTO SalesOrderLine VALUES
(1, 1, 2, 79.99),
(1, 2, 1, 15.50),
(2, 3, 1, 180.00),
(2, 5, 4, 12.00),
(3, 4, 2, 22.00),
(3, 2, 3, 15.50);

CREATE VIEW OrderTotals AS
SELECT so.order_id,
       SUM(sol.quantity * sol.sell_price_each) AS total_value
FROM SalesOrder so
JOIN SalesOrderLine sol ON so.order_id = sol.order_id
GROUP BY so.order_id;
CREATE INDEX idx_order_status_date ON SalesOrder(status, order_date);
