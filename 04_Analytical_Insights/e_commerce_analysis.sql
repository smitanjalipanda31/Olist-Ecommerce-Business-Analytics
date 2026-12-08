  
/*

[ Ecommerce_Olist_Data_Analysis ]
For: Ecommerce Data

Purpose: 

--> Identify revenue-generating products and categories.

--> Understand customer purchasing patterns and retention opportunities.

--> Improve seller and logistics performance.

--> Identify factors contributing to poor customer satisfaction.

--> Optimise payment and order experiences.

--> Identify opportunities to increase revenue and customer loyalty.

*/


--  ****  || CUSTOMER & GEOGRAPHICAL ANALYTICS || ****  



--  Which states have the highest number of customers?

    select TOP 10 
    customer_state, count(*) as customer_per_state 
    from customers 
    Group by customer_state
    Order by customer_per_state DESC;


--  Which cities generate the highest number of orders?

    select TOP 10 
    customer_city, count(*) as highest_ordered_cities
    from(
	    select
	    o.order_id, o.customer_id, c.customer_city 
	    from orders as o
	    left join customers as c
	    on o.customer_id = c.customer_id)t
    group by customer_city
    order by highest_ordered_cities DESC;


--  What percentage of customers are repeat customers?

--CREATING TEMP TABLE
    DROP TABLE IF EXISTS #customer_order_counts;

    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS orders_per_customer

    INTO #customer_order_counts

    FROM dbo.orders AS o

    LEFT JOIN dbo.customers AS c
        ON o.customer_id = c.customer_id

    GROUP BY c.customer_unique_id;

    --MAIN QUERY
    SELECT
        CASE
            WHEN orders_per_customer = 1
                THEN 'One-time customer'
            ELSE 'Repeat customer'
        END AS customer_type,

        COUNT(*) AS total_customers

    FROM #customer_order_counts

    GROUP BY
        CASE
            WHEN orders_per_customer = 1
                THEN 'One-time customer'
            ELSE 'Repeat customer'
        END;


    SELECT
        COUNT(*) AS total_customers,

        SUM(CASE
            WHEN orders_per_customer > 1 THEN 1
            ELSE 0
        END) AS repeat_customers,

        ROUND(
            100.0 * SUM(CASE
                WHEN orders_per_customer > 1 THEN 1
                ELSE 0
            END) / NULLIF(COUNT(*), 0),
            2
        ) AS repeat_customer_percentage

    FROM #customer_order_counts;


--	What is the average number of orders per customer?

    SELECT
        ROUND((Total_Orders * 1.0 / Total_Customer) , 2) AS Avg_order_per_Customer
            FROM(
            SELECT
            COUNT(*) AS Total_Customer,
            SUM(orders_per_customer) AS Total_orders
            FROM #customer_order_counts)t;

--	Which states contribute the highest revenue?

    SELECT TOP 5 
        t.customer_state,
        SUM(p.payment_value) as total_revenue_perstate,
        ROUND(
            SUM(p.payment_value) * 100.0 /
            SUM(SUM(p.payment_value)) OVER(),
            2
        ) AS revenue_percentage
    FROM order_payments as p 
    LEFT JOIN(
            SELECT 
                o.order_id,
                c.customer_id,
                c.customer_state,
                c.customer_city
            FROM orders as o
            LEFT JOIN customers as c 
            ON o.customer_id = c.customer_id) AS t
            ON p.order_id = t.order_id
    GROUP BY t.customer_state
    ORDER BY  total_revenue_perstate DESC; 
 


--	Who are the top 10 highest-spending customers?

    SELECT TOP 10
        c.customer_unique_id,
        SUM(p.payment_value) AS Total_spending
    FROM order_payments AS p
    LEFT JOIN orders AS o
        ON p.order_id = o.order_id
    LEFT JOIN customers AS c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
    ORDER BY Total_spending DESC;


--	What percentage of customers make a second purchase within 3, 6 and 12 months?

--RANKING EACH CUSTOMER'S PURCHASE

    WITH Ranked_Orders AS
    (
        SELECT
            c.customer_unique_id,
            o.order_id,
            o.order_purchase_timestamp,

            ROW_NUMBER() OVER(
                PARTITION BY c.customer_unique_id
                ORDER BY o.order_purchase_timestamp, o.order_id
            ) AS order_rank

        FROM orders o
        JOIN customers c
            ON o.customer_id = c.customer_id
    ),

    Customer_Purchases AS
    (
        SELECT
            customer_unique_id,

            MAX(CASE WHEN order_rank = 1
                THEN order_purchase_timestamp END) AS First_Purchase,

            MAX(CASE WHEN order_rank = 2
                THEN order_purchase_timestamp END) AS Second_Purchase

        FROM Ranked_Orders
        GROUP BY customer_unique_id
    ),

    Data_End AS
    (
        SELECT MAX(order_purchase_timestamp) AS Max_Date
        FROM orders
    )

    SELECT

        ROUND(
            100.0 * SUM(CASE
                WHEN Second_Purchase <= DATEADD(MONTH, 3, First_Purchase)
                THEN 1 ELSE 0 END)
            /
            NULLIF(SUM(CASE
                WHEN First_Purchase <= DATEADD(MONTH, -3, Max_Date)
                THEN 1 ELSE 0 END), 0),
            2
        ) AS Repeat_Rate_3_Months,

        ROUND(
            100.0 * SUM(CASE
                WHEN Second_Purchase <= DATEADD(MONTH, 6, First_Purchase)
                THEN 1 ELSE 0 END)
            /
            NULLIF(SUM(CASE
                WHEN First_Purchase <= DATEADD(MONTH, -6, Max_Date)
                THEN 1 ELSE 0 END), 0),
            2
        ) AS Repeat_Rate_6_Months,

        ROUND(
            100.0 * SUM(CASE
                WHEN Second_Purchase <= DATEADD(MONTH, 12, First_Purchase)
                THEN 1 ELSE 0 END)
            /
            NULLIF(SUM(CASE
                WHEN First_Purchase <= DATEADD(MONTH, -12, Max_Date)
                THEN 1 ELSE 0 END), 0),
            2
        ) AS Repeat_Rate_12_Months

    FROM Customer_Purchases
    CROSS JOIN Data_End;


--	What is the average time between two consecutive purchases?


    WITH Purchase_Gaps AS
    (
        SELECT
            c1.customer_unique_id,
            o1.order_id,
            o1.order_purchase_timestamp AS Current_Purchase,
            MAX(o2.order_purchase_timestamp) AS Previous_Purchase

        FROM orders o1

        JOIN customers c1
            ON o1.customer_id = c1.customer_id

        JOIN orders o2
            ON o2.order_purchase_timestamp < o1.order_purchase_timestamp

        JOIN customers c2
            ON o2.customer_id = c2.customer_id
            AND c1.customer_unique_id = c2.customer_unique_id

        GROUP BY
            c1.customer_unique_id,
            o1.order_id,
            o1.order_purchase_timestamp
    )

    SELECT
        ROUND(
            AVG(CAST(
                DATEDIFF(DAY, Previous_Purchase, Current_Purchase)
                AS DECIMAL(10,2)
            )), 0
        ) AS Average_Repurchase_Days
    FROM Purchase_Gaps;


--  How is customer spending distributed across different customer segments?

    SELECT
        c.customer_unique_id,
        SUM(p.payment_value) AS Total_spending
    INTO #Customer_Spending
    FROM order_payments AS p
    LEFT JOIN orders AS o
        ON p.order_id = o.order_id
    LEFT JOIN customers AS c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id;

    --calculating total revenue
    SELECT 
        SUM(Total_spending) AS Total_revenue
    FROM #Customer_Spending;

   --Calaculating revenue of top 20 percentage of people (Reevenue contribution of high value segment)

    SELECT 
        ROUND((SUM(Total_spending)*100)/
        (SELECT SUM(Total_spending)
        FROM #Customer_Spending ),2) AS HIGH_SEG_REV_CONT
    FROM(
    SELECT TOP 20 PERCENT *
    FROM #Customer_Spending
    ORDER BY Total_spending DESC)t;

    --Calaculating revenue of MED 30 percentage of people (Reevenue contribution of Medium value segment)

    SELECT
    (
        SELECT ROUND(
            SUM(Total_spending) * 100.0 /
            (SELECT SUM(Total_spending)
             FROM #Customer_Spending), 2
        )
        FROM (
            SELECT TOP 50 PERCENT *
            FROM #Customer_Spending
            ORDER BY Total_spending DESC
        ) AS t
    )
    -
    (
        SELECT ROUND(
            SUM(Total_spending) * 100.0 /
            (SELECT SUM(Total_spending)
             FROM #Customer_Spending), 2
        )
        FROM (
            SELECT TOP 20 PERCENT *
            FROM #Customer_Spending
            ORDER BY Total_spending DESC
        ) AS t
    ) AS MED_SEG_REV_CONT;

    --Calaculating revenue of BELOW 50 percentage of people (Reevenue contribution of Low value segment)

    SELECT 100.00 - (SELECT 
        ROUND((SUM(Total_spending)*100)/
        (SELECT SUM(Total_spending)
        FROM #Customer_Spending ),2)
    FROM(
    SELECT TOP 50 PERCENT *
    FROM #Customer_Spending
    ORDER BY Total_spending DESC)t) AS LOW_SEG_REV_CONT;




--  ****  || REVENUE & SALE PERFORMANCE ANALYTICS || ****  



--  Which categories generate the highest and lowest revenue?

--Highest Revenue
    SELECT TOP 10
    t.column2 AS category,
    ROUND(SUM(p.payment_value),2) AS revenue_per_category
    FROM order_items AS o LEFT JOIN
    order_payments as p
    on o.order_id = p.order_id
    LEFT JOIN products as r
    ON o.product_id = r.product_id
    LEFT JOIN product_category_name_translation as t
    ON r.product_category_name = t.column1 
    
    GROUP BY t.column2
    ORDER BY SUM(p.payment_value) DESC;

--Lowest Revenue

    SELECT TOP 10
    t.column2 AS category,
    ROUND(SUM(p.payment_value),2) AS revenue_per_category
    FROM order_items AS o LEFT JOIN
    order_payments as p
    on o.order_id = p.order_id
    LEFT JOIN products as r
    ON o.product_id = r.product_id
    LEFT JOIN product_category_name_translation as t
    ON r.product_category_name = t.column1 
    
    GROUP BY t.column2
    ORDER BY SUM(p.payment_value) ASC;

--  Which categories incur the highest average freight charges?

    SELECT 
    t.column2 AS category,
    ROUND(AVG(o.freight_value), 2) AS avg_freight_per_category

    FROM order_items AS o

    LEFT JOIN products AS r
        ON o.product_id = r.product_id

    LEFT JOIN product_category_name_translation AS t
        ON r.product_category_name = t.column1

    GROUP BY t.column2

    ORDER BY avg_freight_per_category DESC;


-- Which categories experience the highest late-delivery percentages?

    WITH Order_Category AS
    (
        SELECT DISTINCT
            o.order_id,
            t.column2 AS category,
            CASE
                WHEN o.order_delivered_customer_date >
                     o.order_estimated_delivery_date
                THEN 1
                ELSE 0
            END AS Is_Late

        FROM orders AS o

        LEFT JOIN order_items AS i
            ON o.order_id = i.order_id

        LEFT JOIN products AS p
            ON i.product_id = p.product_id

        LEFT JOIN product_category_name_translation AS t
            ON p.product_category_name = t.column1

        WHERE o.order_status = 'delivered'
          AND o.order_delivered_customer_date IS NOT NULL
          AND o.order_estimated_delivery_date IS NOT NULL
    )

    SELECT
        category,

        SUM(Is_Late) AS Late_Orders,

        COUNT(*) AS Total_Delivered_Orders,

        ROUND(
            SUM(Is_Late) * 100.0 / NULLIF(COUNT(*), 0),
            2
        ) AS Late_Delivery_Percentage

    FROM Order_Category

    GROUP BY category

    ORDER BY Late_Delivery_Percentage DESC;


--  ****  || SELLER PERFORMANCE ANALYTICS || ****  



-- Which sellers generate the highest revenue?

    SELECT seller_id, SUM(price) as Revenue_by_seller
    FROM order_items 
    GROUP BY seller_id
    ORDER BY SUM(price) DESC;

--  Which sellers fulfil the highest number of orders?

    SELECT seller_id, COUNT(*) as TOTAL_ORDERS_PER_SELLER
    FROM order_items 
    GROUP BY seller_id
    ORDER BY COUNT(*) DESC;

-- Which sellers have the highest order cancellation rates?

SELECT
COUNT(*) AS Total_seller,
Cancellation_rate
from(
    SELECT
    seller_id,
    ROUND((cancel_no_per_seller *100 / total_orders_per_seller),2) AS Cancellation_rate

    FROM(
        SELECT 
            i.seller_id,
            SUM(CASE
                WHEN o.order_status = 'canceled'
                THEN 1
                ELSE 0
            END) AS cancel_no_per_seller,
            COUNT(*) AS total_orders_per_seller

        FROM orders AS o

        LEFT JOIN order_items AS i
            ON o.order_id = i.order_id

        GROUP BY i.seller_id) AS t
    )t
    GROUP BY Cancellation_rate
    ORDER BY Cancellation_rate;


-- Which sellers receive the highest and lowest customer ratings?

  SELECT 
COUNT(*) AS Total_sellers,
avg_rating
FROM(
    SELECT i.seller_id, AVG(r.review_score) AS avg_rating
    FROM order_items as i
    LEFT JOIN order_reviews as r
    ON i.order_id = r.order_id
    GROUP BY i.seller_id
    )t
GROUP BY avg_rating
ORDER BY avg_rating;

-- How concentrated is business revenue among the top-performing sellers?

SELECT
avg_rating,
SUM(Revenue_perct_by_seller) AS Total_Revenue_perct_of_sellers
FROM(
    SELECT 
    i.seller_id, 
    AVG(r.review_score) AS avg_rating,
    ROUND(SUM(i.price)*100/(SELECT SUM(price) FROM order_items) ,3) as Revenue_perct_by_seller
    FROM order_items as i
    
    LEFT JOIN order_reviews as r
    ON i.order_id = r.order_id
    
    GROUP BY i.seller_id)t
    GROUP BY avg_rating
    ORDER BY avg_rating;



--  ****  || ORDER & LOGISTICS ANALYTICS || ****  



--  What is the average time taken from purchase to delivery?

    SELECT
        ROUND(
            AVG(CAST(
                DATEDIFF(
                    DAY,
                    order_purchase_timestamp,
                    order_delivered_customer_date
                ) AS DECIMAL(10,2)
            )), 2
        ) AS Avg_Delivery_Days
    FROM orders
    WHERE order_status = 'delivered'
    AND order_delivered_customer_date IS NOT NULL;

--  How does actual delivery time compare with estimated delivery time? (late, early & on time percentages).

     SELECT DISTINCT
            o.order_id,
            CASE
        WHEN order_delivered_customer_date < order_estimated_delivery_date
            THEN 'Early'

        WHEN order_delivered_customer_date = order_estimated_delivery_date
            THEN 'On Time'

        WHEN order_delivered_customer_date > order_estimated_delivery_date
            THEN 'Late'
        END AS Delivery_Status

        INTO #Order_Delivery_Status

        FROM orders AS o

        WHERE o.order_status = 'delivered'
          AND o.order_delivered_customer_date IS NOT NULL
          AND o.order_estimated_delivery_date IS NOT NULL;


    SELECT
    ROUND(COUNT(*) * 100/ (SELECT COUNT(*) FROM orders WHERE order_status = 'delivered') , 3) AS EARLY_DELIVERY_PERCENATGE
    FROM #Order_Delivery_Status
    WHERE Delivery_Status = 'Early';

    SELECT
    ROUND(COUNT(*) * 100/ (SELECT COUNT(*) FROM orders WHERE order_status = 'delivered') , 3) AS ON_TIME_DELIVERY_PERCENATGE
    FROM #Order_Delivery_Status
    WHERE Delivery_Status = 'On Time';

    SELECT
    ROUND(COUNT(*) * 100/ (SELECT COUNT(*) FROM orders WHERE order_status = 'delivered') , 3) AS LATE_DELIVERY_PERCENATGE
    FROM #Order_Delivery_Status
    WHERE Delivery_Status = 'Late';



--  Which states have the longest average delivery times?

    SELECT c.customer_state,
    ROUND(
            AVG(CAST(
                DATEDIFF(DAY,o.order_purchase_timestamp, o.order_delivered_customer_date
                ) AS DECIMAL(10,2)
            )), 2
        ) AS Avg_Delivery_Days
    FROM orders as o
    LEFT JOIN customers as c
    ON c.customer_id = o.customer_id
    GROUP BY c.customer_state
    ORDER BY Avg_Delivery_Days DESC;


--  Which categories experience the longest delivery durations?

    SELECT
    t.column2 AS category,
    ROUND(
            AVG(CAST(
                DATEDIFF(DAY,o.order_purchase_timestamp, o.order_delivered_customer_date
                ) AS DECIMAL(10,2)
            )), 2
        ) AS Avg_Delivery_Days

    FROM orders as o
    LEFT JOIN order_items as i
        ON o.order_id = i.order_id
    LEFT JOIN products as p
        ON i.product_id = P.product_id
    LEFT JOIN product_category_name_translation as t
        ON p.product_category_name = t.column1

    GROUP BY t.column2
    ORDER BY Avg_Delivery_Days DESC;



--  ****  || PAYMENT ANALYTICS || ****  


--  What are the most commonly used payment methods?

    SELECT 
    payment_type,
    COUNT(*) AS payment_method_used 
    FROM order_payments 
    GROUP BY payment_type
    ORDER BY COUNT(*) DESC;


--  What percentage of payments involve multiple instalments?

    SELECT 
    ROUND(COUNT(*) *100/(SELECT COUNT(*) FROM order_payments) ,3) AS PERCT_payments_involving_multiple_installments
    FROM order_payments 
    WHERE payment_installments >1
    ORDER BY COUNT(*) DESC;


--  Which payment methods contribute the highest transaction value?

    SELECT
    payment_type,
    AVG(payment_value) AS payment_method_avg_value
    FROM order_payments 
    GROUP BY payment_type
    ORDER BY payment_method_avg_value DESC;




--  ****  || CUSTOMER SATISFACTION & REVIEW ANALYTICS || ****  



--  What is the average customer review score?

    SELECT 
    AVG(review_score) AS avg_customer_review 
    FROM order_reviews;

--  What percentage of customers give ratings of 1 or 2?

    SELECT
    ROUND(COUNT(*) * 100 / (SELECT COUNT(*) FROM order_payments) , 3) AS percent_low_review
    FROM order_reviews
    WHERE review_score = 1 or review_score = 2;


--  How does late delivery affect average customer review scores?

    SELECT 
    r.review_score,
    ROUND(
            AVG(CAST(
                DATEDIFF(DAY,o.order_purchase_timestamp, o.order_delivered_customer_date
                ) AS DECIMAL(10,2)
            )), 2
        ) AS Avg_Delivery_Days

    FROM orders as o

    LEFT JOIN order_reviews as r
        ON o.order_id = r.order_id

    WHERE order_delivered_customer_date > order_estimated_delivery_date

    GROUP BY r.review_score
    ORDER BY Avg_Delivery_Days DESC;
   

--  Which product categories receive the lowest customer ratings?

    SELECT 
    t.column2 AS category,
    AVG(r.review_score) AS avg_review_score_per_category
    FROM order_items as i
    LEFT JOIN order_reviews as r
    ON i.order_id = r.order_id
    LEFT JOIN products as p
    ON i.product_id = p.product_id
    LEFT JOIN product_category_name_translation as t
    ON p.product_category_name = t.column1

    GROUP BY t.column2
    ORDER BY avg_review_score_per_category DESC;

--  Which categories have both high sales and poor customer ratings?

    SELECT 
    t.column2 AS category,
    AVG(r.review_score) AS avg_review_score_per_category,
    SUM(i.price) AS revenue_per_category
    FROM order_items as i
    LEFT JOIN order_reviews as r
    ON i.order_id = r.order_id
    LEFT JOIN products as p
    ON i.product_id = p.product_id
    LEFT JOIN product_category_name_translation as t
    ON p.product_category_name = t.column1

    GROUP BY t.column2
    ORDER BY revenue_per_category DESC;
    





