# Healthcare Analyst Notes

This is a small analyst-focused extension to the retained healthcare data and AI project. It does not replace the existing pipeline, model, API, Databricks notebook, Snowflake warehouse script, or RAG components.

## Business questions

1. What is the overall 30-day readmission rate in the synthetic encounter data?
2. Which diagnosis groups show higher observed readmission rates?
3. How do the existing risk categories compare on readmission and encounter cost?
4. How does encounter volume and average cost vary by insurance type?
5. How do length-of-stay bands relate to readmission rates?
6. How do encounter volume and readmission rates change by admission month?
7. How does prior admission history relate to the observed readmission outcome?

## Suggested Power BI pages

- **Executive Overview:** total encounters, observed readmission percentage, average length of stay, average encounter cost, high-risk encounter count.
- **Clinical & Utilization Trends:** readmission rate by diagnosis, length-of-stay bands, prior-admission groups.
- **Payer & Cost Analysis:** encounter count and average/total cost by insurance type.
- **Monthly Trends:** encounter volume, readmission percentage, and average cost by admission month.

## Interpretation cautions

- The supplied data is synthetic, not real patient or hospital data.
- Readmission percentages are descriptive associations, not evidence that a diagnosis, payer, or length of stay causes readmission.
- The model output is a portfolio demonstration and is not validated for clinical use.
- Do not present synthetic results as operational outcomes from an actual healthcare organization.
