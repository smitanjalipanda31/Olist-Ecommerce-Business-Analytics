# Olist E-commerce & Marketing Analysis

**SQL-based business analysis | E-commerce performance + Marketing lead acquisition**

## Project snapshot

This project uses SQL to analyse two sides of Olist's business:

- **E-commerce:** customers, orders, products, sellers, payments, delivery and reviews.
- **Marketing:** qualified leads, acquisition channels, landing pages, business profiles and sales-team outcomes.

The goal: identify what drives revenue, where the business is losing opportunities, and what Olist should improve next.

---

# Part A — E-commerce Analysis

## 1. Customer & Geographical Performance

### Where is Olist's customer base concentrated?

São Paulo is Olist's biggest market by a wide margin.

- **São Paulo:** 41,746 customers
- **Rio de Janeiro:** 12,852
- **Minas Gerais:** 11,635

São Paulo has more than three times the customers of Rio de Janeiro. The Southeast is the strongest customer region in the supplied results.

**What this means:** Olist's customer base is heavily concentrated in a few major states.

**What Olist should do:** Protect service quality and seller availability in São Paulo, Rio de Janeiro and Minas Gerais before spreading resources too thinly across smaller markets.

### Which cities generate the most orders?

- **São Paulo:** 15,540 orders — highest
- **Rio de Janeiro:** 6,882
- **Belo Horizonte:** 2,773
- **Brasília:** 2,131

São Paulo generates more than twice as many orders as Rio de Janeiro.

**Business takeaway:** São Paulo is the most important city-level demand centre in this analysis.

**Action:** Prioritise inventory availability, delivery capacity and local seller coverage in São Paulo and Rio de Janeiro.

### Are customers coming back?

- **One-time customers:** 93,099
- **Repeat customers:** 2,997
- **Repeat-customer rate:** **3.12%**
- **Average orders per customer:** **1.03**
- **Average time between purchases:** **85 days**

Only a small share of customers make another purchase. The average customer places almost one order.

**Business takeaway:** Customer retention is one of Olist's clearest growth opportunities.

**Action:** Trigger personalised follow-ups after purchase, recommend related products and test second-purchase offers before customers become inactive.

### When do customers make their second purchase?

| Observation window | Second-purchase rate |
|---|---:|
| Within 3 months | 2.39% |
| Within 6 months | 3.66% |
| Within 12 months | 9.96% |

The rate rises to 9.96% within 12 months, but remains low overall.

**Business takeaway:** Many customers do not return quickly, and some take several months to make another purchase.

**Action:** Build a simple retention journey: early product recommendations, 3–6 month re-engagement and later win-back campaigns.

### Who contributes the most revenue?

| Customer segment | Revenue contribution |
|---|---:|
| Top 20% | **53.77%** |
| Middle 30% | 27.11% |
| Bottom 50% | 19.12% |

The top 20% of customers generate more than half of the reported revenue.

**Business takeaway:** Olist depends heavily on a relatively small high-value customer segment.

**Action:** Protect these customers with relevant recommendations and reliable service. Identify what they buy and encourage similar behaviour among medium-value customers.

---

## 2. Product & Revenue Performance

### Which product categories generate the most revenue?

| Product category | Revenue |
|---|---:|
| Bed, Bath & Table | **1,712,553.67** |
| Health & Beauty | 1,657,373.12 |
| Computers & Accessories | 1,585,330.45 |
| Furniture & Decor | 1,430,176.39 |
| Watches & Gifts | 1,429,216.68 |

Bed, Bath & Table is the highest-revenue category, followed by Health & Beauty and Computers & Accessories.

**Business takeaway:** Household, personal-care and technology categories are major revenue contributors.

**Action:** Protect product availability and seller coverage in these categories. Use bundles and cross-selling to grow basket value.

### Which categories contribute the least?

The lowest reported category revenues include:

- Security & Services: **324.51**
- Fashion Childrens Clothes: 785.67
- CDs, DVDs & Musicals: 1,199.43
- Home Comfort 2: 1,710.54

These categories contribute very little revenue compared with the leaders.

**Business takeaway:** These categories deserve a closer performance review, not an automatic removal.

**Action:** Check demand, margins, product availability and cross-selling value before changing the assortment.

### Where are shipping costs highest?

| Product category | Average freight |
|---|---:|
| Computers | **48.45** |
| Home Appliances 2 | 44.54 |
| Furniture, Mattress & Upholstery | 42.91 |
| Kitchen, Dining, Laundry & Garden Furniture | 42.70 |
| Furniture Bedroom | 42.50 |

Computers and bulky home/furniture categories have the highest average freight charges in the supplied results.

**Business takeaway:** Shipping can put pressure on the customer experience and economics of these categories.

**Action:** Review packaging, carrier rates and fulfilment options. Compare freight with order value before deciding where to intervene.

### Which categories experience the most late deliveries?

| Category | Late-delivery rate | Late orders |
|---|---:|---:|
| Home Comfort 2 | **16.67%** | 4 |
| Furniture, Mattress & Upholstery | 13.51% | 5 |
| Audio | 12.93% | 45 |
| Fashion Underwear & Beach | 12.82% | 15 |
| Books Technical | 10.94% | 28 |

Home Comfort 2 has the highest rate, but Audio has a much larger number of late orders.

**Business takeaway:** A high late-delivery percentage and a high number of affected orders are not the same thing.

**Action:** Investigate both the rate and order count. Start with categories such as Audio where late deliveries affect more customers.

---

## 3. Seller Performance

### Which sellers generate the most revenue?

The top seller generated **229,472.63** in reported item revenue. The next two generated **222,776.05** and **200,472.92**.

**Business takeaway:** A small group of sellers contributes substantial marketplace revenue.

**Action:** Retain strong sellers and study their fulfilment practices. Assess revenue together with cancellations, ratings and delivery performance.

### Which sellers handle the most order items?

The top seller fulfilled **2,033 order items**, followed by sellers with **1,987** and **1,931**.

**Business takeaway:** Some sellers carry a high share of fulfilment activity.

**Action:** Monitor their stock availability and dispatch performance. High-volume sellers need strong operational support.

### Are sellers cancelling orders?

- **2,830 sellers** recorded a 0% cancellation rate.
- **39 sellers** recorded a 100% cancellation rate.

Most sellers show no recorded cancellations, but the 39 sellers at 100% need attention.

**Business takeaway:** A small group may be creating a disproportionate cancellation risk.

**Action:** Investigate stock accuracy and order acceptance. Always check the number of orders behind a cancellation rate; 100% on one order is different from 100% on many orders.

### Do higher-rated sellers contribute more revenue?

| Seller rating | Revenue contribution |
|---|---:|
| 4 stars | **64.353%** |
| 3 stars | 31.839% |
| 2 stars | 2.132% |
| 5 stars | 1.220% |
| 1 star | 0.803% |

Four-star sellers contribute the largest reported revenue share.

**Business takeaway:** The 4-star seller group is commercially important, while the 3-star group also represents a large revenue opportunity.

**Action:** Protect the service quality of 4-star sellers and focus improvement plans on 3-star sellers. Interpret the 5-star share carefully because the group is comparatively small.

---

## 4. Delivery & Logistics

### How long does delivery take?

- **Average delivery time:** **12.50 days**
- **Early deliveries:** approximately 91%
- **On-time deliveries:** reported as 0%
- **Late deliveries:** approximately 8%

Most orders are reported as arriving early. The zero on-time figure is unusual and should be checked against the SQL logic.

**Business takeaway:** Average delivery is about 12.5 days, but the early/on-time/late classification needs validation.

**Action:** Validate the on-time definition, then monitor delivery performance by state, category and seller.

### Which states take the longest to receive orders?

| State | Average delivery time |
|---|---:|
| RR | **29.34 days** |
| AP | 27.18 days |
| AM | 26.36 days |
| AL | 24.50 days |
| PA | 23.73 days |
| SP | **8.70 days** |

RR has the longest reported delivery time, while SP has the shortest.

**Business takeaway:** Delivery performance varies sharply by geography.

**Action:** Review carrier coverage, route complexity and seller dispatch locations in RR, AP and AM. Use realistic delivery estimates for long-distance routes.

### Which categories take longest to deliver?

- **Office Furniture:** 20.79 days
- Christmas Supplies: 15.67 days
- Fashion Shoes: 15.40 days
- Security & Services: 15.00 days
- Home Comfort 2: 14.53 days

Office Furniture takes notably longer than the other listed categories.

**Action:** Review bulky-item handling, packaging and carrier suitability for furniture and other slow-delivery categories.

---

## 5. Payments & Customer Experience

### How do customers pay?

| Payment method | Uses |
|---|---:|
| Credit card | **76,795** |
| Boleto | 19,784 |
| Voucher | 5,775 |
| Debit card | 1,529 |

Credit cards dominate, with boleto in second place.

**Action:** Keep credit-card checkout smooth and ensure boleto remains easy to use.

### Are instalments important?

Approximately **49%** of payments involve more than one instalment.

**Business takeaway:** Instalments are a meaningful part of the payment experience.

**Action:** Make instalment options clear at checkout and examine their use by product category and order value.

### Which payment method has the highest average transaction value?

| Payment method | Average payment |
|---|---:|
| Credit card | **163.32** |
| Boleto | 145.03 |
| Debit card | 142.57 |
| Voucher | 65.70 |

Credit-card transactions have the highest average payment value in the supplied output.

**Action:** Analyse payment method alongside order value and conversion; do not assume the payment method itself causes higher spending.

### How satisfied are customers?

- **Average review score:** approximately **4/5**
- **Low ratings (1–2):** approximately **14%**

The average score is positive, but roughly one in seven reviews is still a low rating.

**Business takeaway:** The overall score hides a meaningful group of poor customer experiences.

**Action:** Investigate low-rated orders by seller, product category and delivery status. Focus on recurring causes, not just the overall average.

### Does late delivery relate to lower ratings?

Among late-delivered orders:

| Review score | Average delivery time |
|---|---:|
| 1 star | **36.08 days** |
| 2 stars | 32.71 days |
| 3 stars | 29.93 days |
| 4 stars | 26.72 days |
| 5 stars | 24.35 days |

Lower ratings are associated with longer delivery times in this subset.

**Business takeaway:** Long delays appear alongside poorer customer feedback.

**Action:** Prioritise delayed orders for proactive customer communication and service recovery. This is an association, not proof of causation.

### Which high-revenue categories need customer-experience attention?

| Category | Average rating | Reported revenue |
|---|---:|---:|
| Bed, Bath & Table | 3 | 1,050,936.61 |
| Computers & Accessories | 3 | 919,640.54 |
| Furniture & Decor | 3 | 736,282.47 |
| Telephony | 3 | 323,839.40 |
| Office Furniture | 3 | 275,224.49 |

These categories combine meaningful revenue with an average rating of 3.

**Business takeaway:** Olist has an opportunity to improve customer experience in categories that matter commercially.

**Action:** Review product quality, listing accuracy, packaging and seller fulfilment in these categories first.

---

# Part B — Marketing Analysis

## 6. Acquisition Channels

### Which channels generate the most qualified leads?

| Channel | Qualified leads |
|---|---:|
| Organic Search | **2,296** |
| Paid Search | 1,586 |
| Social | 1,350 |
| Unknown | 1,099 |
| Direct Traffic | 499 |
| Email | 493 |

Organic Search is the largest lead source, followed by Paid Search and Social.

**Business takeaway:** Organic Search is Olist's strongest channel by qualified-lead volume.

**Action:** Continue investing in organic visibility. Evaluate Paid Search and Social using won deals and conversion rate, not lead volume alone.

### Which channels generate the most won deals?

- **Organic Search:** 271 won deals — highest
- **Paid Search:** 195
- **Unknown:** 179
- **Social:** 75
- **Direct Traffic:** 56

Organic Search produces the highest number of successful deals.

**Action:** Protect Organic Search performance and investigate why Social's large lead volume produces fewer wins.

### Which channels convert leads most efficiently?

| Channel | MQLs | Won deals | Conversion |
|---|---:|---:|---:|
| Missing origin | 60 | 14 | **23.33%** |
| Unknown | 1,099 | 179 | 16.29% |
| Paid Search | 1,586 | 195 | **12.30%** |
| Organic Search | 2,296 | 271 | 11.80% |
| Direct Traffic | 499 | 56 | 11.22% |
| Referral | 284 | 24 | 8.45% |
| Social | 1,350 | 75 | 5.56% |
| Email | 493 | 15 | 3.04% |

Organic Search brings the most wins. Paid Search converts slightly better. Social and Email bring leads but convert less efficiently.

**Business takeaway:** The best channel depends on the metric: Organic Search leads in volume and wins; Paid Search leads among the major identified channels in conversion rate.

**Action:** Optimise Paid Search, investigate Social lead quality and review Email targeting and follow-up. Fix attribution before trusting the Unknown and Missing categories.

*Note: Missing origin has the highest reported rate, but only 60 MQLs. It is not enough evidence to call it the best channel.*

---

## 7. Landing-Page Performance

### Which landing pages perform best?

| Landing page ID (shortened) | MQLs | Won deals | Conversion |
|---|---:|---:|---:|
| `40dec9...fae47` | 330 | 67 | **20.30%** |
| `22c298...0604c` | 883 | **174** | 19.71% |
| `b76ef3...e5077` | **912** | 171 | 18.75% |
| `30077c...95b5f` | 48 | 10 | 20.83% |
| `e492ee...f9cd9b` | 291 | 10 | **3.44%** |
| `58326e...9fdc44` | 495 | 27 | 5.45% |

The page with 883 leads generates the most wins (174). Another page converts at 20.30%, while a page with 291 leads converts at only 3.44%.

**Business takeaway:** Landing-page performance varies significantly. More leads do not automatically mean more successful deals.

**Action:** Use high-converting pages as benchmarks. Review low-converting pages for weak messaging, audience mismatch and unnecessary form friction. Map IDs to actual page names before making design changes.

---

## 8. Lead & Deal Trends

### When did lead generation and deal wins peak?

- **Highest MQL month:** April 2018 — **1,352**
- **Highest won-deal month:** April 2018 — **207**
- Won deals fell to **122** in May 2018 and continued declining afterwards.

April 2018 was the strongest month for both qualified leads and won deals in the supplied monthly results.

**Business takeaway:** Performance peaked in April, followed by a decline in won deals.

**Action:** Investigate changes in campaign activity, lead quality and sales capacity around the April–May period.

*Data warning: MQLs are shown as zero from June 2018 onward, while won deals continue. This may be a data-coverage issue: leads and deals are also grouped by different dates. Do not interpret the zeroes as a confirmed collapse in lead generation.*

### How long does it take to convert a lead?

- **Successful deals:** 841
- **Average conversion time:** **48.50 days**

A successful lead takes about seven weeks to become a won deal.

**Business takeaway:** Seller acquisition requires consistent follow-up over time.

**Action:** Set follow-up milestones, flag stalled leads and track conversion time by channel, segment and sales representative.

---

## 9. Seller Segments & Lead Profiles

### Which business segments generate the most successful deals?

| Business segment | Won deals |
|---|---:|
| Home Decor | **105** |
| Health & Beauty | 93 |
| Car Accessories | 77 |
| Household Utilities | 71 |
| Construction Tools, House & Garden | 69 |
| Audio, Video & Electronics | 64 |

Home Decor leads successful seller acquisition, followed by Health & Beauty and Car Accessories.

**Action:** Build focused acquisition campaigns for these segments and compare conversion rates before shifting budget.

### Which lead types contribute most to won deals?

| Lead type | Won deals | Share of wins |
|---|---:|---:|
| Online Medium | **332** | **39.43%** |
| Online Big | 126 | 14.96% |
| Industry | 123 | 14.61% |
| Offline | 104 | 12.35% |
| Online Small | 77 | 9.14% |

Online Medium leads account for almost 40% of all successful deals.

**Business takeaway:** Online Medium is the largest contributor to successful acquisitions.

**Action:** Study what makes this lead profile successful and adapt the sales approach to other promising profiles.

*Note: These are shares of won deals, not lead-type conversion rates. Total MQL counts by lead type are needed to calculate conversion efficiency.*

### Resellers or manufacturers: who contributes more?

- **Resellers:** 587 wins — **69.71%**
- **Manufacturers:** 242 wins — 28.74%

Resellers account for about seven in ten successful deals.

**Action:** Give reseller acquisition strong attention while continuing to target manufacturers for supply and catalogue diversity.

---

## 10. Sales-Team Performance

### Who contributes the most won deals?

- **Top SDR:** 140 wins — **16.63%** of all successful deals
- **Top SR:** 133 wins — **15.80%**

The leading SDR and SR each contribute a notable share of successful deals.

**Business takeaway:** A portion of successful acquisitions is concentrated among a few sales-team members.

**Action:** Study their qualification, follow-up and deal-management practices, then share effective methods across the team.

*Measurement note: Won-deal counts alone do not prove productivity. Lead allocation, lead quality and workload are needed for a fair comparison.*

---

## 11. Business Profile & Data Completeness

### What do successful businesses look like?

- **Average catalogue size:** 233 products
- **Smallest catalogue:** 1 product
- **Largest catalogue:** 2,000 products

Successful businesses have a wide range of catalogue sizes.

**Action:** Use catalogue size as one onboarding indicator, not as a standalone predictor of success.

### Is stock information available?

Stock information is missing for **776 of the successful deals**. Only a small number of records contain usable stock categories.

**Business takeaway:** The current data is not complete enough to establish a reliable relationship between stock levels and successful conversion.

**Action:** Make stock information a more consistent part of lead qualification and seller onboarding.

### Is company-registration information available?

- **Missing:** 779 successful deals
- **Registered:** 58
- **Not registered:** 5

Most records have no registration information.

**Action:** Improve data collection before using registration status to compare seller quality or conversion.

---

# Part C — What Olist Should Prioritise

## 12. The Business Action Plan

| Priority | What the analysis tells us | What Olist should do |
|---|---|---|
| **1. Retention** | Only **3.12%** of customers repeat-purchase. | Build post-purchase journeys and second-purchase campaigns. |
| **2. High-value customers** | Top **20%** contribute **53.77%** of revenue. | Protect high-value customers and grow the middle segment. |
| **3. Marketing efficiency** | Organic Search generates **271 wins**; Paid Search converts at **12.30%**. | Protect strong channels and improve Social/Email lead quality. |
| **4. Landing pages** | Conversion ranges from **3.44% to 20.30%** among selected pages. | Benchmark strong pages and fix weak ones. |
| **5. Seller acquisition** | Resellers contribute **69.71%** of wins; Home Decor leads segments with **105**. | Focus campaigns on productive seller profiles and segments. |
| **6. Sales process** | Average lead conversion takes **48.50 days**. | Set follow-up milestones and monitor stalled leads. |
| **7. Logistics** | Average delivery is **12.50 days**; RR averages **29.34 days**. | Investigate slow routes and improve delivery planning. |
| **8. Customer experience** | Around **14%** of reviews are 1–2 stars. | Target low-rated, high-revenue categories and sellers. |

---

## 13. Executive Summary

The data points to one central opportunity: **Olist needs to improve the value of the customers, sellers and leads it already attracts.**

- **Customers:** São Paulo is the largest market, but only 3.12% of customers repeat-purchase.
- **Revenue:** The top 20% of customers generate 53.77% of revenue. Bed, Bath & Table is the leading category at 1.71 million.
- **Operations:** Average delivery takes 12.50 days, but some states take close to a month.
- **Customer experience:** Average reviews are around 4/5, yet approximately 14% are low ratings.
- **Marketing:** Organic Search generates the most wins (271); Paid Search has a 12.30% conversion rate.
- **Seller acquisition:** Resellers account for 69.71% of successful deals, and the average lead-to-deal cycle is 48.50 days.

**The direction is clear:** retain more customers, invest in channels that generate real wins, focus seller acquisition on productive segments, and fix delivery and service issues that weaken customer experience.

---

## 14. Data & Interpretation Notes

- **Revenue definitions:** Some queries calculate item revenue, while others sum payment values after joining order items. These measures are not interchangeable.
- **Repeat-purchase metric:** The answer document reports 1.03 average orders per customer, while a SQL comment says 1.3. Validate the final query output.
- **Marketing attribution:** Unknown and missing origins affect channel comparisons. Improve source tracking.
- **Monthly MQLs:** MQLs are zero from June 2018 onward, while won deals continue. Validate source coverage and date definitions.
- **Landing pages:** Results use IDs, not readable page names. Map IDs to actual URLs or campaign names.
- **Lead types:** Reported percentages are shares of wins, not conversion rates.
- **Sales-team comparisons:** Won-deal counts do not account for assigned lead volume or quality.
- **Delivery status:** The reported on-time share is 0%; validate the classification logic.
- **Business profiles:** Company-registration and stock fields are missing for most successful deals.
- **Customer spend:** The top-customer spending amounts were not available in the supplied answer output, so no individual spend values are reported.
- **Ratings and delivery:** The observed relationship between longer delivery and lower ratings is an association, not proof of causation.

---

## Conclusion

The SQL analysis turns Olist's raw marketplace and marketing data into a focused set of business priorities. The strongest opportunities are customer retention, efficient acquisition, targeted seller onboarding, reliable delivery and better customer experience.

**More leads and more orders are not enough. Olist needs more repeat customers, better-converting leads, reliable sellers and smoother fulfilment.**
