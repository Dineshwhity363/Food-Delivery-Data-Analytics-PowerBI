-- =====================================================
-- Project  : Food Delivery Data Analytics
-- Database : Oracle SQL
-- Tables   : CLEAN_CUSTOMERS, CLEAN_RESTAURANTS, CLEAN_ORDERS,
--            CLEAN_DELIVERY, CLEAN_PAYMENTS
-- =====================================================


-- =====================================================
-- 1. CHECK TABLES AND ROW COUNTS
-- =====================================================

-- List all cleaned tables
SELECT table_name
FROM user_tables
WHERE table_name LIKE 'CLEAN%'
ORDER BY table_name;

-- Count the cleaned tables
SELECT COUNT(*)
FROM user_tables
WHERE table_name LIKE 'CLEAN%';

-- Total rows in each table
SELECT 'CUSTOMERS' AS TABLE_NAME, COUNT(*) AS TOTAL_ROWS FROM CLEAN_CUSTOMERS
UNION ALL
SELECT 'RESTAURANTS', COUNT(*) FROM CLEAN_RESTAURANTS
UNION ALL
SELECT 'ORDERS', COUNT(*) FROM CLEAN_ORDERS
UNION ALL
SELECT 'DELIVERY', COUNT(*) FROM CLEAN_DELIVERY
UNION ALL
SELECT 'PAYMENTS', COUNT(*) FROM CLEAN_PAYMENTS;


-- =====================================================
-- 2. BASIC QUERIES
-- =====================================================

-- View all orders
SELECT * FROM CLEAN_ORDERS;

-- Only delivered orders
SELECT *
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Delivered';

-- Orders sorted by amount (highest first)
SELECT *
FROM CLEAN_ORDERS
ORDER BY ORDER_AMOUNT DESC;

-- Select specific columns
SELECT ORDER_ID, ORDER_AMOUNT, ORDER_STATUS
FROM CLEAN_ORDERS;

-- Remove duplicate results using DISTINCT
SELECT DISTINCT FOOD_CATEGORY
FROM CLEAN_ORDERS;


-- =====================================================
-- 3. KPI QUERIES (AGGREGATE FUNCTIONS)
-- =====================================================

-- Total Orders
SELECT COUNT(*) AS TOTAL_ORDERS
FROM CLEAN_ORDERS;

-- Delivered Orders
SELECT COUNT(*) AS DELIVERED_ORDERS
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Delivered';

-- Cancelled Orders
SELECT COUNT(*) AS CANCELLED_ORDERS
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Cancelled';

-- Preparing Orders
SELECT COUNT(*) AS PREPARING_ORDERS
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Preparing';

-- Delivered Revenue
-- Business question: How much revenue came from successfully delivered orders?
SELECT SUM(ORDER_AMOUNT) AS DELIVERED_REVENUE
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Delivered';

-- Average Order Value (AOV)
-- Business question: What is the average amount per delivered order?
SELECT ROUND(AVG(ORDER_AMOUNT), 2) AS AVERAGE_ORDER_VALUE
FROM CLEAN_ORDERS
WHERE ORDER_STATUS = 'Delivered';

-- Orders by Order Status (GROUP BY)
-- Business question: How many orders are Delivered, Cancelled and Preparing?
SELECT ORDER_STATUS, COUNT(*) AS TOTAL_ORDERS
FROM CLEAN_ORDERS
GROUP BY ORDER_STATUS;


-- =====================================================
-- 4. JOINS
-- =====================================================

-- Which customer placed each order?
SELECT
    O.ORDER_ID,
    C.CUSTOMER_NAME,
    O.ORDER_AMOUNT,
    O.ORDER_STATUS
FROM CLEAN_ORDERS O
INNER JOIN CLEAN_CUSTOMERS C
    ON O.CUSTOMER_ID = C.CUSTOMER_ID;

-- Which restaurant received each order?
SELECT
    O.ORDER_ID,
    R.RESTAURANT_NAME,
    R.CUISINE,
    O.ORDER_AMOUNT,
    O.ORDER_STATUS
FROM CLEAN_ORDERS O
INNER JOIN CLEAN_RESTAURANTS R
    ON O.RESTAURANT_ID = R.RESTAURANT_ID;

-- What was the delivery time for each delivered order?
SELECT
    O.ORDER_ID,
    O.ORDER_STATUS,
    D.DELIVERY_PARTNER_ID,
    D.DELIVERY_TIME_MINUTES
FROM CLEAN_ORDERS O
INNER JOIN CLEAN_DELIVERY D
    ON O.ORDER_ID = D.ORDER_ID;

-- What is the payment method and payment status for each order?
SELECT
    O.ORDER_ID,
    O.ORDER_AMOUNT,
    P.PAYMENT_METHOD,
    P.PAYMENT_STATUS
FROM CLEAN_ORDERS O
INNER JOIN CLEAN_PAYMENTS P
    ON O.ORDER_ID = P.ORDER_ID;


-- =====================================================
-- 5. CASE STATEMENT
-- =====================================================

-- Payment Classification
-- Business question: How can we group each payment as Completed, Refunded or Unsuccessful?
SELECT
    PAYMENT_ID,
    ORDER_ID,
    PAYMENT_STATUS,
    CASE
        WHEN PAYMENT_STATUS = 'Successful' THEN 'Completed'
        WHEN PAYMENT_STATUS = 'Refunded'   THEN 'Refunded'
        WHEN PAYMENT_STATUS = 'Failed'     THEN 'Unsuccessful'
        ELSE 'Other'
    END AS PAYMENT_CATEGORY
FROM CLEAN_PAYMENTS;
