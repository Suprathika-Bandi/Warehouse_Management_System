-- Warehouse Management System
-- 02_triggers_and_procedures.sql

USE warehouse_management;

DELIMITER //

CREATE PROCEDURE GetProductStock(IN pid INT)
BEGIN
    SELECT
        p.product_name,
        w.warehouse_name,
        i.quantity
    FROM Inventory i
    JOIN Products p ON i.product_id = p.product_id
    JOIN Warehouses w ON i.warehouse_id = w.warehouse_id
    WHERE p.product_id = pid;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER ReduceStockAfterSale
AFTER INSERT ON Sales_Orders
FOR EACH ROW
BEGIN
    UPDATE Inventory
    SET quantity = quantity - NEW.quantity
    WHERE product_id = NEW.product_id
      AND warehouse_id = NEW.warehouse_id;
END //

DELIMITER ;
