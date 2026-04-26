from __future__ import annotations

from pathlib import Path
import argparse
import zipfile

import pandas as pd


def extract_zip(zip_path: Path, output_dir: Path) -> None:
    if not zip_path.exists():
        print(f"[skip] Zip not found: {zip_path}")
        return

    output_dir.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(zip_path, "r") as zf:
        zf.extractall(output_dir)
    print(f"[ok] Extracted zip to: {output_dir}")


def convert_xls_to_csv(xls_path: Path, output_csv: Path) -> None:
    if not xls_path.exists():
        print(f"[skip] XLS not found: {xls_path}")
        return

    output_csv.parent.mkdir(parents=True, exist_ok=True)
    df = pd.read_excel(xls_path, sheet_name=0, engine="xlrd")
    df.to_csv(output_csv, index=False, encoding="utf-8-sig")
    print(f"[ok] Converted XLS to CSV: {output_csv}")


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Prepare IMEA raw files for dbt by extracting zip and converting XLS to CSV."
    )
    parser.add_argument(
        "--imea-dir",
        default="data/raw/imea",
        help="Directory containing IMEA raw files.",
    )
    parser.add_argument(
        "--zip-name",
        default="dados.zip",
        help="ZIP file name to extract.",
    )
    parser.add_argument(
        "--xls-name",
        default="1.xls",
        help="XLS file name to convert.",
    )
    parser.add_argument(
        "--csv-name",
        default="imea_algoda_raw.csv",
        help="Output CSV file name.",
    )
    return parser.parse_args()


def main() -> None:
    args = parse_args()
    imea_dir = Path(args.imea_dir)
    zip_path = imea_dir / args.zip_name
    xls_path = imea_dir / args.xls_name
    csv_path = imea_dir / args.csv_name

    extract_zip(zip_path, imea_dir)
    convert_xls_to_csv(xls_path, csv_path)


if __name__ == "__main__":
    main()
