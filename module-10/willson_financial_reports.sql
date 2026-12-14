-- Name: Scott Young, Ajanae Stanback, Jonathan Guadron and Khaile Vallejo
-- Group: Gold Group
-- Assignment: CSD 310 - Module 10.1, Milestone 3
-- Date: December 7, 2026
-- Description: Three business reports for Willson Financial

USE willson_financial;

-- REPORT 1: NEW CLIENT GROWTH
-- Counts clients added during each of the past six months.

SELECT
    DATE_FORMAT(date_added, '%Y-%m') AS Month,
    COUNT(*) AS New_Clients
FROM CLIENT
WHERE date_added >= '2026-06-01'
  AND date_added < '2026-12-01'
GROUP BY DATE_FORMAT(date_added, '%Y-%m')
ORDER BY Month;


-- REPORT 2: AVERAGE CLIENT ASSETS
-- Uses each client's most recent recorded asset valuation.

SELECT
    COUNT(*) AS Clients_With_Valuations,
    FORMAT(AVG(a.total_asset_value), 2) AS Average_Client_Assets
FROM ASSET_VALUATION a
WHERE a.valuation_date = (
    SELECT MAX(a2.valuation_date)
    FROM ASSET_VALUATION a2
    WHERE a2.client_id = a.client_id
);


-- REPORT 3: HIGH-ACTIVITY CLIENTS
-- Identifies clients with more than 10 transactions in a month.

SELECT
    c.client_id,
    c.client_name,
    DATE_FORMAT(t.transaction_date, '%Y-%m') AS Month,
    COUNT(*) AS Transaction_Count
FROM CLIENT c
INNER JOIN CLIENT_TRANSACTION t
    ON c.client_id = t.client_id
GROUP BY
    c.client_id,
    c.client_name,
    DATE_FORMAT(t.transaction_date, '%Y-%m')
HAVING COUNT(*) > 10
ORDER BY Transaction_Count DESC;