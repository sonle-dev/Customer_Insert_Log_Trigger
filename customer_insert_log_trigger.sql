CREATE DATABASE customer_log_db;

\c customer_log_db;

CREATE SCHEMA customer_management;

SET search_path TO customer_management;

-- Xóa bảng nếu tồn tại
DROP TABLE IF EXISTS customer_log;
DROP TABLE IF EXISTS customers;

-- TẠO BẢNG CUSTOMERS

CREATE TABLE customers (
                           customer_id SERIAL PRIMARY KEY,
                           name VARCHAR(50),
                           email VARCHAR(50)
);


--  TẠO BẢNG CUSTOMER_LOG


CREATE TABLE customer_log (
                              log_id SERIAL PRIMARY KEY,
                              customer_name VARCHAR(50),
                              action_time TIMESTAMP
);


--  TẠO FUNCTION CHO TRIGGER


CREATE OR REPLACE FUNCTION log_customer_insert()
RETURNS TRIGGER
LANGUAGE plpgsql
AS
$$
BEGIN
INSERT INTO customer_log(
    customer_name,
    action_time
)
VALUES (
           NEW.name,
           NOW()
       );

RETURN NEW;
END;
$$;

-- TẠO TRIGGER


CREATE TRIGGER trg_customer_insert
    AFTER INSERT
    ON customers
    FOR EACH ROW
    EXECUTE FUNCTION log_customer_insert();

-- THÊM DỮ LIỆU KIỂM TRA


INSERT INTO customers(name, email)
VALUES
    ('Nguyen Van A', 'a@gmail.com');

INSERT INTO customers(name, email)
VALUES
    ('Tran Thi B', 'b@gmail.com');

INSERT INTO customers(name, email)
VALUES
    ('Le Van C', 'c@gmail.com');


-- KIỂM TRA KẾT QUẢ

SELECT customer_id,
       name,
       email
FROM customers
ORDER BY customer_id;

SELECT log_id,
       customer_name,
       action_time
FROM customer_log
ORDER BY log_id;