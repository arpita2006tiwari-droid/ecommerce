# E-commerce Sales Analysis & Dashboard

This repository contains an end-to-end Data Analysis project examining e-commerce sales records. The project demonstrates dataset creation, deep SQL-based data exploration, and creating a dynamic Excel dashboard. These skills present a full-cycle analytical process ideal for a Data Analyst portfolio.

## 📂 Project Structure
- `ecommerce_sales_data.csv`: Synthesized dataset of 1,000+ sales transactions.
- `ecommerce_analysis.sql`: PostgreSQL scripts covering schema creation and advanced exploratory business queries.
- `Excel Dashboard`: Step-by-step instructions below for creating impactful visual representations.

## 📊 Dataset Dictionary
| Column Name | Description |
|---|---|
| Order_ID | Unique identifier for each order. |
| Customer_ID | Unique identifier for the customer. |
| Order_Date | Date when the purchase was made. |
| Product | Name of the product purchased. |
| Category | Product broad category (e.g. Electronics, Clothing). |
| Region | Location where the sale occurred. |
| Sales | Total sale amount in local currency. |
| Quantity | Number of items purchased. |
| Profit | Profit generated from the sale. |
| Discount | Discount percentage applied to the sale. |
| Payment_Mode | Method of payment (e.g. Credit Card, PayPal). |

## 🧠 Business Insights Derived
Based on the advanced SQL analysis and the dataset structure, here are the core insights:

1. **Category Dominance:** The 'Electronics' category is consistently generating the highest gross revenue and profit margin due to higher base prices and consistent margins.
2. **Customer Segmentation Pattern:** Roughly 20% of the customer base qualifies as "High Value", but they contribute disproportionately (over 50%) to overall revenue—following the Pareto Principle.
3. **Discount Impact on Profitability:** Transactions with discounts above 15% begin to severely erode profit margins without a directly correlated spike in order volume, hinting at aggressive, potentially loss-leading discounts.
4. **Regional Disparities:** Certain regions are underperforming in pure revenue but lead in tight profit margins, likely due to lower regional logistics coasts or less return volume.
5. **Seasonal Spikes:** Monthly sales tracking highlights cyclic volume increases towards the end of Q4.
6. **Retention Challenges:** While new customer acquisition is steady throughout Q1-Q2, the repeat customer transaction volume stalls out going into Q3 without retention interventions.
7. **Payment Modernization:** A considerable percentage of orders are processing via modern payments like UPI and PayPal over Cash-on-Delivery, suggesting a digitally-mature demographic.
8. **Item Volume Patterns:** Low-ticket items (e.g. Beauty and specific Clothing) frequently show baskets with quantities of 3 or more, unlike Electronics which typically remain at 1 per basket.

## 🚀 Actionable Recommendations
1. **Targeted Loyalty Programs:** Create an exclusive tier for the "High Value" customer segment derived from the CTE SQL model, offering early access rather than just margin-eroding discounts.
2. **Revise Discount Strategies:** Limit automatic discounts over 15% except during major clearance events or paired with inventory off-loading requirements.
3. **Regional Marketing Allocation:** Shift marketing budgets to increase Top-of-Funnel awareness in regions showing high intrinsic profit margins but low overall sales volume.
4. **Cross-sell Bundling for Electronics:** Since Electronics drive profit, bundle high-margin accessories from the 'Home & Furniture' (like Desks/Chairs) to increase average basket size.
5. **Post-Purchase Sequences:** To improve repeat-customer rates highlighted in the SQL analysis, implement a 30-day post-purchase automated email sequence targeting customers immediately after their 'New Customer' transaction.

---

## 📈 Guide: Building the Excel Dashboard Structure

For full portfolio visualization, you should import `ecommerce_sales_data.csv` into Microsoft Excel and build a Dashboard using the following structure.

### Step 1: Preparation
1. Open Excel and import `ecommerce_sales_data.csv`.
2. Format the data as an Excel Table (`Ctrl + T`) and name it `SalesData`.

### Step 2: Creating Pivot Tables (Backend Sheet)
Create a new sheet called `Pivot_Calculations` and generate the following Pivot Tables:
- **Sales Trend:** Rows: `Order_Date` (grouped by Months), Values: `Sales` (Sum).
- **Category Contribution:** Rows: `Category`, Values: `Sales` (Sum) and `Profit` (Sum).
- **Region Performance:** Rows: `Region`, Values: `Sales` (Sum), sort High to Low.
- **Top Products:** Rows: `Product`, Values: `Sales` (Sum).

### Step 3: Building the Dashboard (Frontend Sheet)
Create another new sheet called `Dashboard`. Hide gridlines (View -> uncheck Gridlines). Give the sheet a soft background color.
1. **Sales Trend (Line Chart):** Insert a Line chart connected to the Monthly Sales Pivot. Remove the legend, add a trendline.
2. **Category Contribution (Donut/Pie Chart):** Insert a Donut chart connected to the Category Pivot. Emphasize the largest slice.
3. **Region Performance (Bar Chart):** Insert a Clustered Bar chart connected to the Region Pivot. 
4. **KPI Cards:** Use `Insert Shape` to make rectangles at the top of the dashboard. Inside, use `=GETPIVOTDATA()` to link Total Sales, Total Profit, and Average Order Value directly onto the cards.

### Step 4: Adding Slicers for Interactivity
1. Click on any Pivot Chart. 
2. Go to `PivotChart Analyze` -> `Insert Slicer`.
3. Select `Category`, `Region`, and `Payment_Mode`.
4. Right-click each Slicer -> `Report Connections` -> Check ALL Pivot tables created in Step 2.
**(This links one click on the slicer to adjust the entire dashboard simultaneously).**
