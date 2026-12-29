
-- ============================================================
-- PROJECT: MOBILE SALES DATA ANALYSIS
-- DATABASE: mobile_sales_analysis
-- TABLE: public.mobile_sales
-- TOOL: PostgreSQL
-- ============================================================


-- 1. OVERALL SALES PERFORMANCE
-- Business Question:
-- What is the overall sales performance?

SELECT
    SUM(units_sold * price_per_unit) AS total_sales,
    SUM(units_sold) AS total_units_sold,
    COUNT(transaction_id) AS total_transactions,
    ROUND(
        SUM(units_sold * price_per_unit) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS average_selling_price
FROM mobile_sales;


-- 2. BRAND-WISE SALES ANALYSIS
-- Business Question:
-- Which brands generate the highest revenue?

SELECT
    brand,
    SUM(units_sold * price_per_unit) AS total_sales,
    SUM(units_sold) AS total_units_sold,
    COUNT(transaction_id) AS number_of_transactions,
    ROUND(
        SUM(units_sold * price_per_unit) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS average_selling_price
FROM mobile_sales
GROUP BY brand
ORDER BY total_sales DESC;


-- 3. CITY-WISE SALES ANALYSIS
-- Business Question:
-- Which cities contribute most to overall sales?

SELECT
    city,
    SUM(units_sold * price_per_unit) AS total_sales,
    SUM(units_sold) AS total_units_sold,
    COUNT(transaction_id) AS number_of_transactions,
    ROUND(
        SUM(units_sold * price_per_unit) * 100.0 /
        NULLIF(
            (SELECT SUM(units_sold * price_per_unit)
             FROM mobile_sales),
            0
        ),
        2
    ) AS percentage_contribution
FROM mobile_sales
GROUP BY city
ORDER BY total_sales DESC;


-- 4. MONTHLY SALES TREND ANALYSIS
-- Business Question:
-- How does sales performance change throughout the year?

SELECT
    CASE month
        WHEN '1' THEN 'January'
        WHEN '2' THEN 'February'
        WHEN '3' THEN 'March'
        WHEN '4' THEN 'April'
        WHEN '5' THEN 'May'
        WHEN '6' THEN 'June'
        WHEN '7' THEN 'July'
        WHEN '8' THEN 'August'
        WHEN '9' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
        ELSE 'Invalid Month'
    END AS month_name,

    SUM(units_sold * price_per_unit) AS total_sales,
    SUM(units_sold) AS total_units_sold,
    COUNT(transaction_id) AS number_of_transactions,

    ROUND(
        SUM(units_sold * price_per_unit) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS average_selling_price

FROM mobile_sales
GROUP BY month
ORDER BY
    CASE month
        WHEN '1' THEN 1
        WHEN '2' THEN 2
        WHEN '3' THEN 3
        WHEN '4' THEN 4
        WHEN '5' THEN 5
        WHEN '6' THEN 6
        WHEN '7' THEN 7
        WHEN '8' THEN 8
        WHEN '9' THEN 9
        WHEN '10' THEN 10
        WHEN '11' THEN 11
        WHEN '12' THEN 12
        ELSE 13
    END;


-- 5. PAYMENT METHOD ANALYSIS
-- Business Question:
-- Which payment methods are most commonly used?

SELECT
    payment_method,
    COUNT(transaction_id) AS total_transactions,
    SUM(units_sold * price_per_unit) AS total_sales,
    ROUND(
        COUNT(transaction_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(*) FROM mobile_sales),
            0
        ),
        2
    ) AS transaction_percentage
FROM mobile_sales
GROUP BY payment_method
ORDER BY total_transactions DESC;


-- 6. CUSTOMER RATING ANALYSIS
-- Business Question:
-- How are customer ratings distributed?

SELECT
    customer_rating,
    COUNT(transaction_id) AS total_ratings,
    ROUND(
        COUNT(transaction_id) * 100.0 /
        NULLIF(
            (SELECT COUNT(*) FROM mobile_sales),
            0
        ),
        2
    ) AS percentage_of_transactions
FROM mobile_sales
GROUP BY customer_rating
ORDER BY customer_rating DESC;


-- ============================================================
-- END OF SQL ANALYSIS
-- ============================================================
