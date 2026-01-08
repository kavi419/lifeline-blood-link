CREATE DATABASE IF NOT EXISTS lifeline_db;
USE lifeline_db;

CREATE TABLE IF NOT EXISTS donors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    city VARCHAR(50) NOT NULL,
    blood_group VARCHAR(5) NOT NULL,
    reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- If you have an existing database, run this command to update the table:
-- ALTER TABLE donors ADD COLUMN city VARCHAR(50) NOT NULL AFTER phone;
