-- ServiceProvider database schema
-- Database: all_in_one_service
-- Compatible with MySQL 8.0+
--
-- This file contains database structure only.
-- It intentionally excludes test queries, DELETE statements, and personal/sample records.
--
-- Password note:
-- The password column is VARCHAR(255) so the application can store password hashes
-- (for example, bcrypt or Argon2 hashes). Never store plaintext passwords.

CREATE DATABASE IF NOT EXISTS all_in_one_service
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE all_in_one_service;

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('customer', 'employee', 'admin') NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS profession (
    profession_id INT AUTO_INCREMENT PRIMARY KEY,
    profession_name VARCHAR(50) UNIQUE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    employee_name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15) UNIQUE NOT NULL,
    profession_id INT NOT NULL,
    CONSTRAINT fk_employee_user
        FOREIGN KEY (user_id) REFERENCES users(user_id),
    CONSTRAINT fk_employee_profession
        FOREIGN KEY (profession_id) REFERENCES profession(profession_id),
    UNIQUE KEY uq_employee_user_id (user_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15) UNIQUE NOT NULL,
    CONSTRAINT fk_customer_user
        FOREIGN KEY (user_id) REFERENCES users(user_id),
    UNIQUE KEY uq_customer_user_id (user_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS service_request (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    employee_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_service_request_customer
        FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
    CONSTRAINT fk_service_request_employee
        FOREIGN KEY (employee_id) REFERENCES employee(employee_id),
    KEY idx_service_request_customer_id (customer_id),
    KEY idx_service_request_employee_id (employee_id)
) ENGINE=InnoDB;

CREATE OR REPLACE VIEW customer_requests AS
SELECT
    c.customer_name,
    s.status
FROM customer AS c
JOIN service_request AS s
    ON c.customer_id = s.customer_id;
