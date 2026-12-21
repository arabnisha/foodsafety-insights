# Part 3 – Visualisation, EDA & Business Thinking

## Project Overview

This part analyses restaurant inspection data using Python, Pandas, NumPy, Matplotlib and Seaborn.

The objectives are to:
- Profile and understand the inspection data.
- Explore inspection scores, violations and business characteristics.
- Create visualisations to identify patterns and trends.
- Examine correlations and inspection follow-up patterns.
- Evaluate transparent establishment-prioritisation rules using a back-test.
- Prepare an evidence-based briefing for the policy team.

This part is self-contained and uses its own copy of the original CSV files.

## Folder Contents

```text
part3_visualization_eda/
|
|-- data/
|   |-- establishments.csv
|   |-- inspections.csv
|   |-- violations.csv
|   `-- violation_codes.csv
|
|-- charts/
|   `-- Generated chart PNG files
|
|-- part3_visualization_eda.ipynb
`-- requirements.txt
```

## Data Source

The project uses four synthetic CSV datasets supplied for the FoodSafety Insights mini project:

- `establishments.csv` – restaurant and establishment information.
- `inspections.csv` – inspection dates, types, scores, grades and actions.
- `violations.csv` – violations recorded during inspections.
- `violation_codes.csv` – violation descriptions, categories, critical status and points.

The data covers the period from 1 January 2022 to 31 December 2025.

The datasets are synthetic and should not be interpreted as actual public-health inspection records.

## Installation

Install the required Python libraries using:

```bash
pip install -r requirements.txt
```

The notebook uses:

- NumPy
- Pandas
- Matplotlib
- Seaborn

The `os` module is part of Python's standard library and does not require installation.

## How to Run

1. Open `part3_visualization_eda.ipynb` in Google Colab.
2. Make sure the four CSV files are available in the notebook's `data/` directory.
3. Install the dependencies if they are not already available.
4. Run the notebook cells from beginning to end in order.
5. Review the cleaning counts, summary tables and statistical outputs.
6. Complete the written interpretations and business briefing using the actual results.
7. Confirm that the generated chart PNG files are saved in the `charts/` directory.

The notebook is designed to run using the committed datasets without external API calls.

## Analysis Tasks

### 1. Data Profiling

- Load and inspect the four datasets.
- Clean and merge the required tables.
- Report dataset shapes, data types and missing-value percentages.
- Calculate mean, median, mode and skewness for initial inspection scores and violation counts.
- Identify IQR outliers and justify the decision to retain or remove them.

### 2. Visualisation

Create and interpret the required charts:

1. Initial inspection score distribution with A/B/C grade boundaries.
2. Monthly mean inspection scores with confidence bands and summer violation analysis.
3. Borough-by-cuisine heatmap of mean initial inspection scores.
4. Critical and non-critical violations by category.
5. Most-cited violation codes.
6. Inspection scores across business-size bands.
7. Previous initial score versus current initial score.
8. Cuisine mean-score funnel plot against sample size.

Each chart should include an appropriate title, axis labels and a written interpretation.

### 3. Correlation Analysis

Calculate and visualise correlations among inspection scores, violation counts, critical violations, inspection history and establishment characteristics.

Identify the two strongest correlations and explain whether they are mechanical or informative. Correlation should not be interpreted as proof of causation.

### 4. Inspection Pipeline

Analyse the inspection follow-up process:

- Initial inspections.
- Initial inspections scoring 14 or more.
- Re-inspections within 60 days.
- Re-inspections receiving an A grade.

Report counts, conversion rates and the largest drop-off.

### 5. Fairness and Small-Sample Analysis

- Compare borough-by-cuisine averages using a minimum sample-size rule.
- Interpret the cuisine funnel plot.
- Compare observed borough scores with cuisine- and business-size-mix-adjusted expected scores.
- Explain the limitations of small samples and why unsupported rankings should be avoided.

### 6. Back-Test

Use 2022–2024 initial inspections to rank establishments using:

- Their own historical mean score.
- Their cuisine's mean score.
- Business size.
- A seeded random ranking.

Evaluate the rankings against each establishment's first 2025 initial inspection. Report the capture rates for C-level and poor inspections and compare them with a random baseline.

### 7. Business Briefing

Prepare a 6–8 point briefing for the policy team, supported by numerical results from the analysis.

Include risk concentrations, seasonal patterns, prioritisation recommendations, fairness considerations and limitations.

## Analysis Decisions and Limitations

- Initial-cycle inspections are used for comparisons unless a task specifically requires re-inspection data.
- Re-inspections are treated separately because they are expected to have different outcomes from initial inspections.
- Small groups are identified and interpreted cautiously.
- Valid extreme inspection