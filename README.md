# Customer Churn Prediction & Revenue Risk Analytics

## Project Overview

This project focuses on analyzing telecom customer churn behavior and predicting high-risk customers using data analytics and machine learning techniques.

The objective was to identify customer retention patterns, revenue-risk segments, and key churn drivers to support business decision-making and reduce customer loss.

---

## Business Problem

Telecom companies lose customers regularly due to:
- high monthly charges
- poor customer retention
- short-term contracts
- competitive market pressure

Customer churn directly impacts:
- revenue
- customer lifetime value
- profitability
- business growth

The business needed:
- churn-risk identification
- revenue-risk analysis
- customer retention insights
- predictive churn analytics

---

## Project Objectives

- Analyze customer churn behavior
- Identify high-risk customer segments
- Perform revenue-risk analysis
- Build a churn prediction machine learning model
- Generate business recommendations for retention strategies

---

## Tech Stack

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn
- SQL
- Git & GitHub
- Jupyter Notebook

---

## Project Architecture

Raw Customer Data  
↓  
Data Cleaning & Preprocessing  
↓  
Exploratory Data Analysis (EDA)  
↓  
Feature Engineering  
↓  
Machine Learning Model  
↓  
Business Insights & Recommendations

---

## Folder Structure

```text
customer_churn_analytics/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_eda.ipynb
│   ├── 03_feature_engineering.ipynb
│   ├── 04_model_building.ipynb
│   └── 05_business_insights.ipynb
│
├── sql/
│   └── churn_analysis_queries.sql
│
├── reports/
├── images/
├── models/
│
├── main.py
├── requirements.txt
├── .gitignore
└── README.md
```

---

## Key Business Insights

### 1. Month-to-Month Contracts showed the highest churn rates
Short-term customers demonstrated lower retention and higher cancellation probability.

### 2. Customers with Shorter Tenure had higher churn probability
New customers were significantly more likely to leave the service.

### 3. High Monthly Charges increased churn risk
Customers with higher monthly billing showed greater churn behavior.

### 4. Loyal Customers generated higher revenue
Long-term customers contributed significantly more revenue to the business.

### 5. Machine Learning Model successfully predicted churn behavior
The Logistic Regression model identified high-risk customers with strong predictive performance.

---

## Machine Learning Workflow

- Data Cleaning
- Missing Value Handling
- Exploratory Data Analysis
- Feature Engineering
- One-Hot Encoding
- Train-Test Split
- Logistic Regression Model Training
- Model Evaluation

---

## Model Performance

The Logistic Regression model was trained to predict customer churn using:
- customer demographics
- billing information
- service usage
- contract details

The model achieved strong predictive performance for identifying churn-risk customers.

---

## Business Recommendations

- Improve onboarding experience for new customers
- Promote long-term contract subscriptions
- Monitor high monthly charge customers
- Develop proactive retention campaigns
- Implement customer loyalty programs

---

## How to Run

### Install dependencies

```bash
pip install -r requirements.txt
```

### Run complete pipeline

```bash
python main.py
```

---

## SQL Analysis

SQL queries for churn analysis are available in:

```text
sql/churn_analysis_queries.sql
```

---

## Author

Khushboo Kannojiya

Aspiring Data Analyst / Data Scientist passionate about building real-world analytics and machine learning projects using Python, SQL, and data-driven business problem solving.