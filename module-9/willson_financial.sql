-- Name: Scott Young, Ajanae Stanback, Jonathan Guadron and Khaile Vallejo
-- Group: Gold Group
-- Assignment: Module 9.1 - Milestone 2
-- Date: November 29, 2026
-- Description: Willson Financial database setup

CREATE DATABASE IF NOT EXISTS willson_financial;

USE willson_financial;

-- Create the ADVISOR table
CREATE TABLE ADVISOR (
    advisor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    cfa_license_no VARCHAR(25),
    email VARCHAR(100),
    phone VARCHAR(25)
);

-- Create the CLIENT table
CREATE TABLE CLIENT (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    client_name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(25),
    date_added DATE NOT NULL,
    advisor_id INT NOT NULL,
    FOREIGN KEY (advisor_id)
        REFERENCES ADVISOR(advisor_id)
);

-- Create the ASSET_VALUATION table
CREATE TABLE ASSET_VALUATION (
    valuation_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    valuation_date DATE NOT NULL,
    total_asset_value DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (client_id)
        REFERENCES CLIENT(client_id),
    UNIQUE (client_id, valuation_date)
);

-- Create the CLIENT_TRANSACTION table
CREATE TABLE CLIENT_TRANSACTION (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    transaction_date DATE NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    amount DECIMAL(15,2) NOT NULL,
    FOREIGN KEY (client_id)
        REFERENCES CLIENT(client_id)
);

-- Create the INVOICE table
CREATE TABLE INVOICE (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    client_id INT NOT NULL,
    invoice_date DATE NOT NULL,
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,
    amount_due DECIMAL(12,2) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (client_id)
        REFERENCES CLIENT(client_id),
    CHECK (period_end >= period_start)
);

-- Insert advisor records
INSERT INTO ADVISOR
    (advisor_id, first_name, last_name,
     cfa_license_no, email, phone)
VALUES
    (1, 'Jake', 'Willson', 'CFA1001',
     'jake@example.com', '505-555-0101'),
    (2, 'Ned', 'Willson', 'CFA1002',
     'ned@example.com', '505-555-0102');

-- Insert client records
INSERT INTO CLIENT
    (client_id, client_name, email, phone,
     date_added, advisor_id)
VALUES
    (1, 'Michael Johnson', 'michael@example.com',
     '505-555-0103', '2026-06-10', 1),
    (2, 'Sarah Williams', 'sarah@example.com',
     '505-555-0104', '2026-07-15', 2),
    (3, 'David Brown', 'david@example.com',
     '505-555-0105', '2026-08-12', 1),
    (4, 'Jessica Davis', 'jessica@example.com',
     '505-555-0106', '2026-09-08', 2),
    (5, 'Robert Miller', 'robert@example.com',
     '505-555-0107', '2026-10-20', 1),
    (6, 'Ashley Wilson', 'ashley@example.com',
     '505-555-0108', '2026-11-05', 2);
     
     -- Insert asset valuation records
INSERT INTO ASSET_VALUATION
    (valuation_id, client_id, valuation_date,
     total_asset_value)
VALUES
    (1, 1, '2026-10-31', 125000.00),
    (2, 2, '2026-10-31', 85000.00),
    (3, 3, '2026-10-31', 210000.00),
    (4, 4, '2026-10-31', 95000.00),
    (5, 5, '2026-10-31', 175000.00),
    (6, 1, '2026-11-25', 130000.00),
    (7, 2, '2026-11-25', 88000.00),
    (8, 3, '2026-11-25', 215000.00);
    
    -- Insert client transaction records
INSERT INTO CLIENT_TRANSACTION
    (transaction_id, client_id, transaction_date,
     transaction_type, amount)
VALUES
    (1, 1, '2026-11-01', 'Deposit', 5000.00),
    (2, 1, '2026-11-02', 'Buy', 1200.00),
    (3, 1, '2026-11-03', 'Sell', 800.00),
    (4, 1, '2026-11-04', 'Deposit', 2500.00),
    (5, 1, '2026-11-05', 'Buy', 1500.00),
    (6, 1, '2026-11-06', 'Sell', 600.00),
    (7, 1, '2026-11-09', 'Buy', 2000.00),
    (8, 1, '2026-11-10', 'Deposit', 3000.00),
    (9, 1, '2026-11-12', 'Sell', 900.00),
    (10, 1, '2026-11-15', 'Buy', 1750.00),
    (11, 1, '2026-11-18', 'Withdrawal', 500.00),
    (12, 2, '2026-11-10', 'Deposit', 3500.00),
    (13, 3, '2026-11-12', 'Buy', 4500.00),
    (14, 4, '2026-11-15', 'Sell', 2200.00),
    (15, 5, '2026-11-20', 'Deposit', 6000.00),
    (16, 6, '2026-11-25', 'Deposit', 1000.00);
    
-- Insert invoice records
INSERT INTO INVOICE
    (invoice_id, client_id, invoice_date,
     period_start, period_end, amount_due,
     invoice_status)
VALUES
    (1, 1, '2026-11-01', '2026-10-01',
     '2026-10-31', 250.00, 'Paid'),
    (2, 2, '2026-11-01', '2026-10-01',
     '2026-10-31', 175.00, 'Paid'),
    (3, 3, '2026-11-01', '2026-10-01',
     '2026-10-31', 350.00, 'Pending'),
    (4, 4, '2026-11-01', '2026-10-01',
     '2026-10-31', 190.00, 'Paid'),
    (5, 5, '2026-11-01', '2026-10-20',
     '2026-10-31', 300.00, 'Pending'),
    (6, 6, '2026-11-29', '2026-11-05',
     '2026-11-28', 150.00, 'Pending');
