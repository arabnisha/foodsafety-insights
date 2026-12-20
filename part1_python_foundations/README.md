### Install and run

1. Open the project in Google Colab.
2. Keep the four CSV files in `part1_python_foundations/data/`.
3. Install the required dependency with `pip install -r requirements.txt` (Pandas only).
4. Run all cells from top to bottom using **Runtime → Restart and run all**.

### Files used

- `data/establishments.csv`
- `data/inspections.csv`
- `data/violations.csv`
- `data/violation_codes.csv`

### Design decisions to document

- Canonical borough and cuisine mappings, including the handling of unknown values.
- ZIP formatting and borough-prefix validation.
- Accepted date formats and treatment of `1900-01-01`.
- The chosen maximum plausible score and evidence supporting it.
- Grade and pending-grade normalisation.
- Duplicate, placeholder and orphan removal counts.
- Score reconciliation policy and disagreement count.
- Reasons for each data structure and risk-label threshold.

The dataset is synthetic. State that it was supplied with the course project and disclose AI assistance, as required by the assignment. Be prepared to explain every line of submitted code.
