# Sales Data Analysis - SQL, Excel, Python, Power BI, Tableau

End-to-end analysis of a US sales dataset (`Sales_Data_Tableau.csv`, 2,178 rows, 18 columns, Jan 2023 - Dec 2025), solved in five tools. Every answer produces the same numbers in every tool.
Full project report: [Sales Data Analysis Project Report](docs/Sales%20Data%20Analysis%20Project%20Report.pdf)

## Key Results

| KPI | Value |
|---|---|
| Total Sales | 3,286,700.16 |
| Total Profit | 375,618.66 |
| Profit Margin | 11.43% |
| Total Quantity | 9,820 |
| Orders / Customers | 2,178 / 150 |
| Loss-making orders | 958 (-111,851.93) |
| YoY Sales growth | 2024: +4.02%, 2025: +20.28% |

## Repository Structure

```
sales-data-analysis/
├── README.md
├── data/                 # place Sales_Data_Tableau.csv here
├── sql/sales_queries.sql
├── python/sales_analysis.py
├── excel/formulas.md
├── powerbi/measures.dax
├── tableau/calculated_fields.md
├── docs/Sales_Data_Project_QA_All_Tools.pdf   # full 62-question Q&A
└── .gitignore
```

## Data Dictionary

| Column | Meaning |
|---|---|
| Order ID | Unique order id |
| Order Date / Ship Date | Order placed / shipped date |
| Ship Mode | Same Day, First Class, Second Class, Standard Class |
| Customer ID / Name | 150 unique customers |
| Segment | Consumer, Corporate, Home Office |
| Country / Region / State / City | United States; Central, East, South, West; 8 states; 18 cities |
| Category / Sub-Category / Product Name | 3 categories, 9 sub-categories, 225 products |
| Sales, Quantity, Discount, Profit | Amount, units (1-8), 0-50%, profit (negative = loss) |

## Key Insights

- Sales grew from 998.6K (2023) to 1,038.7K (2024) to 1,249.4K (2025).
- Technology has the highest sales; Furniture has the best margin (16.67%); Office Supplies is slightly loss-making overall.
- Copiers give the most profit (182.5K). Accessories, Paper and Binders lose money.
- Discounts above 20% push orders into loss; no-discount orders earn 394.8K profit.
- 44% of orders (958) are loss-making.
- South has the highest sales, West the best margin (13.97%), Central the lowest (9.50%).

## Recommendations

1. Cap or require approval for discounts above 20%.
2. Review pricing/discounts for Accessories, Paper and Binders.
3. Focus on Copiers and Tables.
4. Investigate costs and discounts in Central region and Texas.

## How to Run

```bash
pip install pandas matplotlib
# put Sales_Data_Tableau.csv inside data/
python python/sales_analysis.py
```

SQL was verified on DuckDB (PostgreSQL-style). For MySQL / SQL Server, adjust date functions (`EXTRACT`, `DATE_TRUNC`, `DATEDIFF`) and `LIMIT`/`TOP`.
