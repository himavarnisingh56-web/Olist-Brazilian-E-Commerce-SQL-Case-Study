# Olist E-Commerce: Business Insights

This document summarizes the business interpretation of the Olist SQL case study. Numerical findings are included where the executed result was captured and validated. For analyses where the final result values have not yet been recorded in this document, the section explains what the query measures without inventing rankings or figures.

## Executive Summary

The customer analyses show a clear retention opportunity: only **3.00%** of the 93,358 unique customers in the delivered-order analysis made more than one delivered purchase. The Month 1 cohort results also show low repeat activity in the larger cohorts displayed. Revenue trends contain some unusually large month-over-month percentages because certain early months have very small revenue bases; those percentages should be interpreted alongside the underlying revenue values.

## Findings from the Analyses

### BQ1: Monthly Revenue

The monthly revenue query calculates product revenue from delivered orders using `SUM(order_items.price)`, along with distinct order counts and average order value.

**Business use:** Monthly revenue and average order value help monitor sales performance over time. Interpret the sparse early and late periods in the dataset carefully; the data exploration notes identify incomplete or unusually low-volume periods.

**Metric definition:** Product revenue is item price, not payment value or freight-inclusive order payment.

### BQ1: Monthly Revenue Analysis

The monthly revenue query calculates product revenue from delivered orders, the number of distinct orders, and average order value (AOV).

**Observed results from the Databricks output:**

| Month | Revenue (BRL) | Orders | Average order value (BRL) |
|---|---:|---:|---:|
| September 2016 | 134.97 | 1 | 134.97 |
| October 2016 | 40,325.11 | 265 | 152.17 |
| January 2017 | 111,798.36 | 750 | 149.06 |
| March 2017 | 359,198.85 | 2,546 | 141.08 |
| June 2017 | 421,923.37 | 3,135 | 134.58 |
| September 2017 | 607,399.67 | 4,150 | 146.36 |
| October 2017 | 648,247.65 | 4,478 | 144.76 |
| November 2017 | 987,765.37 | 7,289 | 135.51 |
| December 2017 | 726,033.19 | 5,513 | 131.69 |

**Business insights:**
- Revenue and order volume increased substantially through 2017 in the months shown.
- November 2017 had the highest revenue among the rows visible in the supplied output: BRL 987,765.37 from 7,289 delivered orders.
- Revenue declined in December 2017 compared with November 2017 in the displayed results.
- Average order value varied across the displayed months; higher total revenue was accompanied by increased order volume, not necessarily a higher AOV.

**Interpretation note:** The screenshot shows only part of the query output, so November 2017 is described as the highest month among the visible rows, not necessarily the entire dataset. The query returns months with delivered orders; months with no delivered orders do not appear in this BQ1 result.

### BQ2: Top 10 Product Categories

The category analysis ranks product categories by revenue and also reports distinct orders and items sold.

**Business use:** Comparing revenue, order count, and item volume helps distinguish categories that generate high sales value from categories that sell a larger number of items. The query uses a LEFT JOIN to the category translation table and fallback labels for untranslated or missing category names, preventing those products from being dropped solely because a translation is unavailable.

### BQ2: Top 10 Product Categories by Revenue

**Validated top 10 results (BRL):**

| Rank | Product category | Revenue | Orders | Items sold |
|---:|---|---:|---:|---:|
| 1 | Health & Beauty | 1,233,131.72 | 8,647 | 9,465 |
| 2 | Watches & Gifts | 1,166,176.98 | 5,495 | 5,859 |
| 3 | Bed, Bath & Table | 1,023,434.76 | 9,272 | 10,953 |
| 4 | Sports & Leisure | 954,852.55 | 7,530 | 8,431 |
| 5 | Computers & Accessories | 888,724.61 | 6,530 | 7,644 |
| 6 | Furniture & Decor | 711,927.69 | 6,307 | 8,160 |
| 7 | Housewares | 615,628.69 | 5,743 | 6,795 |
| 8 | Cool Stuff | 610,204.10 | 3,559 | 3,718 |
| 9 | Auto | 578,966.65 | 3,810 | 4,140 |
| 10 | Toys | 471,286.48 | 3,804 | 4,030 |

**Business insights:**
- Health & Beauty generated the highest revenue among the categories returned.
- Watches & Gifts ranked second, with revenue above BRL 1.16 million.
- Bed, Bath & Table had the highest order count and item volume among the displayed top 10 categories.
- The category with the highest revenue is not necessarily the category with the highest order count or number of items sold.

### BQ3: Revenue and Order Share by State

The state analysis calculates delivered-order revenue and order count by customer state, then calculates each state's percentage share of overall revenue and orders.

**Business use:** Comparing revenue share with order share helps identify states whose contribution to revenue is proportionally higher or lower than their contribution to order volume. The result can guide regional market analysis.

### BQ3: Revenue and Order Share by State

The state-level analysis calculates delivered-order product revenue, distinct order counts, and each state's percentage contribution to total revenue and orders.

**Observed results from the visible Databricks output:**

| State | Revenue (BRL) | Orders | Revenue share | Order share |
|---|---:|---:|---:|---:|
| SP | 5,067,633.16 | 40,501 | 38.33% | 41.98% |
| RJ | 1,759,651.13 | 12,350 | 13.31% | 12.80% |
| MG | 1,552,481.83 | 11,354 | 11.74% | 11.77% |
| RS | 728,897.47 | 5,345 | 5.51% | 5.54% |
| PR | 666,063.51 | 4,923 | 5.04% | 5.10% |
| SC | 507,012.13 | 3,546 | 3.83% | 3.68% |
| BA | 493,584.14 | 3,256 | 3.73% | 3.37% |
| DF | 296,498.41 | 2,080 | 2.24% | 2.16% |
| GO | 282,836.70 | 1,957 | 2.14% | 2.03% |
| ES | 268,643.45 | 1,995 | 2.03% | 2.07% |

**Business insights:**
- São Paulo (SP) dominates the displayed state-level results, contributing 38.33% of revenue and 41.98% of delivered orders.
- Rio de Janeiro (RJ) and Minas Gerais (MG) are the next largest contributors by revenue.
- SP's order share is higher than its revenue share, indicating its average revenue per order is lower than the overall mix implied by these shares.
- For most of the other displayed states, revenue share and order share are relatively close, suggesting broadly similar contributions to sales value and order volume.

**Scope note:** The screenshot shows the first 15 rows of the result, not the full state list. The table above records the first 10 visible states only.

### BQ4: Late Delivery Analysis

The delivery analysis compares actual customer delivery dates with estimated delivery dates and calculates late-delivery percentages by customer state, as well as an overall late-delivery percentage.

**Business use:** State-level late-delivery rates can help identify regions where logistics performance may need investigation. The analysis excludes delivered orders with missing actual or estimated delivery dates, as documented in the data exploration notes.

### BQ4: Late Delivery Analysis

The delivery analysis measures delivered orders that arrived after the estimated delivery date and calculates the late-delivery percentage by customer state.

**Highest late-delivery percentages visible in the supplied output:**

| State | Delivered orders | Late orders | Late-delivery rate |
|---|---:|---:|---:|
| AL | 397 | 95 | 23.93% |
| MA | 717 | 141 | 19.67% |
| PI | 476 | 76 | 15.97% |
| CE | 1,279 | 196 | 15.32% |
| SE | 335 | 51 | 15.22% |
| BA | 3,256 | 457 | 14.04% |
| RJ | 12,350 | 1,664 | 13.47% |
| TO | 274 | 35 | 12.77% |
| PA | 946 | 117 | 12.37% |
| ES | 1,995 | 244 | 12.23% |

**Business insights:**
- Alagoas (AL) has the highest late-delivery percentage among the states shown, at 23.93%.
- Maranhão (MA) is next at 19.67%.
- These rates identify states where delivery performance may deserve closer investigation.
- State comparisons should consider the number of delivered orders as well as the percentage; smaller states have fewer observations.

**Scope note:** The screenshot shows the first 15 rows sorted by late-delivery percentage. The table above records the first 10 visible rows only.

### BQ5: Delivery Delay Versus Review Scores

The query groups delivered orders into three delivery categories: On Time, 1–7 Days Late, and More Than 7 Days Late. It compares the number of orders and average review score for each category.

**Business use:** Comparing review scores across delivery categories helps assess whether delivery delays are associated with differences in customer satisfaction. This is an association analysis and does not, by itself, prove that delivery delay caused a particular review score.

### BQ5: Delivery Delay Versus Customer Review Scores

The analysis groups delivered orders into delivery-timing categories and compares the number of orders, average review score, and average delivery delay.

**Validated results from the Databricks output:**

| Delivery category | Orders | Average review score | Average delay (days) |
|---|---:|---:|---:|
| On Time | 89,443 | 4.29 | -13.51 |
| 1–7 Days Late | 3,600 | 2.72 | 3.62 |
| More Than 7 Days Late | 2,781 | 1.70 | 19.45 |

**Business insights:**
- On-time deliveries have the highest average review score at 4.29.
- Orders delivered 1–7 days late have a lower average score of 2.72.
- Orders delivered more than 7 days late have the lowest average score at 1.70.
- The results show a clear association between longer delivery delays and lower average customer review scores.
- The on-time category's average delay is -13.51 days, meaning orders in this group were delivered, on average, before the estimated delivery date.

**Interpretation note:** This is an observational comparison. It shows an association between delivery timing and review scores, but does not establish that delivery delay alone caused the lower scores.

### BQ6: Payment Methods and Installments

The payment analysis summarizes delivered orders by payment type and examines payment installments, total payment value, and average payment value.

**Business use:** These results help describe customer payment preferences and installment behavior. Payment value is a different measure from product revenue because it can include freight and other order-level payment components. Payment records are aggregated before joining to orders to avoid join duplication.

### BQ6: Payment Methods and Installment Analysis

The first query summarizes delivered orders by payment type. The second query breaks payment activity down by payment type and installment count.

**Payment type summary (from the Databricks output):**

| Payment type | Orders | Total payment value (BRL) | Average order value (BRL) |
|---|---:|---:|---:|
| Credit card | 74,304 | 12,101,094.88 | 162.86 |
| Boleto | 19,191 | 2,769,932.58 | 144.33 |
| Voucher | 3,679 | 343,013.19 | 93.24 |
| Debit card | 1,485 | 208,421.12 | 140.35 |

**Installment examples visible in the second query output:**

| Payment type | Installments | Orders | Total payment value (BRL) | Average order value (BRL) |
|---|---:|---:|---:|---:|
| Boleto | 1 | 19,191 | 2,769,932.58 | 144.33 |
| Credit card | 0 | 2 | 188.63 | 94.32 |
| Credit card | 1 | 24,711 | 2,366,960.73 | 95.79 |
| Credit card | 2 | 12,052 | 1,528,581.69 | 126.83 |
| Credit card | 3 | 10,147 | 1,443,288.05 | 142.24 |
| Credit card | 4 | 6,882 | 1,127,647.37 | 163.85 |
| Credit card | 5 | 5,090 | 928,837.73 | 182.48 |
| Credit card | 6 | 3,800 | 793,288.80 | 208.76 |
| Credit card | 8 | 4,122 | 1,266,801.58 | 307.33 |
| Credit card | 10 | 5,137 | 2,114,267.90 | 411.58 |

**Business insights:**
- Credit cards dominate the payment mix, with 74,304 orders and BRL 12.10 million in total payment value in the displayed summary.
- Boleto is the second most frequently used payment type, with 19,191 orders.
- Voucher has the lowest average order value among the four payment types shown, at BRL 93.24.
- In the installment breakdown shown, credit-card order value and average order value vary across installment counts. For example, the displayed 10-installment group has an average order value of BRL 411.58.
- Installment patterns can help describe how customers finance purchases, but these descriptive results do not establish why a customer selected a particular payment option.

**Scope note:** The first screenshot shows all four payment types. The second screenshot is a partial view of the installment breakdown (rows 1–15), so the examples above are not an exhaustive installment summary.

**Metric note:** Payment value is not interchangeable with product revenue calculated from `order_items.price`; payment value can include freight and other payment components.

### BQ7: Month-over-Month Revenue Growth

The validated query generates a continuous monthly calendar, includes months with zero delivered orders, and calculates previous-month revenue, revenue difference, and month-over-month growth.

**Observed examples from the executed output:**
- October 2016 revenue was 40,325.11, compared with 134.97 in September 2016.
- November 2016 had zero delivered orders and zero revenue, resulting in a -100% change from October.
- December 2016 revenue was 10.90. Since November's revenue was zero, the December growth percentage is undefined and is returned as `NULL`.
- April 2017 revenue declined by 18,529.17 compared with March 2017, a month-over-month change of -5.16%.

**Interpretation:** Very large percentage increases in early months are mathematically correct but are driven by very small prior-month revenue bases. Always read the percentage together with current and previous revenue.

### BQ8: Repeat Purchase Rate

**Validated results:**

| Metric | Result |
|---|---:|
| Total unique customers | 93,358 |
| One-time customers | 90,557 |
| Repeat customers | 2,801 |
| Repeat purchase rate | 3.00% |

The repeat purchase rate is calculated as repeat customers divided by all unique customers in the delivered-order population.

**Business insight:** Approximately 97% of customers in this analysis made only one delivered purchase. This points to an opportunity to investigate customer retention through post-purchase communication, relevant recommendations, and loyalty initiatives. These are potential strategies, not interventions tested by this SQL analysis.

### BQ9: Top 3 Sellers by State

The query ranks sellers within each seller state by revenue from delivered order items. The ranking uses `RANK()`, so tied sellers can share a rank and a state can return more than three rows.

**Examples visible in the validated output:**

| State | Seller rank | Delivered orders | Revenue |
|---|---:|---:|---:|
| BA | 1 | 348 | 217,940.44 |
| BA | 2 | 21 | 17,522.00 |
| BA | 3 | 57 | 12,656.33 |
| CE | 1 | 14 | 7,846.00 |
| DF | 1 | 142 | 18,380.64 |
| ES | 1 | 195 | 24,487.03 |

**Business insight:** Seller rankings make it possible to compare high-performing sellers within each state and identify regional leaders. The examples above are selected rows from the output, not a complete national ranking.

### BQ10: Customer Cohort Retention

Customers are grouped by the month of their first delivered purchase. Retention is measured by counting customers active in each later calendar month and dividing by the original cohort size. Month 0 represents the original cohort and therefore has a 100% baseline for customers included in that cohort.

**Validated Month 1 results:**

| Cohort month | Cohort size | Returning in Month 1 | Month 1 retention |
|---|---:|---:|---:|
| January 2017 | 717 | 2 | 0.28% |
| February 2017 | 1,628 | 3 | 0.18% |
| March 2017 | 2,503 | 11 | 0.44% |
| April 2017 | 2,256 | 14 | 0.62% |
| August 2017 | 4,057 | 28 | 0.69% |
| September 2017 | 4,004 | 28 | 0.70% |
| October 2017 | 4,328 | 31 | 0.72% |
| November 2017 | 7,060 | 40 | 0.57% |

**Business insight:** Month 1 retention is below 1% for the larger cohorts shown. October 2017 has the highest Month 1 retention among the displayed cohorts at 0.72%. November 2017 is the largest displayed cohort, with 7,060 customers and 0.57% Month 1 retention. These results suggest an opportunity to investigate why customers do not make another delivered purchase in the following month.

The separate Month 1 validation query independently counts customers whose next delivered purchase occurs in the immediately following calendar month. Its results agree with the corresponding Month 1 values in the main cohort analysis for the displayed cohorts.

## Overall Business Takeaways

1. **Customer retention deserves attention.** The repeat purchase rate is 3.00%, and Month 1 retention is below 1% for the larger cohorts displayed.
2. **Revenue growth needs context.** Early months with very low revenue can produce unusually large growth percentages. Check the absolute revenue values and data coverage before drawing conclusions.
3. **Regional and seller analysis can guide follow-up.** State-level revenue shares, delivery performance, and seller rankings provide a basis for investigating geographic differences.
4. **Delivery and customer experience should be examined together.** The delivery-delay versus review-score analysis provides a way to check whether late deliveries coincide with lower review scores.
5. **Keep revenue and payment value definitions separate.** Product revenue uses item prices; payment value can include freight and other payment components.

## Scope and Limitations

- Most revenue and operational analyses use delivered orders, as specified in the SQL queries.
- Product revenue is based on `order_items.price`; it should not be described as total customer payment.
- The dataset has sparse early and late periods. Monthly comparisons should account for the date coverage and incomplete periods described in [data_exploration.md](data_exploration.md).
- The cohort analysis measures repeat delivered activity by calendar month. It does not measure every possible definition of customer lifetime value or long-term loyalty.
- The SQL analysis identifies patterns and associations. It does not establish the cause of customer behavior, delivery outcomes, or review scores.
