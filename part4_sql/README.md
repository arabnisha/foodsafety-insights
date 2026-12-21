# Part 4 – SQL & Commissioner Briefing

## Project Overview

This part of the FoodSafety Insights mini-project uses SQL to analyse restaurant inspection data and identify establishments and inspection patterns that may require public-health attention.

The analysis uses SQLite and Python to create a relational database, execute SQL queries, validate results, and prepare a briefing for the Health Commissioner.

## Folder Contents

```text
part4_sql/
├── data/
│   ├── establishments.csv
│   ├── inspections.csv
│   ├── violations.csv
│   ├── violation_codes.csv
│   └── cleaned/
├── part4_sql.ipynb
├── schema.sql
├── foodsafety_part4.sqlite
├── requirements.txt
└── README.md
```

The SQLite database and cleaned data files are generated when the notebook is executed.

## Tools and Technologies

- Python
- SQLite
- SQL
- pandas
- NumPy
- Google Colab or Jupyter Notebook

SQLite is accessed through Python's built-in `sqlite3` module. It does not require a separate package installation.

## Installation

Install the required Python packages:

```bash
pip install -r requirements.txt
```

## How to Run

1. Open `part4_sql.ipynb` in Google Colab or Jupyter Notebook.
2. Ensure the four source CSV files are available in the `data/` directory.
3. Run the notebook cells from top to bottom.
4. Review the data-cleaning outputs and generated cleaned CSV files.
5. Review the database schema and table creation.
6. Execute the SQL queries and inspect their results.
7. Review the SQL and pandas cross-checks.
8. Use the query results to prepare the Commissioner briefing.

The notebook creates the SQLite database and loads the cleaned data into its relational tables.

## Database Design

The database contains four related tables:

| Table | Description |
|---|---|
| `establishments` | Restaurant and establishment information |
| `inspections` | Restaurant inspection records |
| `violations` | Violations recorded during inspections |
| `violation_codes` | Violation descriptions and classifications |

### Relationships

- `inspections.est_id` references `establishments.est_id`.
- `violations.inspection_id` references `inspections.inspection_id`.
- `violations.violation_code` references `violation_codes.violation_code`.

Primary keys and foreign keys are used to maintain relationships between tables. CHECK constraints and indexes are included in the schema.

Inspection year and month are stored as integer columns to support time-based analysis.

## Data Preparation and Integrity

Before loading the data into SQLite, the notebook performs data preparation steps, including:

- Removing duplicate records.
- Handling missing and invalid values.
- Converting inspection dates into a consistent date format.
- Removing records with invalid relationships.
- Preparing inspection year and month columns.
- Normalising relevant numeric and categorical fields.

Foreign-key enforcement is enabled during database loading. The notebook reports the number of records loaded into each table and checks for foreign-key violations.

## SQL Analysis

The notebook covers the following SQL concepts and analysis tasks.

### 1. Basic Queries

- SELECT and WHERE filtering.
- ORDER BY sorting.
- LIMIT to retrieve selected records.
- DISTINCT to identify unique values.
- Column aliases for readable outputs.

### 2. Aggregate and Grouping Queries

- Establishment counts by cuisine.
- Inspection score bands by borough.
- Inspection seasonality by month.
- Critical and non-critical violations by category.
- Aggregate functions such as COUNT, AVG and SUM.
- GROUP BY and HAVING.
- Conditional aggregation using SUM(CASE WHEN ...).

Percentage calculations use decimal arithmetic to avoid unintended integer division.

### 3. SQL Joins

- INNER JOIN to combine related inspection and violation records.
- LEFT JOIN to identify establishments that have never been inspected.
- RIGHT JOIN, or an equivalent swapped LEFT JOIN where necessary, to identify establishments without an initial inspection in 2025.
- Multi-table joins across the four database tables.

The notebook also demonstrates join fan-out and explains the use of COUNT(DISTINCT ...) to avoid double-counting.

### 4. Common Table Expressions (CTEs)

CTEs are used to organise more complex queries, including:

- Identifying repeat offenders.
- Creating a watch list of establishments requiring further attention.
- Combining multiple CTEs in a single query.

### 5. Window Functions

The notebook demonstrates:

- ROW_NUMBER() for ranking establishments within boroughs.
- RANK() and DENSE_RANK() for handling tied rankings.
- NTILE() for dividing records into groups.
- Running totals using an explicit window frame