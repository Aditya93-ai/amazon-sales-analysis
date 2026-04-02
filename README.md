# Amazon Sales Analysis

An end-to-end data analytics project analyzing Amazon.in product data using Python, SQL, and Power BI.

---

## Objective

To analyze Amazon product listings and uncover insights around pricing, discounts, customer ratings, and category performance — simulating a real-world e-commerce analytics workflow.

---

## Tools Used

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy, Matplotlib, Seaborn) | Data cleaning and exploratory data analysis |
| SQL (MySQL) | Data querying and business insight extraction |
| Power BI | Interactive dashboard and data visualization |

---

## Dataset

- **Source:** Kaggle — Amazon Product Ratings and Reviews Dataset
- **Size:** 1,465 rows, 16 columns (8 columns used for analysis)
- **Description:** This dataset contains data of 1000+ Amazon products' ratings and reviews as per their details listed on the official Amazon website.

### Features
| Column | Description |
|---|---|
| product_id | Product ID |
| product_name | Name of the product |
| category | Category of the product |
| discounted_price | Discounted price of the product |
| actual_price | Actual price of the product |
| discount_percentage | Percentage of discount for the product |
| rating | Rating of the product |
| rating_count | Number of people who voted for the Amazon rating |
| about_product | Description about the product |
| user_id | ID of the user who wrote the review |
| user_name | Name of the user who wrote the review |
| review_id | ID of the user review |
| review_title | Short review |
| review_content | Long review |
| img_link | Image link of the product |
| product_link | Official website link of the product |

---

## Project Workflow

```
Raw CSV Data
     ↓
Python EDA (Cleaning, Analysis, Visualization)
     ↓
SQL Analysis (Aggregations, Filtering, Window Functions)
     ↓
Power BI Dashboard (Interactive Visuals, Slicer)
```

---

## Steps

### 1. Exploratory Data Analysis (Python)
- Loaded and cleaned the dataset using Pandas and NumPy
- Handled missing values and corrected data types
- Analyzed distributions of price, discount, and ratings
- Visualized category-wise trends using Matplotlib and Seaborn

### 2. SQL Analysis (MySQL)
- Imported cleaned data into MySQL using SQLAlchemy
- Wrote queries covering aggregations, GROUP BY, HAVING, subqueries and window functions
- Extracted business insights around pricing, discounts and ratings per category

### 3. Power BI Dashboard
- Connected CSV to Power BI Desktop
- Created a calculated column for price range buckets using DAX
- Built 6 interactive visuals with a category slicer

---

## Key Insights

1. **Discount does not drive ratings** — Discount percentage has a negligible correlation (-0.15) with customer ratings, confirming that higher discounts do not improve customer satisfaction on Amazon.in.

2. **Electronics dominates the platform** — Electronics has the highest product count (526) and all top 10 most reviewed products fall under this category. The AmazonBasics HDMI Cable leads with 426,973 reviews.

3. **Indian brands are top performers** — boAt and Redmi feature prominently in the top reviewed products, suggesting strong consumer preference for affordable Indian electronics brands on Amazon.in.

4. **HomeImprovement uses aggressive discounting** — HomeImprovement products have the highest average discount at ~57%, while Toys&Games has the lowest at ~13%, suggesting very different pricing strategies across categories.

5. **OfficeProducts and Toys&Games have the happiest customers** — Both categories have the highest average ratings (4.3), while Car&Motorbike has the lowest (3.8), suggesting possible quality or expectation mismatch in automotive accessories.

6. **Electronics offers the biggest savings** — Electronics has the highest average actual price (₹10,000) dropping to ₹6,000 after discount — an average saving of ₹4,000 per product, making it the most financially rewarding category for discount-seeking customers.

---

## Dashboard Preview

![Amazon_Sales_Visualization.pbix](dashboard_screenshot.png)

> *Built using Power BI Desktop. Features 6 visuals and an interactive category slicer.*

---

## How to Run

1. Clone this repository
2. Open the Jupyter notebook for Python EDA
3. Run SQL queries in MySQL Workbench using the provided CSV
4. Open the `.pbix` file in Power BI Desktop

---

## Project Structure

```
amazon-sales-analysis/
│
├── amazon_sql.csv               # Dataset
├── amazon_analysis.ipynb        # Python EDA notebook
├── amazon_queries.sql           # SQL analysis queries
├── Amazon_Sales_Analysis.pbix   # Power BI dashboard
└── README.md                    # Project documentation
```
