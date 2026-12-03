/*

[ Ecommerce_Olist_Data_Validation ]
For: Marketing Data
Purpose: To check Data Integrity, completeness, data consistency 
         before proceeding to Data analysis. 

*/



/*
Olist marketing_qualified_leads Data (dbo.marketing_qualified_leads)
*/

SELECT * FROM marketing_qualified_leads;

--Total no. of rows
SELECT COUNT(*) as total_order_rows FROM marketing_qualified_leads;

--If there are any missing Ids
SELECT * 
FROM marketing_qualified_leads
WHERE mql_id is null or trim(mql_id) = '' or
landing_page_id is null or trim(landing_page_id) = '';


--If there are any null values
SELECT
    SUM(case when  mql_id is null then 1 else 0 end) as null_mql_id,
    SUM(case when  first_contact_date is null then 1 else 0 end) as null_first_contact_date,
    SUM(case when  landing_page_id is null then 1 else 0 end) as null_landing_page_id,
    SUM(case when  origin is null then 1 else 0 end) as null_origin
FROM marketing_qualified_leads;



--Checking for Duplicate order_id
SELECT
    mql_id,
    count(*) as count_id
FROM marketing_qualified_leads
GROUP by mql_id 
HAVING count(*) > 1;



--Date range validation (lead acquisition window)
SELECT
    MIN(first_contact_date) AS earliest_contact,
    MAX(first_contact_date) AS latest_contact
FROM marketing_qualified_leads;


--Lead origin distribution
SELECT origin, COUNT(*) AS leads
FROM marketing_qualified_leads
GROUP BY origin
ORDER BY leads DESC;




/*
Olist closed_deals Data (dbo.closed_deals)
*/

select * from closed_deals;

--Total no. of rows
select count(*) as total_order_rows from closed_deals;

--If there are any missing Ids
select * 
from closed_deals
where mql_id is null or trim(mql_id) = '' or
seller_id is null or trim(seller_id) = '' or
sdr_id is null or trim(sdr_id) = '' or
sr_id is null or trim(sr_id) = '' or
seller_id is null or trim(seller_id) = '';


--If there are any null values
SELECT
    SUM(case when  mql_id is null then 1 else 0 end) as null_mql_id,
    SUM(case when  seller_id is null then 1 else 0 end) as null_seller_id,
    SUM(case when  sdr_id is null then 1 else 0 end) as null_sdr_id,
    SUM(case when  sr_id is null then 1 else 0 end) as null_sr_id,
    SUM(case when  won_date is null then 1 else 0 end) as null_won_date,
    SUM(case when  business_segment is null then 1 else 0 end) as null_business_segment,
    SUM(case when  lead_behaviour_profile is null then 1 else 0 end) as null_lead_behaviour_profile,
    SUM(case when  has_company is null then 1 else 0 end) as null_has_company,
    SUM(case when  has_gtin is null then 1 else 0 end) as null_has_gtin,
    SUM(case when  average_stock is null then 1 else 0 end) as null_average_stock,
    SUM(case when  business_type is null then 1 else 0 end) as null_business_type,
    SUM(case when  declared_product_catalog_size is null then 1 else 0 end) as null_declared_product_catalog_size,
    SUM(case when  declared_monthly_revenue is null then 1 else 0 end) as null_declared_monthly_revenue
FROM closed_deals;



--Checking for Duplicate order_id
SELECT mql_id, 
COUNT(*) AS occurrences
FROM closed_deals
GROUP BY mql_id
HAVING COUNT(*) > 1;


--Seller linkage integrity
SELECT COUNT(*) AS missing_seller_links
FROM closed_deals c
LEFT JOIN sellers s
  ON c.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

/*Interpretation: 
Not all marketing-acquired sellers appear in the marketplace sellers table. 
This is expected, as the funnel includes leads that did not become active sellers. */

--Deal date vs lead date consistency
SELECT *
FROM closed_deals c
JOIN marketing_qualified_leads m
  ON c.mql_id = m.mql_id
WHERE c.won_date < m.first_contact_date;

/*Interpretation: 
One record shows a deal closure date earlier than the initial contact date. 
This appears to be an isolated CRM data entry inconsistency. */

-- Boolean field distribution (data normalization check)
SELECT
    has_company,
    COUNT(*) AS count
FROM closed_deals
GROUP BY has_company;

/* Interpretation: NULL values indicate missing or unreported attributes rather than data errors.*/

SELECT
    has_gtin,
    COUNT(*) AS count
FROM closed_deals
GROUP BY has_gtin;

/*Interpretation: 
 GTIN information is not consistently captured in the marketing source data. 
 NULL values were preserved to avoid introducing assumptions during normalization.*/ 

-- Deal date range validation
SELECT
    MIN(won_date) AS earliest_deal,
    MAX(won_date) AS latest_deal
FROM closed_deals;


-- Revenue sanity check
SELECT
    MIN(declared_monthly_revenue) AS min_revenue,
    MAX(declared_monthly_revenue) AS max_revenue
FROM closed_deals;


-- Percentage of closed deals with declared revenue
SELECT
    ROUND(SUM(
        CASE WHEN declared_monthly_revenue IS NOT NULL THEN 1 ELSE 0 END) * 100.0 / COUNT(*),2) AS pct_with_revenue
FROM closed_deals;


-- Percentage of closed deals with non-zero declared revenue
SELECT
    ROUND(SUM(
        CASE WHEN declared_monthly_revenue IS NOT NULL 
                 AND declared_monthly_revenue > 0 
            THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2)AS pct_with_nonzero_revenue
FROM closed_deals;




