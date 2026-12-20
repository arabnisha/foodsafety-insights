# Part 2 – NumPy & Pandas Data Wrangling

## Project Overview

This part of the FoodSafety Insights mini-project focuses on loading, inspecting, cleaning and analysing restaurant inspection data using NumPy and Pandas.

The notebook performs vectorised data cleaning, merges related datasets, engineers inspection-history features, applies NumPy array operations and produces grouped summaries.

This part is self-contained and uses its own copies of the original CSV files.

## Folder Structure

```text
part2_numpy_pandas/
│
├── data/
│   ├── establishments.csv
│   ├── inspections.csv
│   ├── violations.csv
│   └── violation_codes.csv
│
├── part2_numpy_pandas.ipynb
├── requirements.txt
└── README.md
```

## Requirements

The following Python libraries are used:

- NumPy
- Pandas

Install the dependencies using:

```bash
pip install -r requirements.txt
```

## How to Run

1. Open `part2_numpy_pandas.ipynb` in Google Colab.
2. Upload or open the notebook from the project repository.
3. Ensure the four CSV files are available inside the `data/` folder.
4. Run the notebook cells from top to bottom.
5. Review the displayed inspection results, cleaning reports, merged tables, NumPy outputs and aggregations.

The notebook uses the data stored locally in this folder and does not require external API calls.

## Tasks Completed

### Task 1 – Loading and Inspection

- Loaded all four CSV files using Pandas.
- Loaded the raw columns as text.
- Displayed `head()`, `info()`, `describe()` and `shape()` for each dataset.
- Created a data-quality log containing measured issues, affected row counts and planned handling.

### Task 2 – Vectorised Cleaning

- Standardised text fields using Pandas string methods.
- Converted numeric fields using `to_numeric()`.
- Parsed dates using multiple date formats.
- Reconciled inspection scores using violation points.
- Applied grade rules and retained a flag for originally blank grades.
- Removed duplicates, placeholders and orphan records.
- Reported row removals and missing-value counts and percentages.

### Task 3 – Merging

- Merged inspection records with establishment information.
- Attached violation-code attributes to violation records.
- Identified establishments without inspection records using an anti-join.
- Pivoted violation data from long format to wide format.
- Used merge validation to check that records were not unexpectedly multiplied.

### Task 4 – Feature Engineering

Calculated inspection-history features for each establishment:

- Days since the previous visit.
- Previous initial inspection score.
- Number of earlier poor initial inspections.
- Repeat-offender flag.

The repeat-offender definition used in the notebook is two or more earlier initial inspections with scores of 28 or higher.

### Task 5 – NumPy Arrays

Created NumPy arrays for:

- Inspection scores.
- Violation counts.
- Critical violation counts.
- Inspection months.

Reported each array's shape and data type and displayed selected array values.

### Task 6 – Vectorised Rules

- Assigned A, B and C score bands using `np.select()`.
- Compared the results with `np.digitize()`.
- Calculated critical violation share using safe division.
- Applied min-max normalisation and z-score standardisation.
- Identified the worst 10% of initial inspection scores using a percentile threshold and Boolean masking.

### Task 7 – Reshape and Broadcasting

- Created a 12-month by borough mean-score matrix.
- Reshaped monthly data into quarterly groups.
- Used broadcasting to calculate monthly deviations from borough averages.
- Calculated each borough's share of inspection visits per month.
- Reviewed the results for possible seasonal patterns.

### Task 8 – Aggregation

Analysed initial-cycle inspections by:

- Borough.
- Cuisine.
- Business-size band.

Calculated inspection counts, establishment counts, mean and median scores, A-band