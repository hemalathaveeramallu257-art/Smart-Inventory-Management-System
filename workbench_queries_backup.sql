CREATE DATABASE smart_inventory;

USE smart_inventory;

CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);






CREATE TABLE warehouses (
    warehouse_id INT PRIMARY KEY AUTO_INCREMENT,
    warehouse_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    stock_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    safety_stock INT NOT NULL DEFAULT 5,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    UNIQUE (product_id, warehouse_id),
    CHECK (stock_on_hand >= 0),
    CHECK (reorder_level >= 0),
    CHECK (safety_stock >= 0)
);


CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    warehouse_id INT NOT NULL,
    total_amount DECIMAL(12,2) DEFAULT 0,
    status VARCHAR(20) DEFAULT 'PENDING',
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);


CREATE TABLE sales_details (
    sale_detail_id INT PRIMARY KEY AUTO_INCREMENT,
    sale_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (sale_id) REFERENCES sales(sale_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CHECK (quantity > 0),
    CHECK (unit_price >= 0)
);

CREATE TABLE purchase_orders (
    po_id INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    order_date DATE NOT NULL,
    expected_date DATE,
    actual_date DATE,
    status VARCHAR(30) DEFAULT 'PENDING',
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id)
);



CREATE TABLE purchase_order_items (
    po_item_id INT PRIMARY KEY AUTO_INCREMENT,
    po_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_ordered INT NOT NULL,
    quantity_received INT DEFAULT 0,
    unit_cost DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (po_id) REFERENCES purchase_orders(po_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    UNIQUE (po_id, product_id),
    CHECK (quantity_ordered > 0),
    CHECK (quantity_received >= 0),
    CHECK (quantity_received <= quantity_ordered)
);



CREATE TABLE stock_transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    movement_type VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    reference_type VARCHAR(30),
    reference_id INT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CHECK (movement_type IN ('IN', 'OUT')),
    CHECK (quantity > 0)
);






INSERT INTO categories (category_name)
VALUES
('Electronics'),
('Computers'),
('Mobile Accessories'),
('Home Appliances'),
('Networking');




INSERT INTO suppliers
(supplier_name, email, phone, city, lead_time_days)
VALUES
('Tech Solutions', 'tech@gmail.com', '9876500001', 'Hyderabad', 4),
('Digital World', 'digital@gmail.com', '9876500002', 'Chennai', 6),
('Smart Electronics', 'smart@gmail.com', '9876500003', 'Bangalore', 5),
('Global Gadgets', 'global@gmail.com', '9876500004', 'Mumbai', 8),
('Prime Distributors', 'prime@gmail.com', '9876500005', 'Delhi', 7);

INSERT INTO warehouses
(warehouse_name, city)
VALUES
('Hyderabad Central Warehouse', 'Hyderabad'),
('Chennai Main Warehouse', 'Chennai'),
('Bangalore Distribution Center', 'Bangalore');


INSERT INTO products
(product_name, category_id, supplier_id, unit_price, unit_cost)
VALUES
('Dell Laptop', 2, 1, 65000, 52000),
('HP Laptop', 2, 2, 60000, 48000),
('Samsung Mobile', 1, 3, 30000, 24000),
('iPhone', 1, 4, 80000, 68000),
('Wireless Mouse', 3, 1, 800, 400),
('Keyboard', 3, 2, 1500, 900),
('Smart TV', 4, 3, 45000, 35000),
('WiFi Router', 5, 4, 2500, 1600),
('Bluetooth Speaker', 3, 5, 3000, 1800),
('Washing Machine', 4, 5, 28000, 22000);

INSERT INTO sales
(customer_name, sale_date, warehouse_id,
 total_amount, status)
VALUES
('Rahul', '2026-11-10 10:30:00', 1, 505000, 'COMPLETED'),
('Priya', '2026-11-12 14:15:00', 1, 60000, 'COMPLETED'),
('Arun', '2026-11-15 11:00:00', 2, 0, 'PENDING');



INSERT INTO sales_details
(sale_id, product_id, quantity, unit_price)
VALUES
(1, 1, 5, 65000),
(1, 2, 3, 60000),
(2, 3, 2, 30000);



INSERT INTO purchase_orders
(supplier_id, warehouse_id, order_date,
 expected_date, actual_date, status)
VALUES
(4, 2, '2026-11-05', '2026-11-13',
 '2026-11-12', 'RECEIVED'),

(1, 2, '2026-11-08', '2026-11-15',
 '2026-11-15', 'RECEIVED'),

(3, 3, '2026-11-20', '2026-11-25',
 NULL, 'PENDING');
 
 
 
 INSERT INTO purchase_order_items
(po_id, product_id, quantity_ordered,
 quantity_received, unit_cost)
VALUES
(1, 4, 20, 20, 68000),
(2, 5, 15, 15, 400),
(3, 7, 30, 0, 35000);


INSERT INTO stock_transactions
(product_id, warehouse_id, movement_type,
 quantity, reference_type, reference_id)
VALUES
(1, 1, 'IN', 30, 'OPENING_BALANCE', NULL),
(2, 1, 'IN', 20, 'OPENING_BALANCE', NULL),
(3, 1, 'IN', 15, 'OPENING_BALANCE', NULL),
(4, 2, 'IN', 10, 'OPENING_BALANCE', NULL),
(5, 2, 'IN', 8, 'OPENING_BALANCE', NULL),
(6, 2, 'IN', 40, 'OPENING_BALANCE', NULL),
(7, 3, 'IN', 18, 'OPENING_BALANCE', NULL),
(8, 3, 'IN', 50, 'OPENING_BALANCE', NULL),
(9, 3, 'IN', 35, 'OPENING_BALANCE', NULL),
(10, 1, 'IN', 12, 'OPENING_BALANCE', NULL);


INSERT INTO stock_transactions
(product_id, warehouse_id, movement_type,
 quantity, reference_type, reference_id)
VALUES
(1, 1, 'OUT', 5, 'SALE', 1),
(2, 1, 'OUT', 3, 'SALE', 1),
(3, 1, 'OUT', 2, 'SALE', 2);

INSERT INTO stock_transactions
(product_id, warehouse_id, movement_type,
 quantity, reference_type, reference_id)
VALUES
(4, 2, 'IN', 20, 'PURCHASE', 1),
(5, 2, 'IN', 15, 'PURCHASE', 2);


SELECT COUNT(*) FROM categories;

SELECT COUNT(*) FROM suppliers;

SELECT COUNT(*) FROM warehouses;

SELECT COUNT(*) FROM products;

SELECT COUNT(*) FROM inventory;

SELECT COUNT(*) FROM sales;

SELECT COUNT(*) FROM sales_details;

SELECT COUNT(*) FROM purchase_orders;

SELECT COUNT(*) FROM purchase_order_items;

SELECT COUNT(*) FROM stock_transactions;




SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.unit_price,
    p.unit_cost
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
JOIN suppliers s
    ON p.supplier_id = s.supplier_id;
    
    SELECT
    p.product_name,
    w.warehouse_name,
    st.movement_type,
    st.quantity,
    st.reference_type,
    st.transaction_date
FROM stock_transactions st
JOIN products p
    ON st.product_id = p.product_id
JOIN warehouses w
    ON st.warehouse_id = w.warehouse_id
ORDER BY st.transaction_id;


DELIMITER //

CREATE PROCEDURE sp_add_product(
    IN p_product_name VARCHAR(100),
    IN p_category_id INT,
    IN p_supplier_id INT,
    IN p_unit_price DECIMAL(10,2),
    IN p_unit_cost DECIMAL(10,2)
)
BEGIN

    INSERT INTO products (
        product_name,
        category_id,
        supplier_id,
        unit_price,
        unit_cost
    )
    VALUES (
        p_product_name,
        p_category_id,
        p_supplier_id,
        p_unit_price,
        p_unit_cost
    );

END //

DELIMITER ;

CALL sp_add_product(
    'Lenovo Laptop',
    2,
    1,
    55000,
    45000
);

DELIMITER //

CREATE PROCEDURE sp_add_inventory_stock(
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock_exists INT DEFAULT 0;

    -- Handle SQL errors
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    -- Validate quantity
    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Check inventory record
    SELECT COUNT(*)
    INTO v_stock_exists
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    IF v_stock_exists = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product inventory not found in this warehouse';
    END IF;

    -- Add stock to existing quantity
    UPDATE inventory
    SET stock_on_hand = stock_on_hand + p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'IN',
        p_quantity,
        'PURCHASE'
    );

    COMMIT;

END //

DELIMITER ;

CALL sp_add_inventory_stock(1, 1, 15);


SELECT *
FROM inventory
WHERE product_id = 1
AND warehouse_id = 1;



DELIMITER //

CREATE PROCEDURE sp_reduce_inventory_stock(
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Lock and retrieve the inventory record
    SELECT stock_on_hand
    INTO v_stock
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    -- Check available stock
    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- Reduce inventory
    UPDATE inventory
    SET stock_on_hand = stock_on_hand - p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'OUT',
        p_quantity,
        'SALE'
    );

    COMMIT;

END //

DELIMITER ;


CALL sp_reduce_inventory_stock(1, 1, 8);



DELIMITER //

CREATE PROCEDURE sp_process_sale(
    IN p_customer_name VARCHAR(100),
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_stock INT DEFAULT 0;
    DECLARE v_unit_price DECIMAL(10,2);
    DECLARE v_total_amount DECIMAL(12,2);
    DECLARE v_sale_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Retrieve and lock inventory
    SELECT stock_on_hand
    INTO v_stock
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    IF v_stock < p_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock available';
    END IF;

    -- Retrieve product selling price
    SELECT unit_price
    INTO v_unit_price
    FROM products
    WHERE product_id = p_product_id;

    SET v_total_amount = v_unit_price * p_quantity;

    -- Create sale
    INSERT INTO sales (
        customer_name,
        warehouse_id,
        total_amount,
        status
    )
    VALUES (
        p_customer_name,
        p_warehouse_id,
        v_total_amount,
        'COMPLETED'
    );

    SET v_sale_id = LAST_INSERT_ID();

    -- Insert sale details
    INSERT INTO sales_details (
        sale_id,
        product_id,
        quantity,
        unit_price
    )
    VALUES (
        v_sale_id,
        p_product_id,
        p_quantity,
        v_unit_price
    );

    -- Reduce inventory
    UPDATE inventory
    SET stock_on_hand = stock_on_hand - p_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type,
        reference_id
    )
    VALUES (
        p_product_id,
        p_warehouse_id,
        'OUT',
        p_quantity,
        'SALE',
        v_sale_id
    );

    COMMIT;

END //

DELIMITER ;


CALL sp_process_sale(
    'Rahul',
    1,
    1,
    2
);



DELIMITER //

CREATE PROCEDURE sp_create_purchase_order(
    IN p_supplier_id INT,
    IN p_warehouse_id INT,
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN

    DECLARE v_unit_cost DECIMAL(10,2);
    DECLARE v_po_id INT;
    DECLARE v_supplier_count INT DEFAULT 0;
    DECLARE v_warehouse_count INT DEFAULT 0;
    DECLARE v_product_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Validate supplier
    SELECT COUNT(*)
    INTO v_supplier_count
    FROM suppliers
    WHERE supplier_id = p_supplier_id;

    IF v_supplier_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Supplier does not exist';
    END IF;

    -- Validate warehouse
    SELECT COUNT(*)
    INTO v_warehouse_count
    FROM warehouses
    WHERE warehouse_id = p_warehouse_id;

    IF v_warehouse_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Warehouse does not exist';
    END IF;

    -- Retrieve product cost
    SELECT COUNT(*)
    INTO v_product_count
    FROM products
    WHERE product_id = p_product_id
      AND supplier_id = p_supplier_id;

    IF v_product_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Product does not exist or does not belong to this supplier';
    END IF;

    SELECT unit_cost
    INTO v_unit_cost
    FROM products
    WHERE product_id = p_product_id;

    -- Create purchase order
    INSERT INTO purchase_orders (
        supplier_id,
        warehouse_id,
        order_date,
        expected_date,
        status
    )
    VALUES (
        p_supplier_id,
        p_warehouse_id,
        CURDATE(),
        DATE_ADD(CURDATE(), INTERVAL 7 DAY),
        'PENDING'
    );

    SET v_po_id = LAST_INSERT_ID();

    -- Insert purchase order item
    INSERT INTO purchase_order_items (
        po_id,
        product_id,
        quantity_ordered,
        quantity_received,
        unit_cost
    )
    VALUES (
        v_po_id,
        p_product_id,
        p_quantity,
        0,
        v_unit_cost
    );

    COMMIT;

END //

DELIMITER ;



CALL sp_create_purchase_order(
    1,
    1,
    1,
    20
);


DELIMITER //

CREATE PROCEDURE sp_receive_purchase(
    IN p_po_id INT,
    IN p_product_id INT,
    IN p_received_quantity INT
)
BEGIN

    DECLARE v_ordered_quantity INT DEFAULT 0;
    DECLARE v_received_quantity INT DEFAULT 0;
    DECLARE v_remaining_quantity INT DEFAULT 0;
    DECLARE v_warehouse_id INT;
    DECLARE v_supplier_id INT;
    DECLARE v_item_count INT DEFAULT 0;
    DECLARE v_stock_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_received_quantity <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Received quantity must be greater than zero';
    END IF;

    START TRANSACTION;

    -- Lock and retrieve purchase order
    SELECT warehouse_id, supplier_id
    INTO v_warehouse_id, v_supplier_id
    FROM purchase_orders
    WHERE po_id = p_po_id
    FOR UPDATE;

    -- Check purchase order item
    SELECT COUNT(*)
    INTO v_item_count
    FROM purchase_order_items
    WHERE po_id = p_po_id
      AND product_id = p_product_id;

    IF v_item_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Purchase order item not found';
    END IF;

    -- Lock and retrieve ordered and received quantities
    SELECT quantity_ordered, quantity_received
    INTO v_ordered_quantity, v_received_quantity
    FROM purchase_order_items
    WHERE po_id = p_po_id
      AND product_id = p_product_id
    FOR UPDATE;

    SET v_remaining_quantity =
        v_ordered_quantity - v_received_quantity;

    IF p_received_quantity > v_remaining_quantity THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Received quantity exceeds remaining order quantity';
    END IF;

    -- Check inventory record
    SELECT COUNT(*)
    INTO v_stock_count
    FROM inventory
    WHERE product_id = p_product_id
      AND warehouse_id = v_warehouse_id;

    IF v_stock_count = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventory record not found';
    END IF;

    -- Update received quantity
    UPDATE purchase_order_items
    SET quantity_received =
        quantity_received + p_received_quantity
    WHERE po_id = p_po_id
      AND product_id = p_product_id;

    -- Increase inventory
    UPDATE inventory
    SET stock_on_hand =
        stock_on_hand + p_received_quantity
    WHERE product_id = p_product_id
      AND warehouse_id = v_warehouse_id;

    -- Record stock movement
    INSERT INTO stock_transactions (
        product_id,
        warehouse_id,
        movement_type,
        quantity,
        reference_type,
        reference_id
    )
    VALUES (
        p_product_id,
        v_warehouse_id,
        'IN',
        p_received_quantity,
        'PURCHASE',
        p_po_id
    );

    -- Update purchase order status
    IF p_received_quantity = v_remaining_quantity THEN

        UPDATE purchase_orders
        SET status = 'RECEIVED',
            actual_date = CURDATE()
        WHERE po_id = p_po_id;

    ELSE

        UPDATE purchase_orders
        SET status = 'PARTIALLY_RECEIVED'
        WHERE po_id = p_po_id;

    END IF;

    COMMIT;

END //

DELIMITER ;




CALL sp_receive_purchase(4, 1, 8);




-- cretaing views 



CREATE VIEW vw_product_details AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    s.supplier_name,
    p.unit_price,
    p.unit_cost
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
LEFT JOIN suppliers s
    ON p.supplier_id = s.supplier_id;
    
    
    SELECT * FROM vw_product_details;
    
    
    CREATE VIEW vw_current_stock AS
SELECT
    p.product_id,
    p.product_name,
    w.warehouse_name,
    i.stock_on_hand,
    i.reorder_level,
    i.safety_stock,
    CASE
        WHEN i.stock_on_hand <= i.reorder_level THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS stock_status
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id;
    
 CREATE VIEW vw_sales_report AS
SELECT
    s.sale_id,
    s.customer_name,
    s.sale_date,
    p.product_name,
    sd.quantity,
    sd.unit_price,
    (sd.quantity * sd.unit_price) AS item_total,
    s.status,
    w.warehouse_name
FROM sales s
JOIN sales_details sd
    ON s.sale_id = sd.sale_id
JOIN products p
    ON sd.product_id = p.product_id
JOIN warehouses w
    ON s.warehouse_id = w.warehouse_id;   
    
    

   SELECT *
FROM vw_sales_report
WHERE customer_name = 'Rahul';

SELECT
    SUM(item_total) AS total_sales_revenue
FROM vw_sales_report;



CREATE VIEW vw_purchase_order_report AS
SELECT
    po.po_id,
    s.supplier_name,
    w.warehouse_name,
    po.order_date,
    po.expected_date,
    po.actual_date,
    p.product_name,
    poi.quantity_ordered,
    poi.quantity_received,
    (poi.quantity_ordered - poi.quantity_received) AS pending_quantity,
    poi.unit_cost,
    po.status
FROM purchase_orders po
JOIN suppliers s
    ON po.supplier_id = s.supplier_id
JOIN warehouses w
    ON po.warehouse_id = w.warehouse_id
JOIN purchase_order_items poi
    ON po.po_id = poi.po_id
JOIN products p
    ON poi.product_id = p.product_id;
    
    
SELECT * FROM vw_purchase_order_report
limit 5;


SELECT
    po_id,
    supplier_name,
    product_name,
    quantity_ordered,
    quantity_received,
    pending_quantity
FROM vw_purchase_order_report
WHERE pending_quantity > 0;


SELECT *
FROM vw_purchase_order_report
WHERE status = 'PARTIALLY_RECEIVED';



CREATE VIEW vw_low_stock_alert AS
SELECT
    p.product_id,
    p.product_name,
    w.warehouse_name,
    i.stock_on_hand,
    i.reorder_level,
    i.safety_stock,
    (i.reorder_level - i.stock_on_hand) AS shortage_quantity
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id
WHERE i.stock_on_hand <= i.reorder_level;


SELECT *
FROM vw_low_stock_alert
ORDER BY shortage_quantity DESC;



SELECT COUNT(*) AS low_stock_product_count
FROM vw_low_stock_alert;


CREATE TABLE inventory_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    old_stock INT NOT NULL,
    new_stock INT NOT NULL,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


DELIMITER //

CREATE TRIGGER trg_inventory_update
AFTER UPDATE ON inventory
FOR EACH ROW
BEGIN
    IF OLD.stock_on_hand <> NEW.stock_on_hand THEN
        INSERT INTO inventory_audit (
            product_id,
            warehouse_id,
            old_stock,
            new_stock
        )
        VALUES (
            NEW.product_id,
            NEW.warehouse_id,
            OLD.stock_on_hand,
            NEW.stock_on_hand
        );
    END IF;
END //

DELIMITER ;

SELECT *
FROM inventory
WHERE product_id = 1 AND warehouse_id = 1;


UPDATE inventory
SET stock_on_hand = stock_on_hand + 5
WHERE product_id = 1 AND warehouse_id = 1;

SELECT *
FROM inventory_audit
ORDER BY audit_id DESC;


DELIMITER //

CREATE TRIGGER trg_prevent_negative_stock
BEFORE UPDATE ON inventory
FOR EACH ROW
BEGIN
    IF NEW.stock_on_hand < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock cannot be negative';
    END IF;
END //

DELIMITER ;

UPDATE inventory
SET stock_on_hand = stock_on_hand + 2
WHERE product_id = 1 AND warehouse_id = 1;

UPDATE inventory
SET stock_on_hand = -10
WHERE product_id = 1 AND warehouse_id = 1;


SELECT *
FROM inventory
WHERE product_id = 1 AND warehouse_id = 1;



DELIMITER //

CREATE FUNCTION fn_calculate_profit(
    p_product_id INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_profit DECIMAL(10,2);

    SELECT (unit_price - unit_cost)
    INTO v_profit
    FROM products
    WHERE product_id = p_product_id;

    RETURN v_profit;
END //

DELIMITER ;

select 
product_id,
product_name,
unit_cost,
unit_price,
fn_calculate_profit(product_id) as profit_per_product
from products;



select
product_name ,
fn_calculate_profit(product_id) as profit
from products
where
fn_calculate_profit(product_id)>5000;


DELIMITER //

CREATE FUNCTION fn_inventory_value(
    p_product_id INT,
    p_warehouse_id INT
)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_total_value DECIMAL(12,2);

    SELECT
        i.stock_on_hand * p.unit_cost
    INTO v_total_value
    FROM inventory i
    JOIN products p
        ON i.product_id = p.product_id
    WHERE i.product_id = p_product_id
      AND i.warehouse_id = p_warehouse_id;

    RETURN v_total_value;
END //

DELIMITER ;



SELECT
    p.product_name,
    w.warehouse_name,
    i.stock_on_hand,
    p.unit_cost,
    fn_inventory_value(
        i.product_id,
        i.warehouse_id
    ) AS inventory_value
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
JOIN warehouses w
    ON i.warehouse_id = w.warehouse_id;
    
    
SELECT
    SUM(i.stock_on_hand * p.unit_cost) AS total_inventory_value
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id;
    
    
    
-- expensive products 

SELECT
    product_id,
    product_name,
    unit_price
FROM products
ORDER BY unit_price DESC
LIMIT 5;


-- cheapest products 
SELECT
    product_name,
    unit_price
FROM products
ORDER BY unit_price ASC
LIMIT 5;

-- profit greater than 5000

SELECT
    product_name,
    unit_price,
    unit_cost,
    (unit_price - unit_cost) AS profit
FROM products
WHERE (unit_price - unit_cost) > 5000
ORDER BY profit DESC;


-- count products in each category
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;


-- average product price by category
SELECT
    c.category_name,
    AVG(p.unit_price) AS average_price
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name;



-- total stock in each warehouse 
SELECT
    w.warehouse_name,
    SUM(i.stock_on_hand) AS total_stock
FROM warehouses w
JOIN inventory i
    ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name;

-- total sales revenue by customer 

SELECT
    s.customer_name,
    SUM(sd.quantity * sd.unit_price) AS total_purchase
FROM sales s
JOIN sales_details sd
    ON s.sale_id = sd.sale_id
GROUP BY s.customer_name;


-- selling price is greater then thosand 
SELECT
    product_name,
    unit_price
FROM products
WHERE unit_price > 10000;


-- categories containing more than one product 
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories c
JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(p.product_id) > 1;

-- only for matching records 
SELECT
    p.product_name,
    c.category_name
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id;
    
-- find most expensive product
SELECT
    product_name,
    unit_price
FROM products
WHERE unit_price = (
    SELECT MAX(unit_price)
    FROM products
);


-- above their category average 
select 
p.product_name,
p.unit_price,
p.category_id
from products p
where p.unit_price > (
   select 
   avg(p2.unit_price)
   from products p2
   where p2.category_id = p2.category_id
);

-- find products that have inventory
select 
p.product_name ,
p.product_id
from products p
where exists 
(
     select 1
     from inventory i
     where i.product_id = p.product_id
);
 
 SELECT
    p.product_id,
    p.product_name
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM inventory i
    WHERE i.product_id = p.product_id
);


SELECT product_name AS item_name
FROM products

UNION

SELECT category_name AS item_name
FROM categories;


-- indexes

create index idx_name
on products(product_name);



SELECT *
FROM products
WHERE product_name = 'Dell Laptop';


start transaction ;

update inventory
set stock_on_hand = stock_on_hand + 5 
where product_id = 1 and warehouse_id =1 ;

savepoint sp1;
update inventory
set stock_on_hand = stock_on_hand + 20
where product_id = 1 and warehouse_id =1 ;
 rollback to sp1;
 
 commit ;

SELECT
    i.product_id,
    i.warehouse_id,

    i.stock_on_hand AS inventory_stock,

    COALESCE(
        SUM(
            CASE
                WHEN st.movement_type = 'IN'
                    THEN st.quantity

                WHEN st.movement_type = 'OUT'
                    THEN -st.quantity

                ELSE 0
            END
        ), 0
    ) AS transaction_stock,

    i.stock_on_hand -
    COALESCE(
        SUM(
            CASE
                WHEN st.movement_type = 'IN'
                    THEN st.quantity

                WHEN st.movement_type = 'OUT'
                    THEN -st.quantity

                ELSE 0
            END
        ), 0
    ) AS difference

FROM inventory i

LEFT JOIN stock_transactions st
    ON i.product_id = st.product_id
    AND i.warehouse_id = st.warehouse_id

GROUP BY
    i.product_id,
    i.warehouse_id,
    i.stock_on_hand

HAVING difference <> 0;



SELECT *
FROM stock_transactions
WHERE product_id = 1
AND warehouse_id = 1
ORDER BY transaction_id;


SELECT *
FROM inventory_audit
WHERE product_id = 1
AND warehouse_id = 1
ORDER BY audit_id;


SELECT
    transaction_id,
    movement_type,
    quantity,
    reference_type,
    reference_id
FROM stock_transactions
WHERE product_id = 1
AND warehouse_id = 1
ORDER BY transaction_id;

SELECT
    audit_id,
    old_stock,
    new_stock,
    new_stock - old_stock AS stock_change,
    change_date
FROM inventory_audit
WHERE product_id = 1
  AND warehouse_id = 1
ORDER BY audit_id;

SELECT *
FROM inventory
WHERE product_id = 1
  AND warehouse_id = 1;
  UPDATE inventory
SET stock_on_hand = stock_on_hand + 10
WHERE product_id = 1
AND warehouse_id = 1;


INSERT INTO stock_transactions (
    product_id,
    warehouse_id,
    movement_type,
    quantity,
    reference_type,
    reference_id
)
VALUES (
    1,
    1,
    'IN',
    10,
    'STOCK_RECONCILIATION',
    NULL
);


SELECT
    i.product_id,
    i.warehouse_id,
    i.stock_on_hand AS inventory_stock,
    COALESCE(
        SUM(
            CASE
                WHEN st.movement_type = 'IN' THEN st.quantity
                WHEN st.movement_type = 'OUT' THEN -st.quantity
            END
        ), 0
    ) AS transaction_stock
FROM inventory i
LEFT JOIN stock_transactions st
    ON i.product_id = st.product_id
    AND i.warehouse_id = st.warehouse_id
WHERE i.product_id = 1
  AND i.warehouse_id = 1
GROUP BY i.product_id, i.warehouse_id, i.stock_on_hand;


SHOW TABLES;

SHOW PROCEDURE STATUS
WHERE Db = 'smart_inventory';


SHOW FULL TABLES
WHERE Table_type = 'VIEW';


SHOW FUNCTION STATUS
WHERE Db = 'smart_inventory';


SHOW TRIGGERS;