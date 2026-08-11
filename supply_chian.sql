
CREATE DATABASE supply_chain_db;

USE supply_chain_db;



-- Check total records
SELECT COUNT(*) AS total_records
FROM supply_chain;

-- Check duplicate orders
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM supply_chain
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Check missing values
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS missing_quantity
FROM supply_chain;


/* =========================================================
   3. BASIC BUSINESS KPIs
   ========================================================= */

-- Total orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain;


-- Total revenue
SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM supply_chain;


-- Total quantity sold
SELECT
    SUM(quantity) AS total_quantity_sold
FROM supply_chain;


-- Total products
SELECT
    COUNT(DISTINCT product_id) AS total_products
FROM supply_chain;


-- Total customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM supply_chain;


-- Average order value
SELECT
    ROUND(
        SUM(quantity * unit_price)
        / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM supply_chain;


/* =========================================================
   4. ORDER ANALYSIS
   ========================================================= */

-- Orders by status
SELECT
    order_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY order_status
ORDER BY total_orders DESC;


-- Cancellation rate
SELECT
    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN order_status = 'Cancelled'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS cancellation_rate
FROM supply_chain;


-- Monthly order trend
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    year,
    month;


/* =========================================================
   5. REVENUE ANALYSIS
   ========================================================= */

-- Monthly revenue
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY
    YEAR(order_date),
    MONTH(order_date)
ORDER BY
    year,
    month;


-- Revenue by category
SELECT
    category,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY category
ORDER BY revenue DESC;


-- Revenue by region
SELECT
    region,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY region
ORDER BY revenue DESC;


-- Top 10 products by revenue
SELECT
    product_id,
    product_name,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY
    product_id,
    product_name
ORDER BY revenue DESC
LIMIT 10;


/* =========================================================
   6. INVENTORY ANALYSIS
   ========================================================= */

-- Total inventory value
SELECT
    SUM(stock_quantity * unit_cost) AS inventory_value
FROM inventory;


-- Products below reorder level
SELECT
    product_id,
    product_name,
    warehouse,
    stock_quantity,
    reorder_level
FROM inventory
WHERE stock_quantity < reorder_level
ORDER BY stock_quantity;


-- Inventory by warehouse
SELECT
    warehouse,
    SUM(stock_quantity) AS total_stock,
    SUM(stock_quantity * unit_cost) AS inventory_value
FROM inventory
GROUP BY warehouse
ORDER BY inventory_value DESC;


-- Top 10 products by inventory value
SELECT
    product_id,
    product_name,
    SUM(stock_quantity * unit_cost) AS inventory_value
FROM inventory
GROUP BY
    product_id,
    product_name
ORDER BY inventory_value DESC
LIMIT 10;


/* =========================================================
   7. LOGISTICS ANALYSIS
   ========================================================= */

-- Average delivery time
SELECT
    ROUND(
        AVG(
            DATEDIFF(
                delivery_date,
                shipping_date
            )
        ),
        2
    ) AS avg_delivery_days
FROM supply_chain
WHERE
    shipping_date IS NOT NULL
    AND delivery_date IS NOT NULL;


-- Delivery status distribution
SELECT
    delivery_status,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY delivery_status
ORDER BY total_orders DESC;


-- On-time delivery percentage
SELECT
    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS on_time_delivery_percentage
FROM supply_chain;


-- Late delivery percentage
SELECT
    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN delivery_status = 'Late'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS late_delivery_percentage
FROM supply_chain;


/* =========================================================
   8. WAREHOUSE ANALYSIS
   ========================================================= */

-- Orders by warehouse
SELECT
    warehouse,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY warehouse
ORDER BY total_orders DESC;


-- Revenue by warehouse
SELECT
    warehouse,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY warehouse
ORDER BY revenue DESC;


-- Warehouse delivery performance
SELECT
    warehouse,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(
        CASE
            WHEN delivery_status = 'On Time'
            THEN 1
            ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN delivery_status = 'On Time'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS on_time_percentage

FROM supply_chain

GROUP BY warehouse

ORDER BY on_time_percentage DESC;


/* =========================================================
   9. SUPPLIER ANALYSIS
   ========================================================= */

-- Supplier performance
SELECT
    supplier,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY supplier
ORDER BY revenue DESC;


-- Supplier delivery performance
SELECT
    supplier,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        AVG(
            DATEDIFF(
                delivery_date,
                shipping_date
            )
        ),
        2
    ) AS avg_delivery_days

FROM supply_chain

WHERE
    shipping_date IS NOT NULL
    AND delivery_date IS NOT NULL

GROUP BY supplier

ORDER BY avg_delivery_days;


/* =========================================================
   10. REGIONAL ANALYSIS
   ========================================================= */

-- Orders by region
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY region
ORDER BY total_orders DESC;


-- Revenue by region
SELECT
    region,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY region
ORDER BY revenue DESC;


/* =========================================================
   11. CUSTOMER ANALYSIS
   ========================================================= */

-- Orders per customer
SELECT
    customer_id,
    COUNT(DISTINCT order_id) AS total_orders
FROM supply_chain
GROUP BY customer_id
ORDER BY total_orders DESC;


-- Customer revenue
SELECT
    customer_id,
    SUM(quantity * unit_price) AS total_revenue
FROM supply_chain
GROUP BY customer_id
ORDER BY total_revenue DESC
LIMIT 10;


/* =========================================================
   12. PRODUCT PERFORMANCE
   ========================================================= */

-- Product sales
SELECT
    product_id,
    product_name,
    SUM(quantity) AS total_quantity,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY
    product_id,
    product_name
ORDER BY revenue DESC;


-- Product ranking by revenue
SELECT
    product_id,
    product_name,
    SUM(quantity * unit_price) AS revenue,

    RANK() OVER (
        ORDER BY SUM(quantity * unit_price) DESC
    ) AS revenue_rank

FROM supply_chain

GROUP BY
    product_id,
    product_name;


/* =========================================================
   13. ADVANCED SQL — MONTHLY REVENUE
   ========================================================= */

WITH monthly_revenue AS
(
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(quantity * unit_price) AS revenue

    FROM supply_chain

    GROUP BY
        DATE_FORMAT(order_date, '%Y-%m')
)

SELECT
    month,
    revenue,

    LAG(revenue) OVER (
        ORDER BY month
    ) AS previous_month_revenue

FROM monthly_revenue;


/* =========================================================
   14. MONTHLY REVENUE GROWTH
   ========================================================= */

WITH monthly_revenue AS
(
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS month,
        SUM(quantity * unit_price) AS revenue

    FROM supply_chain

    GROUP BY
        DATE_FORMAT(order_date, '%Y-%m')
),

revenue_with_previous AS
(
    SELECT
        month,
        revenue,

        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue

    FROM monthly_revenue
)

SELECT
    month,
    revenue,
    previous_month_revenue,

    ROUND(
        100.0 *
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS growth_percentage

FROM revenue_with_previous;


/* =========================================================
   15. WAREHOUSE PROBLEM IDENTIFICATION
   ========================================================= */

SELECT
    warehouse,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        AVG(
            DATEDIFF(
                delivery_date,
                shipping_date
            )
        ),
        2
    ) AS avg_delivery_days,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN delivery_status = 'Late'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS late_delivery_percentage

FROM supply_chain

WHERE
    shipping_date IS NOT NULL
    AND delivery_date IS NOT NULL

GROUP BY warehouse

ORDER BY late_delivery_percentage DESC;


/* =========================================================
   16. FINAL BUSINESS INSIGHTS
   ========================================================= */

-- Highest revenue category
SELECT
    category,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY category
ORDER BY revenue DESC
LIMIT 1;


-- Highest revenue region
SELECT
    region,
    SUM(quantity * unit_price) AS revenue
FROM supply_chain
GROUP BY region
ORDER BY revenue DESC
LIMIT 1;


-- Worst performing warehouse based on late deliveries
SELECT
    warehouse,

    ROUND(
        100.0 *
        SUM(
            CASE
                WHEN delivery_status = 'Late'
                THEN 1
                ELSE 0
            END
        )
        / COUNT(DISTINCT order_id),
        2
    ) AS late_delivery_percentage

FROM supply_chain

GROUP BY warehouse

ORDER BY late_delivery_percentage DESC

LIMIT 1;


-- Products requiring immediate restocking
SELECT
    product_id,
    product_name,
    warehouse,
    stock_quantity,
    reorder_level

FROM inventory

WHERE stock_quantity < reorder_level

ORDER BY
    stock_quantity ASC;



