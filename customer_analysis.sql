
-- Monthly Revenue

        SELECT
            year_month,
            ROUND(SUM(revenue), 2) AS total_revenue,
            COUNT(DISTINCT invoice) AS total_orders
        FROM sales
        GROUP BY year_month
        ORDER BY year_month;
    


-- Top 10 Customers

        SELECT
            customer_id,
            COUNT(DISTINCT invoice) AS total_orders,
            ROUND(SUM(revenue), 2) AS total_revenue
        FROM sales
        GROUP BY customer_id
        ORDER BY total_revenue DESC
        LIMIT 10;
    


-- Top 10 Products

        SELECT
            description,
            SUM(quantity) AS units_sold,
            ROUND(SUM(revenue), 2) AS total_revenue
        FROM sales
        GROUP BY description
        ORDER BY total_revenue DESC
        LIMIT 10;
    


-- Revenue by Country

        SELECT
            country,
            ROUND(SUM(revenue), 2) AS total_revenue,
            COUNT(DISTINCT customer_id) AS unique_customers
        FROM sales
        GROUP BY country
        ORDER BY total_revenue DESC;
    


-- Average Order Value

        SELECT
            ROUND(SUM(revenue) / COUNT(DISTINCT invoice), 2)
            AS average_order_value
        FROM sales;
    


-- Repeat Customer Analysis

        SELECT
            CASE
                WHEN order_count = 1 THEN 'One-time Customer'
                ELSE 'Repeat Customer'
            END AS customer_type,
            COUNT(*) AS customer_count
        FROM (
            SELECT
                customer_id,
                COUNT(DISTINCT invoice) AS order_count
            FROM sales
            GROUP BY customer_id
        )
        GROUP BY customer_type;
    


-- Customer Revenue Ranking

        SELECT
            customer_id,
            ROUND(SUM(revenue), 2) AS total_revenue,
            RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
        FROM sales
        GROUP BY customer_id
        ORDER BY revenue_rank
        LIMIT 20;
    


-- Monthly Revenue Growth

        WITH monthly_sales AS (
            SELECT
                year_month,
                SUM(revenue) AS revenue
            FROM sales
            GROUP BY year_month
        )
        SELECT
            year_month,
            ROUND(revenue, 2) AS revenue,
            ROUND(
                (revenue - LAG(revenue) OVER (ORDER BY year_month))
                * 100.0 /
                NULLIF(LAG(revenue) OVER (ORDER BY year_month), 0),
                2
            ) AS revenue_growth_pct
        FROM monthly_sales
        ORDER BY year_month;
    

