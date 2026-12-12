-- Warehouse Management System
-- 05_analytical_queries.sql

USE warehouse_management;

SELECT * FROM Products;

SELECT * FROM Suppliers;

SELECT * FROM Products
WHERE price > 1000;

SELECT * FROM Products
ORDER BY product_name ASC;

SELECT COUNT(*) AS total_products
FROM Products;

SELECT SUM(quantity) AS total_stock
FROM Inventory;

SELECT AVG(price) AS average_price
FROM Products;

SELECT
    p.product_name,
    w.warehouse_name,
    i.quantity
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
JOIN Warehouses w ON i.warehouse_id = w.warehouse_id;

SELECT
    po.purchase_id,
    s.supplier_name,
    p.product_name,
    poi.quantity,
    poi.unit_price
FROM Purchase_Orders po
JOIN Suppliers s ON po.supplier_id = s.supplier_id
JOIN Purchase_Order_Items poi ON po.purchase_id = poi.purchase_id
JOIN Products p ON poi.product_id = p.product_id;

SELECT
    so.sales_id,
    p.product_name,
    w.warehouse_name,
    so.quantity,
    so.customer_name,
    so.sales_date
FROM Sales_Orders so
JOIN Products p ON so.product_id = p.product_id
JOIN Warehouses w ON so.warehouse_id = w.warehouse_id;

SELECT
    p.product_name,
    SUM(i.quantity) AS total_quantity
FROM Products p
JOIN Inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC;

    w.warehouse_name,
    SUM(i.quantity * p.price) AS total_stock_value
FROM Inventory i
JOIN Products p ON i.product_id = p.product_id
JOIN Warehouses w ON i.warehouse_id = w.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name;

SELECT
    p.product_name,
    SUM(so.quantity) AS total_sold
FROM Sales_Orders so
JOIN Products p ON so.product_id = p.product_id
GROUP BY p.product_id, p.product_name;

SELECT *
FROM Purchase_Orders
WHERE status = 'Pending';
