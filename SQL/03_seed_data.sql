-- Warehouse Management System
-- 03_seed_data.sql
-- Run on a fresh database. The sales inserts activate the stock reduction trigger.

USE warehouse_management;

INSERT INTO Suppliers
(supplier_name, contact_person, phone, email, address)
VALUES
('ABC Traders', 'Rahul', '9876543210', 'abc@gmail.com', 'Hyderabad'),
('Global Supplies', 'Priya', '9876543211', 'global@gmail.com', 'Bangalore'),
('Tech Distributors', 'Amit', '9876543212', 'tech@gmail.com', 'Mumbai');

INSERT INTO Warehouses (warehouse_name, location, capacity)
VALUES
('Main Warehouse', 'Hyderabad', 10000),
('North Warehouse', 'Delhi', 5000),
('South Warehouse', 'Chennai', 7000);

INSERT INTO Products
(product_name, category, price, reorder_level)
VALUES
('Laptop', 'Electronics', 55000, 10),
('Mouse', 'Electronics', 500, 20),
('Keyboard', 'Electronics', 1200, 15),
('Chair', 'Furniture', 4500, 8),
('Desk', 'Furniture', 8000, 5);

INSERT INTO Inventory (product_id, warehouse_id, quantity)
VALUES
(1, 1, 15),
(2, 1, 50),
(3, 1, 12),
(4, 2, 6),
(5, 2, 20),
(1, 3, 8),
(2, 3, 30);

INSERT INTO Purchase_Orders
(supplier_id, purchase_date, status)
VALUES
(1, '2026-11-20', 'Completed'),
(2, '2026-11-22', 'Pending'),
(3, '2026-11-25', 'Completed');

INSERT INTO Purchase_Order_Items
(purchase_id, product_id, quantity, unit_price)
VALUES
(1, 1, 10, 52000),
(1, 2, 30, 450),
(2, 3, 20, 1000),
(3, 4, 10, 4000);

INSERT INTO Sales_Orders
(product_id, warehouse_id, quantity, sales_date, customer_name)
VALUES
(1, 1, 2, '2026-11-27', 'Customer A'),
(2, 1, 5, '2026-11-28', 'Customer B'),
(3, 1, 3, '2026-11-29', 'Customer C'),
(4, 2, 1, '2026-11-30', 'Customer D');
