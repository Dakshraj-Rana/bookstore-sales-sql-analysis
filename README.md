Markdown
# 📚 Bookstore Sales and Ratings Analysis

[![SQL](https://img.shields.io/badge/MySQL-005C84?style=for-the-badge&logo=mysql&logoColor=white)](#)
[![Data Analysis](https://img.shields.io/badge/Data_Analysis-Business_Insights-blue?style=for-the-badge)](#)

## 📌 Executive Summary
This project analyzes the commercial performance and reader reception of a commercial book catalog. By designing a normalized relational database and utilizing advanced SQL techniques, this analysis extracts actionable business insights regarding publisher revenue, author performance, and historical sales trends. 

**Read the full project report here:** [Link to your 4529682-Project_3_SQL.pdf]

---

## 🎯 Business Objective
Understanding trends in the publishing industry helps businesses make data-driven decisions. The primary objectives of this case study are to:
1. Identify the most profitable titles and calculate profit margins.
2. Segment authors and publishers by commercial success and reader satisfaction.
3. Uncover "Hidden Gems" (highly-rated but under-marketed books) for targeted promotional campaigns.

---

## 🛠️ Technical Skills Demonstrated
* **Database Design:** Creating and populating normalized schemas from raw CSV data.
* **Advanced Querying:** `CTEs and Window Functions (`RANK()`).
* **Aggregation & Grouping:** Calculating averages, sums, and counts to evaluate categorical performance.
* **Data Filtering:** Utilizing conditional logic to isolate specific market segments.

---

## 📊 The Data Structure
The analysis relies on two normalized tables connected via `book_id`:

* **`books` Table:** Contains categorical metadata including `book_name`, `author`, `publisher`, `genre`, `publishing_year`, and `language_code`.
* **`ratings` Table:** Contains quantitative performance metrics including `author_rating`, `book_average_rating`, `gross_sales`, `publisher_revenue`, `sale_price`, and `units_sold`.

---

## 💡 Key Business Insights

### 1. Revenue & Profitability Leaders
Using window functions to rank publishers by total revenue, **Penguin Group** emerged as the market leader with over $3.02M in earnings, followed by **Harper Publishing** ($2.75M). Furthermore, individual titles like *Secret Time World* generated over $300,000 in pure profit margin, highlighting the outsized impact of blockbuster titles.

### 2. The Genre Paradox (Commercial vs. Critical Success)
While certain categories drive massive volume, **Fantasy** leads in absolute reader satisfaction with an average rating of 3.65, followed by **Science Fiction** (3.35). 

### 3. Identifying "Hidden Gems" for Marketing
By filtering for books with exceptional reader scores (4.5+) but low commercial penetration (< 1,000 units sold), several titles were identified for potential marketing intervention. For example, *Bright Shadow Heart* boasts a 4.8 rating but has only sold 388 units, representing a strong opportunity for a targeted sales push.

### 4. Author Hype vs. Book Reality
Using comparative logic, the dataset revealed specific instances where an author's historical reputation outpaced the actual reception of a new release. For instance, author Emma Davis maintains a 3.6 rating, while her specific release *Lost Time of Future* only achieved a 1.1, indicating potential brand fatigue or a mismatched genre pivot.

---

## 🚀 How to Run the Queries
1. Clone this repository to your local machine.
2. Import `books.csv` and `ratings.csv` into your preferred SQL environment (MySQL Workbench recommended).
3. Execute the queries found in `queries.sql` to replicate the analysis.

---
*Created by Dakshraj Rana
