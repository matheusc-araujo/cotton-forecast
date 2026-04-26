import duckdb

con = duckdb.connect("data/lake.duckdb")

print("=== SECEX - Colunas e amostra ===")
df = con.execute("""
    SELECT * 
    FROM read_csv_auto('data/raw/secex/secex_algodao_raw.csv') 
    LIMIT 5
""").df()

print(df.columns.tolist())
print(df.head())
print(df.dtypes)

con.close()