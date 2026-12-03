

/*

[ Ecommerce_Olist_Data_Analysis ]
For: Marketing Data

Purpose: 

--> Identify the most effective marketing acquisition channels.

--> Understand which channels generate high-quality leads.

--> Improve lead conversion efficiency.

--> Identify business segments that contribute most to successful seller acquisition.

--> Understand the time required to close deals.

--> valuate sales-team contribution and workload.

*/


SELECT * FROM closed_deals;

SELECT * FROM marketing_qualified_leads;

--  Which marketing channels generate the highest number of qualified leads?

SELECT 
	origin As marketing_channel,
	COUNT(*) AS No_qualified_leads

FROM
marketing_qualified_leads
GROUP BY origin
ORDER BY No_qualified_leads DESC;


--  Which marketing channels generate the highest number of successfully converted leads?

SELECT 
	m.origin,
	COUNT(*) AS No_converted_leads

FROM
closed_deals as c
LEFT JOIN marketing_qualified_leads AS m
	ON c.mql_id = m.mql_id

GROUP BY m.origin
ORDER BY COUNT(*) DESC;

--  What is the MQL-to-won-deal conversion rate for each marketing channel?


SELECT
    m.origin AS marketing_channel,

    COUNT(DISTINCT m.mql_id) AS total_mqls,

    COUNT(DISTINCT c.mql_id) AS won_deals,

    CAST(
        COUNT(DISTINCT c.mql_id) * 100.0
        / NULLIF(COUNT(DISTINCT m.mql_id), 0)
        AS DECIMAL(10,2)
    ) AS conversion_rate_percentage

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS c
    ON m.mql_id = c.mql_id

GROUP BY m.origin

ORDER BY conversion_rate_percentage DESC;

--  Which landing pages generate the highest number of qualified leads and successful conversions?

SELECT
    m.landing_page_id,

    COUNT(DISTINCT m.mql_id) AS total_qualified_leads,

    COUNT(DISTINCT c.mql_id) AS successful_conversions,

    CAST(
        COUNT(DISTINCT c.mql_id) * 100.0
        / NULLIF(COUNT(DISTINCT m.mql_id), 0)
        AS DECIMAL(10,2)
    ) AS conversion_rate_percentage

FROM marketing_qualified_leads AS m

LEFT JOIN closed_deals AS c
    ON m.mql_id = c.mql_id

GROUP BY
    m.landing_page_id

ORDER BY
    successful_conversions DESC;

--  How has lead generation and successful deal conversion changed month over month?

WITH Monthly_Leads AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(first_contact_date),
            MONTH(first_contact_date),
            1
        ) AS month_date,
        COUNT(DISTINCT mql_id) AS total_mqls
    FROM marketing_qualified_leads
    GROUP BY
        YEAR(first_contact_date),
        MONTH(first_contact_date)
),

Monthly_Deals AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(won_date),
            MONTH(won_date),
            1
        ) AS month_date,
        COUNT(DISTINCT mql_id) AS total_won_deals
    FROM closed_deals
    GROUP BY
        YEAR(won_date),
        MONTH(won_date)
),

Monthly_Analysis AS
(
    SELECT
        COALESCE(l.month_date, d.month_date) AS month_date,
        COALESCE(l.total_mqls, 0) AS total_mqls,
        COALESCE(d.total_won_deals, 0) AS total_won_deals
    FROM Monthly_Leads AS l
    FULL OUTER JOIN Monthly_Deals AS d
        ON l.month_date = d.month_date
),

MoM_Analysis AS
(
    SELECT
        *,
        LAG(total_mqls) OVER (ORDER BY month_date)
            AS previous_month_mqls,

        LAG(total_won_deals) OVER (ORDER BY month_date)
            AS previous_month_won_deals
    FROM Monthly_Analysis
)

SELECT
    FORMAT(month_date, 'yyyy-MM') AS month,

    total_mqls,
    previous_month_mqls,

    CAST(
        (total_mqls - previous_month_mqls) * 100.0
        / NULLIF(previous_month_mqls, 0)
        AS DECIMAL(10,2)
    ) AS mql_mom_growth_percentage,

    total_won_deals,
    previous_month_won_deals,

    CAST(
        (total_won_deals - previous_month_won_deals) * 100.0
        / NULLIF(previous_month_won_deals, 0)
        AS DECIMAL(10,2)
    ) AS won_deals_mom_growth_percentage

FROM MoM_Analysis
ORDER BY month_date;

--  What is the average time taken for a qualified lead to convert into a successful deal?

SELECT
    COUNT(DISTINCT c.mql_id) AS total_successful_deals,

    CAST(
        AVG(
            CAST(
                DATEDIFF(
                    DAY,
                    m.first_contact_date,
                    c.won_date
                ) AS DECIMAL(10,2)
            )
        ) AS DECIMAL(10,2)
    ) AS avg_conversion_days

FROM marketing_qualified_leads AS m

INNER JOIN closed_deals AS c
    ON m.mql_id = c.mql_id

WHERE
    m.first_contact_date IS NOT NULL
    AND c.won_date IS NOT NULL
    AND c.won_date >= m.first_contact_date;

--  Which business segments have the highest number of successful conversions?

SELECT
    business_segment,
    COUNT(DISTINCT mql_id) AS successful_deals

FROM closed_deals

GROUP BY business_segment

ORDER BY successful_deals DESC;

--  Which lead types and behaviour profiles are most common among successfully converted leads?

SELECT
    lead_type,
    COUNT(DISTINCT mql_id) AS successful_deals,

    CAST(
        COUNT(DISTINCT mql_id) * 100.0 /
        SUM(COUNT(DISTINCT mql_id)) OVER ()
        AS DECIMAL(10,2)
    ) AS deal_percentage

FROM closed_deals

GROUP BY lead_type

ORDER BY successful_deals DESC;

--  Which SDRs and sales representatives are associated with the highest number of won deals?

--SDRs' Contribution :-

SELECT
    sdr_id,
    COUNT(DISTINCT mql_id) AS total_won_deals,

    CAST(
        COUNT(DISTINCT mql_id) * 100.0 /
        SUM(COUNT(DISTINCT mql_id)) OVER ()
        AS DECIMAL(10,2)
    ) AS contribution_percentage

FROM closed_deals

GROUP BY sdr_id

ORDER BY total_won_deals DESC;

--SRs' Contribution :-
SELECT
    sr_id,
    COUNT(DISTINCT mql_id) AS total_won_deals,

    CAST(
        COUNT(DISTINCT mql_id) * 100.0 /
        SUM(COUNT(DISTINCT mql_id)) OVER ()
        AS DECIMAL(10,2)
    ) AS contribution_percentage

FROM closed_deals

GROUP BY sr_id

ORDER BY total_won_deals DESC;


--  What characteristics distinguish successfully converted businesses?

-- (i) Are successful businesses predominantly manufacturers or resellers?

SELECT
    business_type,
    COUNT(DISTINCT mql_id) AS successful_deals,

    CAST(
        COUNT(DISTINCT mql_id) * 100.0 /
        SUM(COUNT(DISTINCT mql_id)) OVER ()
        AS DECIMAL(10,2)
    ) AS percentage_contribution

FROM closed_deals

GROUP BY business_type

ORDER BY successful_deals DESC;


-- (ii) Do successfully converted businesses commonly have company registration?

SELECT
    has_company,
    COUNT(DISTINCT mql_id) AS successful_deals

FROM closed_deals

GROUP BY has_company

ORDER BY successful_deals DESC;



-- (iii) Do successfully converted businesses tend to have larger product catalogues?

SELECT
    AVG(CAST(declared_product_catalog_size AS DECIMAL(10,2)))
        AS average_catalog_size,

    MIN(declared_product_catalog_size) AS minimum_catalog_size,

    MAX(declared_product_catalog_size) AS maximum_catalog_size

FROM closed_deals;


-- (iv) Which stock categories are most common among successful businesses?

SELECT
    average_stock,
    COUNT(DISTINCT mql_id) AS successful_deals

FROM closed_deals

GROUP BY average_stock

ORDER BY successful_deals DESC;

