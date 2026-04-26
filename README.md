## cotton-forecast

### Prepare raw IMEA files

Convert IMEA files to dbt-friendly formats before running models:

```powershell
uv sync
uv run python scripts/prepare_imea_raw.py
```

Defaults expected by the script:
- `data/raw/imea/dados.zip` (optional: extracted in place)
- `data/raw/imea/imea_algoda_raw.xls` (optional: converted to CSV)
- Output CSV: `data/raw/imea/imea_algoda_raw.csv`

You can override names/paths:

```powershell
uv run python scripts/prepare_imea_raw.py --imea-dir data/raw/imea --xls-name imea_algoda_raw.xls --csv-name imea_algoda_raw.csv
```

### Run dbt

```powershell
cd dbt
uv run dbt run
uv run dbt test
```
