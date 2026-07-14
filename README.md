
# 🚀 AI Job Market Intelligence Dashboard

An end-to-end **Data Analytics** project that collects live AI and Data job postings using the **Adzuna API**, processes and analyzes the data with **Python**, stores it in a **normalized SQL database**, and visualizes key hiring trends using **Power BI**.

The project provides insights into hiring demand, salary trends, company activity, and in-demand technical skills across AI and Data-related roles.

---

# 📌 Project Overview

This project demonstrates a complete analytics pipeline:

API → Python ETL → Data Cleaning → Feature Engineering → MySQL → SQL Analysis → Power BI Dashboard

Instead of using a static Kaggle dataset, this project collects real-world job market data from the Adzuna Jobs API and transforms it into actionable business insights.

---

# 🎯 Objectives

- Collect real-time AI & Data job postings
- Clean and transform raw API data
- Build a normalized relational database
- Perform business-oriented SQL analysis
- Create an interactive Power BI dashboard
- Identify hiring trends and skill demand

---

# 🏗️ Project Architecture

```text
             Adzuna API
                  │
                  ▼
        Python Data Collection
                  │
                  ▼
          Data Cleaning (Pandas)
                  │
                  ▼
         Feature Engineering
                  │
                  ▼
        Skill Extraction (Regex)
                  │
                  ▼
      Normalized MySQL Database
                  │
                  ▼
          SQL Business Analysis
                  │
                  ▼
        Power BI Dashboard
```

---

# 📂 Project Structure

```text
AI-Job-Market-Intelligence/
│
├── automation/
│   └── monthly_update.py
│
├── data/
│   ├── raw/
│   └── processed/
│
├── notebooks/
│   ├── 01_Data_Collection.ipynb
│   ├── 02_Data_Cleaning.ipynb
│   └── 03_EDA.ipynb
│
├── powerbi/
│   ├── AI_Job_Market_Dashboard.pbix
│   └── dashboard.png
│
├── sql/
│   ├── schema.sql
│   ├── 01_Basic.sql
│   ├── 02_Intermediate.sql
│   ├── 03_Joins.sql
│   ├── 04_Advanced.sql
│   └── 05_Window_Functions.sql
│
├── requirements.txt
├── README.md
└── .gitignore
```

---

# 🛠️ Technologies Used

### Programming

- Python

### Libraries

- pandas
- requests
- numpy
- matplotlib
- seaborn (EDA)

### Database

- MySQL

### Data Visualization

- Power BI

### API

- Adzuna Jobs API

## 🔑 API Configuration

This project uses the Adzuna Jobs API.

Create a `.env` file in the project root.

Example:

```env
APP_ID=YOUR_APP_ID
APP_KEY=YOUR_APP_KEY
COUNTRY=gb
```

You can obtain API credentials by creating an account on the Adzuna Developer Portal.

The actual `.env` file is excluded from version control for security reasons.

### Version Control

- Git
- GitHub

---

# 📊 Dataset

The dataset was collected directly from the **Adzuna Jobs API**.

### Job Roles Collected

- Data Analyst
- Data Scientist
- Data Engineer
- AI Engineer
- Machine Learning Engineer
- Business Intelligence Analyst

---

### Dataset Summary

| Table | Records |
|---------|---------:|
| Jobs | 2,495 |
| Companies | 1,063 |
| Locations | 448 |
| Categories | 18 |
| Skills | 46 |
| Job Skills | 1,064 |

---

# 🧹 Data Cleaning

The following preprocessing steps were performed:

- Removed duplicate job postings
- Standardized column names
- Converted timestamps into datetime format
- Created average salary column
- Handled missing values
- Normalized categorical fields
- Extracted technical skills using Regular Expressions

---

# 🗄️ Database Design

The project follows a normalized relational database model.

### Tables

- Jobs
- Companies
- Locations
- Categories
- Skills
- Job_Skills

---

## Entity Relationship

```text
Companies
     │
     ▼
Jobs
│
├────────────► Categories
│
├────────────► Locations
│
└────────────► Job Skills
                    │
                    ▼
                 Skills
```

---

# 📈 SQL Analysis

More than **45 business-oriented SQL queries** were written covering:

- Aggregations
- GROUP BY
- HAVING
- JOINs
- CASE Statements
- Subqueries
- CTEs
- Window Functions
- Views

---

### Example Business Questions

- Which job role has the highest demand?
- Which companies are hiring the most?
- Which skills appear most frequently?
- Which locations have the most openings?
- What is the average salary by role?
- Which companies offer the highest salaries?

---

# 📊 Dashboard Features

### Executive KPIs

- Total Jobs
- Total Companies
- Total Locations
- Average Salary
- Highest Salary
- Total Skills

---

### Visualizations

- Jobs by Role
- Monthly Hiring Trend
- Top Hiring Companies
- Top Skills in Demand

---

### Interactive Filters

- Search Role
- Location
- Contract Type

---

# 💡 Key Insights

- Data Analyst had the highest number of job postings.
- SQL was one of the most frequently requested technical skills.
- Hiring activity peaked during the middle of the analyzed period.
- Average advertised salary was approximately **£64K**.
- Multiple companies showed strong demand for AI and Data professionals.

---

# 🚀 How to Run

## Clone Repository

```bash
git clone https://github.com/yourusername/AI-Job-Market-Intelligence.git
```

---

## Install Dependencies

```bash
pip install -r requirements.txt
```

---

## Configure API

Create a `.env` file

```text
APP_ID=YOUR_APP_ID
APP_KEY=YOUR_APP_KEY
```

---

## Run Data Collection

```bash
python automation/monthly_update.py
```

---

## Open Power BI

Open

```
powerbi/AI_Job_Market_Dashboard.pbix
```

---

 
```text
/dashboard.png
```

---

# 📌 Future Improvements

- Automatic monthly dashboard refresh
- Streamlit dashboard
- Skill trend forecasting
- Salary prediction model
- Interactive web application
- Docker deployment

---

# 📚 Skills Demonstrated

- API Integration
- Data Collection
- ETL Pipeline
- Data Cleaning
- Feature Engineering
- Regex
- SQL
- Database Design
- Data Modeling
- Power BI
- Business Intelligence
- Data Visualization

---

# 👨‍💻 Author

**Kuldeep Prajapati**

Computer Science Engineering Student

Interested in:

- Data Analytics
- Machine Learning
- Artificial Intelligence

GitHub: https://github.com/kuldeepin3

LinkedIn: https://www.linkedin.com/in/kuldeep-prajapati-a929a32ab/

---

## ⭐ If you found this project useful, consider giving it a star!