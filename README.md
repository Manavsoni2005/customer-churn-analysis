# Customer Churn Analysis (OCCA)

## Project Overview

This project analyzes customer churn in a subscription-based service using Python, Pandas, SQL, and SQLite. The goal is to understand customer behavior, identify patterns associated with churn, and generate insights that can help improve customer retention.

## Objectives

- Analyze the overall customer churn and retention rates.
- Explore relationships between churn and customer characteristics.
- Study the impact of contract type, tenure, payment method, and monthly charges.
- Use SQL queries to answer business questions.
- Calculate key performance indicators (KPIs) and visualize the findings.
- Provide data-driven recommendations for customer retention.

## Tools and Technologies

- **Python:** Data cleaning and analysis
- **Pandas:** Data manipulation and preprocessing
- **NumPy:** Numerical operations
- **Matplotlib and Seaborn:** Data visualization
- **SQL:** Data querying and business analysis
- **SQLite:** Database storage and management
- **Jupyter Notebook:** Interactive analysis

## Dataset

| File | Description | Size |
|---|---|---|
| `data/DATA.csv` | Original raw dataset | 7,043 rows, 21 columns |
| `data/Cleaned_Data.csv` | Cleaned dataset with added features (tenure group, monthly spend category, customer value, and others) | 7,032 rows, 29 columns |
| `data/KPI_Summary.csv` | Summary of the main KPIs | 8 metrics |

The cleaned dataset is stored in the SQLite database `database/ott.db` in a table named `customers`.

## Project Structure

```text
Project(OCCA)/
├── data/
│   ├── DATA.csv
│   ├── Cleaned_Data.csv
│   └── KPI_Summary.csv
├── database/
│   └── ott.db
├── notebooks/
│   ├── Data_Cleaning_and_analysis.ipynb
│   ├── SQL_analysis.ipynb
│   └── KPI Dashboard.ipynb
├── SQL/
│   ├── 01_create_database.py
│   ├── 02_basic_queries.sql
│   ├── 03_intermediate_queries.sql
│   └── 04_advanced_queries.sql
├── test_sql.py
├── requirements.txt
├── .gitignore
└── README.md
```

## Project Workflow

1. **Data Cleaning:** Inspect the original dataset, handle missing or inconsistent values, and prepare the data for analysis.
2. **Exploratory Data Analysis:** Examine customer characteristics and identify patterns associated with churn.
3. **Database Creation:** Load the cleaned data into a SQLite database using `SQL/01_create_database.py`.
4. **SQL Analysis:** Use basic, intermediate, and advanced SQL queries to answer business questions.
5. **KPI Analysis:** Calculate important metrics, including customer count, churn rate, retention rate, and average monthly charges.
6. **Visualization:** Present the results through charts and summaries.
7. **Business Recommendations:** Use the findings to identify customer segments that may benefit from retention efforts.

## SQL Files

| File | Contents |
|---|---|
| `SQL/01_create_database.py` | Python script that loads the data into SQLite and creates the `customers` table |
| `SQL/02_basic_queries.sql` | 10 basic queries: counts, churn rate, averages, and top customers |
| `SQL/03_intermediate_queries.sql` | 10 intermediate queries: churn by contract, payment method, internet service, tech support, and tenure group |
| `SQL/04_advanced_queries.sql` | 8 advanced queries: CTEs, window functions (`RANK`), subqueries, and multi-column grouping |
| `test_sql.py` | Runs every query in files 02 to 04 against the database and reports any errors |

## Key Performance Indicators

| Metric | Value |
|---|---|
| Total customers | 7,032 |
| Active (retained) customers | 5,163 |
| Churned customers | 1,869 |
| Retention rate | 73.42% |
| Churn rate | 26.58% |
| Average monthly charge | $64.80 |

The full list of KPIs is saved in `data/KPI_Summary.csv`.

## How to Run the Project

1. Download or clone the project repository.
2. Open a terminal in the project folder.
3. Create and activate a Python virtual environment.
4. Install the required dependencies:

   ```bash
   pip install -r requirements.txt
   ```

5. Open Jupyter Notebook:

   ```bash
   jupyter notebook
   ```

6. Run the notebooks and scripts in this order:

   1. `notebooks/Data_Cleaning_and_analysis.ipynb` (creates `data/Cleaned_Data.csv`)
   2. `python SQL/01_create_database.py` (creates `database/ott.db`)
   3. `python test_sql.py` (optional check that all SQL queries run without errors)
   4. `notebooks/SQL_analysis.ipynb`
   5. `notebooks/KPI Dashboard.ipynb` (creates `data/KPI_Summary.csv`)

**Note:** All file paths in the notebooks and scripts are relative to the project folder, so the project can be run from any location. Run the notebooks from inside the `notebooks/` folder and the Python scripts from the project root.

## Expected Business Value

The analysis aims to help a business understand which customer groups have higher churn rates and where retention efforts may be most useful. The results describe patterns in the available dataset and do not, by themselves, establish the causes of customer churn.

## Limitations

- The findings depend on the quality and completeness of the available dataset.
- Observed relationships between customer characteristics and churn do not necessarily indicate causation.
- Historical charges should not be interpreted as predicted customer lifetime value without a separate modeling approach.

## Author

Manav Soni