
/*

[ Ecommerce_Olist_Data_Validation ]
For: Ecommerce Data
Purpose: To check Data Integrity, completeness, data consistency 
         before proceeding to Data analysis. 

*/


/*
Olist Orders Data (dbo.orders)
*/

SELECT * FROM orders;

--Total no. of rows
SELECT COUNT(*) as total_order_rows FROM orders;

--If there are any missing Ids
SELECT * 
FROM orders
WHERE order_id is null or TRIM(order_id) = '' or
customer_id is null or TRIM(customer_id) = '' or
order_status is null or TRIM(order_status) = '';

--If there are any null values
SELECT
    SUM(case when  order_purchase_timestamp is null then 1 else 0 end) as null_purchase_timestamp,
    SUM(case when  order_approved_at is null then 1 else 0 end) as null_order_approved_at,
    SUM(case when  order_delivered_carrier_date is null then 1 else 0 end) as null_order_delivered_carrier_date,
    SUM(case when  order_delivered_customer_date is null then 1 else 0 end) as null_order_delivered_customer_date,
    SUM(case when  order_estimated_delivery_date is null then 1 else 0 end) as null_order_estimated_delivery_date
FROM orders;

SELECT order_status,order_approved_at, order_delivered_carrier_date, order_delivered_customer_date
FROM orders
WHERE order_approved_at is null and order_delivered_carrier_date is null and order_delivered_customer_date is null 
and order_status != 'canceled';

SELECT DISTINCT order_status FROM orders;

SELECT order_status,order_approved_at, order_delivered_carrier_date, order_delivered_customer_date
FROM orders
WHERE order_approved_at is null and order_delivered_carrier_date is null and order_delivered_customer_date is null 
and order_status = 'canceled';

--Checking for Duplicate order_id
SELECT
    order_id,
    count(*) as count_id
FROM orders
GROUP by order_id
HAVING count(*) > 1;

--Checking for suspicious dates according to time stamps

/*
correct order for timestamp = 
    order_purchase_timestamp < order_approved_at < order_delivered_carrier_date < order_delivered_customer_date
    */

SELECT *
FROM orders
WHERE order_purchase_timestamp > order_approved_at;

SELECT *
FROM orders
WHERE order_delivered_carrier_date < order_approved_at;

SELECT *
FROM orders
WHERE order_delivered_carrier_date > order_delivered_customer_date;


--Checking for status consistency

-- Orders marked as “delivered” but missing delivered dates
SELECT *
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

-- Orders marked “canceled” but have delivery dates (impossible) 
SELECT *
FROM orders
WHERE order_status = 'canceled'
  AND order_delivered_customer_date IS NOT NULL;





/*
Olist Products Data (dbo.products)
*/

SELECT * FROM products;

--Total no. of rows
SELECT COUNT(*) AS total_rows
FROM products;

--checking for null values
SELECT
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS product_id_nulls,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS category_nulls,
    SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS category_name_length_nulls,
    SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS description_length_nulls,
    SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS photos_nulls,
    SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS weight_nulls,
    SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS length_nulls,
    SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS height_nulls,
    SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS width_nulls
FROM products;

--Checking for duplicate id
SELECT
    product_id,
    COUNT(*) AS countid
from products
group by product_id
having count(*) > 1;


--  Suspicious numeric values
-- Zero dimensions/weight can indicate missing or unrecorded attributes;
-- negative values are more clearly invalid. Inspect before changing data.


SELECT *
FROM products
WHERE product_name_lenght < 0
   OR product_description_lenght < 0
   OR product_photos_qty < 0
   OR product_weight_g <= 0
   OR product_length_cm <= 0
   OR product_height_cm <= 0
   OR product_width_cm <= 0;


--Checking Product Category Consistency
--(a) no. of products per category

SELECT 
    product_category_name,
    COUNT(*) as productcount
FROM products
GROUP BY product_category_name
ORDER BY productcount DESC;

--(b) blank category values

SELECT *
FROM products
WHERE product_category_name is null;






/*
Olist sellers Data (dbo.sellers)
*/

SELECT * from sellers;

--Total no. of rows
SELECT
COUNT(*)
FROM sellers;

--checking for null values
SELECT
    SUM(CASE WHEN seller_id is null THEN 1 ELSE 0 END) AS NULL_SELLER_ID,
    SUM(CASE WHEN seller_zip_code_prefix is null THEN 1 ELSE 0 END) AS NULL_seller_zip_code_prefix,
    SUM(CASE WHEN seller_city is null THEN 1 ELSE 0 END) AS NULL_seller_city,
    SUM(CASE WHEN seller_state is null THEN 1 ELSE 0 END) AS NULL_seller_state
FROM sellers;


--Checking for duplicate id
SELECT
    seller_id,
    COUNT(*) AS count_seller_id
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;


--count of city and state
SELECT
    COUNT(DISTINCT seller_city) AS unique_cities,
    COUNT(DISTINCT seller_state) AS unique_states
FROM sellers;

--  INVALID STATE CODES (VALID STATE CODE must be 2-letter codes)
SELECT 
    seller_state
FROM sellers
WHERE LEN(seller_state) > 2;

--ZIP code validation
SELECT 
    seller_zip_code_prefix
FROM sellers
WHERE seller_zip_code_prefix < 0;

--City names containing numbers (anywhere)
SELECT *
FROM sellers
WHERE seller_city LIKE '%[0-9]%';




/*
Olist customers Data (dbo.customers)
*/

SELECT * FROM customers;

--Total no. of rows
SELECT
COUNT(*)
FROM customers;

--checking for null values
SELECT
    SUM(CASE WHEN customer_id is null THEN 1 ELSE 0 END) AS NULL_customer_ID,
    SUM(CASE WHEN customer_unique_id is null THEN 1 ELSE 0 END) AS NULL_customer_unique_id,
    SUM(CASE WHEN customer_zip_code_prefix is null THEN 1 ELSE 0 END) AS NULL_customer_zip_code_prefix,
    SUM(CASE WHEN customer_city is null THEN 1 ELSE 0 END) AS NULL_customer_city,
    SUM(CASE WHEN customer_state is null THEN 1 ELSE 0 END) AS NULL_customer_state
FROM customers;


--Checking for duplicate id

/*

customer_id versus customer_unique_id : customer_id identifies a customer record associated with an order, 
while customer_unique_id identifies the underlying customer across records

*/

SELECT
    customer_id,
    COUNT(*) AS count_customer_id
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    customer_unique_id,
    COUNT(*) AS count_customer_unique_id
FROM customers
GROUP BY customer_unique_id
ORDER BY count_customer_unique_id DESC;

--  Unique city and state count 
SELECT 
    COUNT(DISTINCT customer_city) AS unique_cities,
    COUNT(DISTINCT customer_state) AS unique_states
FROM customers;

-- Checking for invalid state codes (must be 2 letters)
SELECT 
    customer_state
FROM customers
WHERE LEN(customer_state) > 2;

--ZIP code validation
SELECT 
    customer_zip_code_prefix
FROM customers
where customer_zip_code_prefix < 0;

--City names containing numbers (anywhere)
SELECT *
FROM customers
WHERE customer_city LIKE '%[0-9]%';





/*
Olist geolocation Data (dbo.geolocation)
*/

SELECT * FROM geolocation;

--Total no. of rows
SELECT
COUNT(*)
FROM geolocation;

--checking for null values
SELECT
    SUM(CASE WHEN geolocation_zip_code_prefix is null THEN 1 ELSE 0 END) AS NULL_geolocation_zip_code_prefix,
    SUM(CASE WHEN geolocation_lat is null THEN 1 ELSE 0 END) AS NULL_geolocation_lat,
    SUM(CASE WHEN geolocation_lng is null THEN 1 ELSE 0 END) AS NULL_geolocation_lng,
    SUM(CASE WHEN geolocation_city is null THEN 1 ELSE 0 END) AS NULL_geolocation_city,
    SUM(CASE WHEN geolocation_state is null THEN 1 ELSE 0 END) AS NULL_geolocation_state
FROM geolocation;

--Checking for duplicate id

SELECT
    customer_id,
    COUNT(*) AS count_customer_id
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    customer_unique_id,
    COUNT(*) AS count_customer_unique_id
FROM customers
GROUP BY customer_unique_id
ORDER BY count_customer_unique_id DESC;

--LATITUDE / LONGITUDE RANGE VALIDATION
-- Brazil latitude range approx:  -34 to +6
-- Brazil longitude range approx: -74 to -34

select * from geolocation
where geolocation_lat NOT BETWEEN -34 AND 6
   OR geolocation_lng NOT BETWEEN -74 AND -34;


--STATE CODE VALIDATION
SELECT *
FROM geolocation
WHERE LEN(geolocation_state) != 2;

--CHECK FOR MULIPLE ZIP–CITY–STATE–COORDINATE ROWS
SELECT 
    geolocation_zip_code_prefix,
    geolocation_city,
    geolocation_state,
    COUNT(*) AS occurrences
FROM geolocation
GROUP BY geolocation_zip_code_prefix,geolocation_city,geolocation_state
HAVING COUNT(*) > 1;





/*
Olist order_items Data (dbo.order_items)
*/

SELECT * FROM order_items;

--Total no. of rows
SELECT
COUNT(*)
FROM order_items;

--checking for null values
SELECT
    SUM(CASE WHEN order_id is null THEN 1 ELSE 0 END) AS NULL_order_id,
    SUM(CASE WHEN order_item_id is null THEN 1 ELSE 0 END) AS NULL_order_item_id,
    SUM(CASE WHEN product_id is null THEN 1 ELSE 0 END) AS NULL_product_id,
    SUM(CASE WHEN seller_id is null THEN 1 ELSE 0 END) AS NULL_seller_id,
    SUM(CASE WHEN shipping_limit_date is null THEN 1 ELSE 0 END) AS NULL_shipping_limit_date,
    SUM(CASE WHEN price is null THEN 1 ELSE 0 END) AS NULL_price,
    SUM(CASE WHEN freight_value is null THEN 1 ELSE 0 END) AS NULL_freight_value
FROM order_items;


-- CHECK FOR DUPLICATES (order_id + order_item_id must be UNIQUE)
SELECT 
    order_id, order_item_id, COUNT(*) AS occurrences
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;


-- PRICE CHECKING

-- Zero or negative prices, freight values
SELECT *
FROM order_items
WHERE price <= 0 or freight_value <= 0;


-- PRICE vs FREIGHT sanity check
-- Freight should not exceed product price except rare cases
SELECT *
FROM order_items
WHERE freight_value > price;


-- PRODUCT REPEAT PURCHASE CHECK

SELECT 
    product_id,
    COUNT(*) AS total_items_sold
FROM order_items
GROUP BY product_id
ORDER BY total_items_sold DESC;


-- SHIPPING LIMIT CONSISTENCY
-- shipping_limit_date should be AFTER order purchase date

SELECT 
    oi.*, 
    o.order_purchase_timestamp
FROM order_items oi
JOIN orders o 
on oi.order_id = o.order_id
WHERE oi.shipping_limit_date < o.order_purchase_timestamp;





/*
Olist order_payment Data (dbo.order_payments)
*/

SELECT * FROM order_payments;

--Total no. of rows
SELECT
COUNT(*)
FROM order_payments;

--checking for null values
SELECT
    SUM(CASE WHEN order_id is null THEN 1 ELSE 0 END) AS NULL_order_id,
    SUM(CASE WHEN payment_sequential is null THEN 1 ELSE 0 END) AS NULL_payment_sequential,
    SUM(CASE WHEN payment_type is null THEN 1 ELSE 0 END) AS NULL_payment_type,
    SUM(CASE WHEN payment_installments is null THEN 1 ELSE 0 END) AS NULL_payment_installments,
    SUM(CASE WHEN payment_value is null THEN 1 ELSE 0 END) AS NULL_payment_value
FROM order_payments;


-- CHECK FOR DUPLICATES (order_id + payment_sequential must be UNIQUE)
SELECT 
    order_id, payment_sequential, COUNT(*) AS occurrences
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

-- Invalid numbers
SELECT
*
FROM order_payments
where payment_value < 0 or payment_installments < 0  ;


--Checking fot OUTLIERS
WITH PaymentQuartiles AS (
SELECT
        payment_value,
        PERCENTILE_CONT(0.25)
            WITHIN GROUP (ORDER BY payment_value)
            OVER () AS Q1,

        PERCENTILE_CONT(0.75)
            WITHIN GROUP (ORDER BY payment_value)
            OVER () AS Q3
    FROM order_payments
    WHERE payment_value IS NOT NULL
),
PaymentLimits AS (
    SELECT
        payment_value,
        Q1,
        Q3,
        Q3 - Q1 AS IQR,
        Q1 - 1.5 * (Q3 - Q1) AS Lower_Limit,
        Q3 + 1.5 * (Q3 - Q1) AS Upper_Limit
    FROM PaymentQuartiles)

SELECT *
FROM PaymentLimits
WHERE payment_value < Lower_Limit
   OR payment_value > Upper_Limit
ORDER BY payment_value DESC;


--Payment methods
SELECT
    distinct(payment_type)
FROM order_payments;

--Multiple Payments Per Order
SELECT
    order_id,
    Count(*) AS Total_number_of_payments,
    Sum(payment_value) AS Total_amount_paid
FROM order_payments
GROUP BY order_id
HAVING COUNT(*) >1
ORDER BY Total_number_of_payments DESC;





/*
Olist order reviews Data (dbo.order_reviews)
*/

SELECT * FROM order_reviews;

--Total no. of rows
SELECT
COUNT(*)
FROM order_reviews;

--checking for null values
SELECT
    SUM(CASE WHEN review_id is null THEN 1 ELSE 0 END) AS NULL_review_id,
    SUM(CASE WHEN order_id is null THEN 1 ELSE 0 END) AS NULL_order_id,
    SUM(CASE WHEN review_score is null THEN 1 ELSE 0 END) AS NULL_review_score,
    SUM(CASE WHEN review_comment_title is null THEN 1 ELSE 0 END) AS NULL_review_comment_title,
    SUM(CASE WHEN review_comment_message is null THEN 1 ELSE 0 END) AS NULL_review_comment_message,
    SUM(CASE WHEN review_creation_date is null THEN 1 ELSE 0 END) AS NULL_review_creation_date,
    SUM(CASE WHEN review_answer_timestamp is null THEN 1 ELSE 0 END) AS NULL_review_answer_timestamp
FROM order_reviews;
--87658 NULL comment title and 58256 comment message


-- CHECK FOR DUPLICATES of review_id
SELECT 
    review_id, 
    COUNT(*) AS occurrences
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

--VALIDATE REVIEW SCORE RANGE (must be 1 to 5)
SELECT *
FROM order_reviews
WHERE review_score NOT BETWEEN 1 AND 5;


---TIMESTAMP CONSISTENCY CHECKS

--Review created BEFORE the order was placed -> INVALID
SELECT 
    r.*, 
    o.order_purchase_timestamp
FROM order_reviews r
JOIN orders o 
on r.order_id = o.order_id
WHERE r.review_creation_date < o.order_purchase_timestamp;


--Review created BEFORE the product was delivered -> SUSPICIOUS
SELECT 
    r.*,
    o.order_delivered_customer_date
FROM order_reviews r
JOIN orders o 
on r.order_id = o.order_id
WHERE o.order_delivered_customer_date IS NOT NULL
  AND r.review_creation_date < o.order_delivered_customer_date;


--Review answer timestamp BEFORE customer created review -> INVALID
SELECT *
FROM order_reviews
WHERE review_answer_timestamp < review_creation_date;


--LENGTH CHECKS FOR COMMENTS
--Extremely short reviews
SELECT *
FROM order_reviews
WHERE review_comment_message IS NOT NULL
  AND LEN(review_comment_message) < 5;

--Extremely long reviews (spam-like)
SELECT *
FROM order_reviews
WHERE LEN(review_comment_message) > 500;

--MATCH REVIEWS WITH ORDERS (missing order_id problems)
SELECT *
FROM order_reviews
WHERE order_id NOT IN (SELECT order_id FROM orders);




/*
Olist Product category translated name Data (dbo.product_category_name_translation)
*/

SELECT * FROM product_category_name_translation;

--Total no. of rows
SELECT
COUNT(*)
FROM product_category_name_translation;

--checking for null values
SELECT
    SUM(CASE WHEN column1 is null THEN 1 ELSE 0 END) AS NULL_coloumn1,
    SUM(CASE WHEN column2 is null THEN 1 ELSE 0 END) AS NULL_column2
FROM product_category_name_translation;


-- CHECK FOR DUPLICATES (order_id + payment_sequential must be UNIQUE)
SELECT 
column1, 
COUNT(*) AS occurrences
FROM product_category_name_translation
GROUP BY column1
HAVING COUNT(*) > 1;


--CHECK FOR INVALID CHARACTERS (numbers, symbols)
SELECT *
FROM product_category_name_translation
WHERE column1 LIKE '%[0-9]%';

SELECT *
FROM product_category_name_translation
WHERE column2 LIKE '%[0-9]%';


--CHECK CATEGORY NAMES NOT PRESENT IN PRODUCTS TABLE
SELECT pct.column1
FROM product_category_name_translation pct
LEFT JOIN products p
  ON pct.column1 = p.product_category_name
WHERE p.product_id IS NULL;

















