# Customer Retention & Risk Intelligence Dashboard

End-to-end BI analysis of 10,000+ commercial bank customers to identify churn risk and support a customer retention strategy. Built with MySQL (cleaning, transformation, risk scoring) and Power BI (live-connected dashboard).

## Overview

A commercial bank was losing customers across two core portfolios and needed a way to see *who* was at risk of leaving next, not just a count of who already had. This project builds a decision support system that:

- Cleans and profiles raw customer data in SQL
- Derives churn flags, age bands, utilisation categories, and a customer value class
- Builds a rule-based risk score to flag high-risk customers ahead of churn
- Visualises findings in a two-page Power BI dashboard connected live to the database
- Translates findings into evidence-based retention recommendations

## Dataset

[Credit Card Customers](https://www.kaggle.com/datasets/sakshigoyal7/credit-card-customers) (Goyal, 2020) — Kaggle, 10,127 customer records.

## Tools

- **MySQL Workbench** — data cleaning, profiling, and transformation
- **Power BI** — dashboard build, DAX measures, live MySQL connection

## Key findings

| Variable | Churned Customers | Existing Customers |
|---|---|---|
| Avg. transactions (12 mo) | 44.93 | 68.67 |
| Avg. balance carried | 672.82 | 1,256.60 |
| Avg. months inactive | 2.69 | 2.27 |
| Avg. contacts with bank | 2.97 | 2.46 |
| Avg. products held | 3.28 | 3.91 |
| Avg. credit utilisation | 16.25% | 29.64% |

Customers disengage gradually before churning — activity and product depth drop first, contact frequency rises before the account closes. Risk-banding on this basis showed 87% of high-risk customers churned, versus 5% of low-risk customers.

## Repo structure

```
sql/                  Data profiling, cleaning, derived fields, KPI & segment queries
power-query/          Power Query M code for sort-order columns
dax/                  DAX measures powering the dashboard KPI cards and matrix shading
screenshots/          Dashboard pages and SQL output (add your own images here)
```

## Dashboard

Two pages — Executive Overview and Customer Retention Analysis — with KPI cards, a comparative attrition breakdown, a risk/value segmentation matrix, and trend charts. See `screenshots/` for exported views (dashboard itself is hosted on an institutional Power BI account and isn't publicly linkable).

## Recommendations

1. **Run the risk band monthly** — escalate high-risk accounts to a retention specialist before churn.
2. **Target cross-sell at low product-depth customers** — bundle offers for customers holding fewer products.
3. **Treat rising contact frequency as a service recovery signal** — flag customers with 3+ contacts in 90 days.
4. **Re-evaluate the lowest value segment and platinum tier** — test pricing/fee adjustments for both.

## Limitations & governance

Findings are correlational, not causal — a properly trained model would be needed before any system-wide rollout. The risk score itself is a manually weighted heuristic, not a statistically validated model. Per the Nigeria Data Protection Act (2023), the dataset contains sensitive financial and demographic fields; any operational use needs bias checks (income/education can proxy protected characteristics) and strict access control on the flagged-customer output.

## References

- Goyal, S. (2020). *Credit card customers* [Data set]. Kaggle.
- Microsoft. (2024). *Power BI documentation*. Microsoft Learn.
- Oracle Corporation. (2024). *MySQL 8.0 reference manual*.
- *Nigeria Data Protection Act, 2023*. Federal Republic of Nigeria.
