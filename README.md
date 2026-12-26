# SQL Business Analytics

Explore e-commerce performance with CTEs, window functions, category rankings and repeat purchase rates.

AI-assisted portfolio case study using deterministic synthetic data. No client or employer records.

## Reproduce

```bash
pip install -r requirements.txt
python run.py
python -m unittest discover -s tests -v
```

## Preview

![Analysis chart](outputs/sql_profit.png)

## Results

See [report](outputs/sql.html), [metrics](outputs/metrics.json), and the CSV outputs. The HTML is the packaged report snapshot; the Python script regenerates analytical outputs.

SQL queries are in sql/analysis.sql; results and the HTML report are in outputs/.

Originally developed in the [analytics portfolio lab](https://github.com/HimanshuKumar2k4/portfolio/tree/main/analytics-lab).

## Validation

1 project-specific automated test passed locally.
