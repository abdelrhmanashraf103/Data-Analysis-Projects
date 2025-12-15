# 📊 Customer Reviews Sentiment Analysis – Project Summary

## 🧠 Project Summary
This project is an **end-to-end Sentiment Analysis solution** designed to analyze customer reviews stored in a **SQL Server database**.  
It leverages **Natural Language Processing (NLP)** techniques using **VADER Sentiment Analysis** to extract emotional insights from textual reviews and combines them with **numerical customer ratings** to produce accurate and business-oriented sentiment classifications.

The final output is a **clean, enriched dataset** ready for **Business Intelligence tools** such as **Tableau** and **Power BI**, enabling data-driven marketing and product decisions.

---

## 🎯 Business Problem
Customer ratings alone do not always reflect true customer sentiment.  
A customer may leave:
- A high rating with negative feedback
- A low rating with positive comments

This project addresses this problem by:
- Analyzing review text sentiment
- Comparing it with customer ratings
- Identifying contradictions and mixed sentiments

---

## 🎯 Project Objectives
- Extract sentiment from customer review text
- Measure sentiment polarity and intensity
- Combine text sentiment with rating values
- Categorize reviews into meaningful sentiment classes
- Prepare analytics-ready data for dashboards and reporting

---

## 🗂️ Data Source
- **Database:** SQL Server  
- **Table:** `fact_customer_reviews`

### Key Columns
- `ReviewID`
- `CustomerID`
- `ProductID`
- `ReviewDate`
- `Rating` (1–5)
- `ReviewText`

---

## 🔄 Methodology & Workflow
1. Connect to SQL Server using Windows Authentication
2. Retrieve customer reviews using SQL queries
3. Apply VADER NLP model to analyze review text
4. Generate compound sentiment scores (−1 to +1)
5. Combine sentiment scores with rating values
6. Classify reviews into sentiment categories
7. Bucket sentiment scores into analytical ranges
8. Export enriched data for BI and reporting tools

---

## 🧠 Sentiment Analysis Approach

### 🔹 Sentiment Scoring
- Uses **VADER compound score**
- Range:
  - `-1` → Very Negative
  - `0` → Neutral
  - `+1` → Very Positive

### 🔹 Sentiment Classification Logic
The sentiment category is determined using **both text sentiment and rating**:

| Sentiment Score | Rating | Final Category |
|----------------|--------|---------------|
| Positive | High (4–5) | Positive |
| Positive | Low (1–2) | Mixed Negative |
| Negative | High (4–5) | Mixed Positive |
| Neutral | 3 | Neutral |
| Negative | Low (1–2) | Negative |

This hybrid approach provides more realistic insights than text-only or rating-only analysis.

---

## 📊 Sentiment Bucketing
Sentiment scores are grouped into ranges for better visualization and KPI analysis:

| Score Range | Bucket |
|------------|--------|
| 0.5 to 1.0 | Strong Positive |
| 0.0 to 0.49 | Mild Positive |
| -0.49 to 0.0 | Mild Negative |
| -1.0 to -0.5 | Strong Negative |

---

## 🛠️ Tools & Technologies
- **Python**
- **Pandas**
- **NLTK – VADER**
- **SQL Server**
- **pyodbc**
- **CSV Export**
- **Tableau / Power BI**

---

## 📈 Business Value & Insights
- Understand true customer satisfaction beyond ratings
- Detect inconsistencies between review text and ratings
- Identify products with strong positive or negative sentiment
- Support marketing strategy and product improvement
- Enable advanced BI dashboards and analytics

---

## 📦 Project Output
- Enriched dataset with:
  - Sentiment Score
  - Sentiment Category
  - Sentiment Bucket
- Exported as:
  - CSV file
  - (Optional) SQL table for BI integration

---

## 🚀 Future Enhancements
- Text cleaning and normalization
- Store results back into SQL Server
- Add contradiction flags and sentiment KPIs
- Automate the pipeline using scheduled jobs
- Build interactive dashboards in Tableau or Power BI

---

## 🏆 Conclusion
This project demonstrates a **real-world marketing analytics use case**, showcasing how **SQL, Python, and NLP** can be combined to transform raw customer reviews into actionable business insights.  
It is well-suited for **Data Analyst and Marketing Analytics portfolios** and enterprise BI solutions.
