# Project Overview

## 1. Introduction

In today's data-driven business environment, organisations generate large volumes of data through customer transactions, marketing activities, sales operations, and service interactions. However, raw data alone does not provide meaningful business value. The real challenge lies in identifying relevant patterns, understanding performance, and converting data into actionable insights.

The **Olist Business Analytics Project** aims to explore this process through two distinct analytical domains: E-commerce Analytics and Marketing Funnel Analytics.

Using SQL as the primary analytical tool, this project investigates business performance, customer behaviour, operational efficiency, and marketing effectiveness. The emphasis is on approaching data from a business perspective: identifying relevant questions, analysing the available information, and interpreting the results in the context of business decision-making.

## 2. Project Purpose

The central purpose of this project is to understand how business data can be used to evaluate performance, identify opportunities, and support better decisions.

The two datasets represent different stages and dimensions of business activity:

- **E-commerce Analytics:** Focuses on what happens after customers interact with an online marketplace, including purchasing behaviour, transactions, products, payments, delivery operations, and customer feedback.
- **Marketing Funnel Analytics:** Focuses on the journey from lead generation to successful business conversion, including lead sources, qualification, sales interactions, and deal outcomes.

Together, these analytical areas provide an opportunity to understand both transactional business performance and the effectiveness of the marketing-to-sales process.

## 3. Analytical Scope

### A. E-commerce Analytics

The e-commerce analysis focuses on understanding marketplace performance and identifying patterns across customers, products, orders, payments, and logistics.

**Key areas of investigation:**

1. **Sales Performance**
   - Understand overall order and sales trends.
   - Examine revenue distribution across different periods.
   - Identify important contributors to business performance.

2. **Product Performance**
   - Identify high-performing product categories.
   - Compare product-level and category-level performance.
   - Explore customer feedback across product categories.

3. **Customer Analytics**
   - Understand customer purchasing patterns.
   - Examine repeat-customer behaviour.
   - Explore customer distribution across geographical regions.

4. **Geographical Analysis**
   - Analyse customer and seller distribution.
   - Explore geographical patterns in marketplace activity.
   - Understand how location relates to business performance.

5. **Operational and Delivery Analysis**
   - Examine order fulfilment and delivery timelines.
   - Compare estimated and actual delivery performance.
   - Identify potential delays and operational inefficiencies.

6. **Payment and Review Analysis**
   - Understand payment methods and payment patterns.
   - Analyse customer ratings and review behaviour.
   - Explore relationships between delivery experience and customer feedback.

### B. Marketing Funnel Analytics

The marketing analysis focuses on understanding how potential business opportunities move through the lead-generation and sales-conversion process.

**Key areas of investigation:**

1. **Lead Generation**
   - Examine lead acquisition sources.
   - Identify important lead origins and landing pages.
   - Understand the distribution of leads across different channels.

2. **Lead Conversion**
   - Analyse the number of successfully converted leads.
   - Calculate and compare conversion rates.
   - Understand the movement from qualified leads to successful deals.

3. **Conversion Time Analysis**
   - Measure the time taken by qualified leads to convert into successful deals.
   - Identify patterns in the lead-to-deal conversion process.

4. **Business Segment Analysis**
   - Identify business segments with higher successful conversion volumes.
   - Compare conversion performance across different segments.

5. **Lead Characteristics and Behaviour**
   - Examine lead types and behavioural profiles.
   - Identify characteristics commonly associated with successful conversions.

6. **Sales Performance**
   - Analyse successful conversions associated with SDRs and sales representatives.
   - Compare sales performance across representatives.

7. **Successful Business Characteristics**
   - Investigate the characteristics that distinguish successfully converted businesses.
   - Identify patterns that may help improve lead qualification and sales strategies.

## 4. Data Validation and Quality Assessment

Before performing business analysis, the datasets undergo systematic data-quality checks.

The validation process focuses on:

- **Completeness:** Identifying missing or NULL values.
- **Uniqueness:** Checking duplicate records and validating key constraints.
- **Validity:** Identifying values that fall outside expected formats or ranges.
- **Consistency:** Checking logical relationships between fields and timestamps.
- **Referential Integrity:** Examining relationships between related tables and identifying unmatched records.

The objective is not to remove every unusual or missing value automatically. Instead, each issue is evaluated according to the dataset's structure and business context.

This distinction is important because some missing values, repeated records, or statistical outliers may represent legitimate business events rather than data errors.

## 5. Analytical Approach

The project follows a business-question-driven approach.

Each analytical section begins with a business question, followed by the identification of relevant tables and columns, the development of SQL logic, and the interpretation of the resulting output.

The general approach is:

**Business Question → Data Exploration → SQL Analysis → Result Interpretation → Business Insight**

This ensures that the analysis remains focused on solving business problems rather than simply demonstrating SQL syntax.

## 6. Tools and Technologies

| Technology | Application |
|---|---|
| SQL | Data validation and analytical querying |
| SQL Server | Relational database management |
| SQL Server Management Studio (SSMS) | Executing and managing SQL scripts |
| Power BI | Dashboard development and visualization |
| GitHub | Documentation and version control |

## 7. Expected Deliverables

The project is structured around the following deliverables:

- Project overview and documentation.
- Dataset descriptions and data-source documentation.
- E-commerce data-validation SQL script.
- Marketing data-validation SQL script.
- Data-quality findings and observations.
- E-commerce business analysis SQL script.
- Marketing funnel analysis SQL script.
- Business insights and, subsequently, visual dashboards.

## 8. Expected Outcomes

By the end of the project, the analysis aims to:

- Develop a structured understanding of e-commerce business performance.
- Identify patterns in customer purchasing and product performance.
- Evaluate order fulfilment and delivery operations.
- Understand lead-generation and sales-conversion effectiveness.
- Identify patterns associated with successful business conversions.
- Translate analytical results into meaningful business recommendations.

## 9. Project Status

**In Progress**

The project is being developed in phases. Data understanding and validation form the foundation, followed by business-oriented SQL analysis and visualization.

The final findings and recommendations will be documented after the corresponding analyses and visualizations have been completed and the results have been verified.

---

**Project Name:** Olist Business Analytics  
**Analytical Domains:** E-commerce Analytics and Marketing Funnel Analytics  
**Primary Focus:** Business Analysis using SQL  
