-- Warehouse Management System
-- 04_business_rules.sql

USE warehouse_management;

-- The system stores supplier details such as supplier name, contact person, phone number, email, and address. Each supplier is assigned a unique Supplier ID.
-- The system maintains warehouse details, including warehouse name, location, and storage capacity. Each warehouse has a unique Warehouse ID.
-- The system stores product information such as product name, category, price, and reorder level. Each product is assigned a unique Product ID.
-- The system tracks the quantity of each product available in different warehouses. A product can be stored in multiple warehouses, but duplicate inventory records for the same product in the same warehouse are not allowed.
-- The system maintains purchase orders associated with suppliers. Each purchase order contains a purchase date and status, which is set to 'Pending' by default.
-- The system records sales details, including product name, warehouse, quantity sold, sales date, and customer name.
-- A database trigger automatically reduces the available inventory quantity whenever a new sales order is inserted.
-- The system identifies products whose available quantity is less than or equal to their reorder level, helping warehouse managers identify products that need restocking.
-- A view named Inventory_Report displays product details, warehouse information, available quantity, price, and total stock value.
-- The system calculates total sales quantities, identifies products with the highest stock, and calculates the total stock value of each warehouse.

SELECT
    p.product_name,
    w.warehouse_name,
    i.quantity,
    p.reorder_level
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
JOIN Warehouses w ON i.warehouse_id = w.warehouse_id
WHERE i.quantity <= p.reorder_level;

CREATE VIEW Inventory_Report AS
SELECT
    p.product_name,
    p.category,
    w.warehouse_name,
    i.quantity,
    p.price,
    (i.quantity * p.price) AS stock_value
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
JOIN Warehouses w ON i.warehouse_id = w.warehouse_id;

SELECT * FROM Inventory_Report;

CALL GetProductStock(1);
