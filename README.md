# Zomato Restaurant Data Analysis & Power BI Dashboard

An end-to-end analysis of a 148-listing Zomato restaurant dataset using **MySQL, Python, Excel and Power BI**: cleaning the raw data, answering 9 business questions, and presenting the results in an interactive dashboard.

## Objective

To understand restaurant trends on Zomato: which restaurant types dominate, how customers engage (votes and ratings), how pricing is distributed, and whether offering online ordering is linked to better ratings.

## Dataset

**Source file:** `Zomato-data.csv` (148 listings covering 145 unique restaurants; 3 restaurants appear under two categories)

| Column | Description |
|---|---|
| name | Restaurant name |
| online_order | Whether online ordering is offered (Yes/No) |
| book_table | Whether table booking is offered (Yes/No) |
| rate | Customer rating (stored as text like "4.1/5" in the raw data) |
| votes | Number of customer votes |
| approx_cost(for two people) | Approximate cost for two |
| listed_in(type) | Restaurant type (Dining, Cafes, Buffet, other) |

## Business Questions Answered

1. What are the most common restaurant types?
2. Which restaurant type received the most votes?
3. How many restaurants offer online ordering?
4. What is the distribution of ratings?
5. What is the most common price range for two people?
6. Do restaurants with online ordering have better ratings?
7. Which restaurant type has the most online-order restaurants?
8. Which restaurants have the highest votes?
9. Which restaurant types are most popular by customer engagement?

## Key Findings

- Restaurants that accept online orders had about **11% higher** average ratings (**3.86 vs. 3.49**) than those without. This is an association in a small dataset, not proof that online ordering raises ratings.
- **Dining** made up **74%** of listings (110 of 148) and had the most online-order restaurants (**33 of 58**), but its online-order rate (about 30%) is lower than that of Cafes (about 65%).
- Only **58 of 148** listings (39%) offer online ordering.
- The average rating is about **3.63 / 5**, with most ratings between 3.5 and 4.2.
- The most common price for two is **₹300** (23 listings).
- **Dining** draws the most customer engagement, with **20,363 total votes**, followed by other types (9,367), Cafes (6,434) and Buffet (3,028).
- **Empire Restaurant** has the most votes (**4,884**), followed by Meghana Foods (4,401) and Onesta (2,556).

## Approach

1. **SQL (MySQL):** checked for nulls and duplicates, converted ratings stored as text (like "4.1/5") into numbers, and confirmed the Yes/No and type columns were consistent.
2. **SQL:** answered the 9 business questions using grouping and aggregations (`GROUP BY`, `COUNT`, `SUM`, `AVG`, `MAX`).
3. **Python (Pandas, Matplotlib, Seaborn):** explored the data, answered the same questions and built 9 charts.
4. **Excel:** built summary tables and checked results.
5. **Power BI:** built an interactive dashboard to present the findings.

## Dashboard

The Power BI dashboard includes:

- **KPI cards:** Restaurant count, Total Votes, Average Rating, Most Common Price
- **Slicer:** filter by Restaurant Type
- **Visuals:**
  - Restaurant types
  - Votes by restaurant type
  - Online vs. offline restaurants
  - Rating distribution
  - Price range for two
  - Average rating: online vs. offline
  - Online orders by restaurant type
  - Top restaurants by votes
  - Customer engagement by restaurant type

## Repository Structure

```
Zomato_Data_Analysis/
├── data/
│   ├── raw/Zomato-data.csv
│   └── cleaned/cleaned_zomato.csv
├── sql/
│   ├── raw_dataset/Zomato-raw-data.csv
│   └── cleaned_dataset/
│       ├── Zomato_cleaned_SQL.csv
│       ├── zomato_analysis_queries.sql
│       └── Data_Cleaning_Using_SQL.pdf
├── python/
│   └── zomato_analysis.ipynb
├── excel/
│   ├── raw_dataset/Zomato_raw_excel.csv
│   └── cleaned_dataset/Zomato_cleaned_excel.xlsx
├── power bi/
│   ├── Cleaned_data/Zomato_Clean_Power.xlsx
│   └── Power BI Dashboard/Zomato_Analysis_Dashboard.pbix
├── images/
└── README.md
```

## Tools Used

- **MySQL** for data cleaning and answering the business questions
- **Python** (Pandas, Matplotlib, Seaborn) for analysis and charts
- **Excel** for summary tables
- **Power BI** for the interactive dashboard

## How to View

1. Clone or download this repository.
2. Run `sql/cleaned_dataset/zomato_analysis_queries.sql` in MySQL (import `Zomato_cleaned_SQL.csv` into the table first).
3. Open `python/zomato_analysis.ipynb` in Jupyter.
4. Open `power bi/Power BI Dashboard/Zomato_Analysis_Dashboard.pbix` in Power BI Desktop.

## Author

**Sai Kumar Mamidi**
