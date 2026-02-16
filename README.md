# 🌍 World Layoffs SQL Project

## 📌 Project Overview

This project demonstrates a complete **end-to-end Data Analyst workflow** using SQL — from raw data cleaning to exploratory data analysis.

Real-world datasets are messy. They contain:

* duplicate records
* inconsistent text values
* incorrect data types
* missing values
* irrelevant rows

The objective of this project is to convert raw layoff data into **analysis-ready structured data** and extract meaningful insights using SQL.

---

## 🗂 Dataset

The dataset contains global company layoffs information.

| Column                | Description                  |
| --------------------- | ---------------------------- |
| company               | Company name                 |
| location              | Company location             |
| industry              | Industry category            |
| total_laid_off        | Number of employees laid off |
| percentage_laid_off   | Layoff percentage            |
| date                  | Layoff date                  |
| stage                 | Company funding stage        |
| country               | Country                      |
| funds_raised_millions | Total funding raised         |

---

## ⚙️ Tools & Skills Used

* MySQL
* Window Functions
* CTE (Common Table Expressions)
* Joins
* Data Cleaning
* Data Analysis

---

# 🧹 Data Cleaning Process

### 1️⃣ Create Staging Table

A working copy of the original dataset was created to protect raw data.

`layoffs → layoffs_staging → layoffs_staging2`

---

### 2️⃣ Remove Duplicate Records

Duplicates were detected using `ROW_NUMBER()`:

```sql
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off,
percentage_laid_off, date, stage, country, funds_raised_millions)
```

All rows where `row_num > 1` were removed.

---

### 3️⃣ Standardize Data

* Trimmed company names
* Standardized industry categories (Crypto variations → Crypto)
* Cleaned country names
* Unified text formatting

---

### 4️⃣ Fix Data Types

Converted date column from TEXT → DATE

```sql
ALTER TABLE layoffs_staging2
MODIFY COLUMN date DATE;
```

---

### 5️⃣ Handle Missing Values

Filled missing industry values using self-join:

```sql
UPDATE t1
JOIN t2 ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL;
```

Removed rows where both layoff columns were NULL.

---

### 6️⃣ Remove Helper Columns

Temporary columns used during cleaning were dropped.

---

## ✅ Clean Dataset Result

* No duplicates
* Consistent categories
* Proper data types
* Missing values handled
* Ready for analysis

---

# 📈 Exploratory Data Analysis (EDA)

After cleaning, SQL queries were used to analyze layoff trends worldwide.

---

## 🔎 General Analysis

* Maximum layoffs recorded
* Companies with 100% layoffs (shutdowns)
* Dataset date range

---

## 🏢 Company Analysis

* Top companies by layoffs
* Average layoff percentage
* Year-wise layoffs per company
* Top 5 companies each year

```sql
DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC)
```

---

## 🌍 Industry & Country Impact

* Layoffs by industry
* Layoffs by country
* Most affected sectors globally

---

## 📅 Time Trends

* Yearly layoffs trend
* Monthly layoffs trend
* Rolling cumulative layoffs

```sql
SUM(total_off) OVER (ORDER BY month) AS rolling_total
```

---

## 💰 Business Stage Analysis

* Layoffs by funding stage
* Relationship between funding and layoffs

---

## 📊 Key Insights

* Identified worst layoff years
* Found most affected industries
* Detected repeat layoff companies
* Highlighted company shutdowns

---

## 📁 Project Structure

```
World-Layoffs-SQL-Project
│── data_cleaning.sql
│── exploratory_data_analysis.sql
│── README.md
```

---

## 🚀 How to Run

1. Import dataset into MySQL
2. Run `data_cleaning.sql`
3. Run `exploratory_data_analysis.sql`
4. View results in MySQL Workbench

---





