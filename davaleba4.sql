CREATE DATABASE fruit_db;
USE fruit_db;

CREATE TABLE fruit_orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    fruit VARCHAR(30),
    quantity INT,
    price_per_unit DECIMAL(5, 2),
    order_date DATE
);

INSERT INTO fruit_orders VALUES
(1, 'Alice', 'Apple', 10, 0.50, '2024-06-01'),
(2, 'Bob', 'Banana', 6, 0.30, '2024-06-03'),
(3, 'Charlie', 'Cherry', 20, 0.15, '2024-06-05'),
(4, 'Alice', 'Banana', 12, 0.30, '2024-07-01'),
(5, 'Eve', 'Apple', 5, 0.50, '2024-07-03'),
(6, 'David', 'Mango', 3, 1.20, '2024-07-10'),
(7, 'Charlie', 'Apple', 8, 0.50, '2024-07-12'),
(8, 'Bob', 'Mango', 5, 1.20, '2024-08-01'),
(9, 'Eve', 'Cherry', 15, 0.15, '2024-08-05'),
(10, 'Alice', 'Mango', 2, 1.20, '2024-08-06');

CREATE VIEW mango_orders AS
SELECT * FROM fruit_orders WHERE fruit = 'Mango';

SELECT * FROM mango_orders;

UPDATE mango_orders SET quantity = 8 WHERE order_id = 6;

INSERT INTO mango_orders VALUES(11, 'Giorgi', 'Mango', 7, 1.20, '2024-08-10');

DELETE FROM mango_orders WHERE order_id = 8;

DROP VIEW mango_orders;

CREATE TABLE books (
    id INT PRIMARY KEY,
    title VARCHAR(50),
    stock INT
);

CREATE TABLE book_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    action VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER after_book_insert
AFTER INSERT ON books
FOR EACH ROW
BEGIN
    INSERT INTO book_log (book_id, action) VALUES (NEW.id, 'inserted');
END //
DELIMITER;

INSERT INTO books VALUES (1, 'Book A', 5);

SELECT * FROM book_log;

DELIMITER //
CREATE PROCEDURE get_mango_orders()
BEGIN
    SELECT * FROM fruit_orders WHERE fruit = 'Mango';
END //
DELIMITER ;

CALL get_mango_orders();