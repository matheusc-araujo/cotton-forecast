import duckdb

con = duckdb.connect("../data/lake.duckdb")

# camadas do pipeline
con.execute("CREATE SCHEMA IF NOT EXISTS raw")           # dado bruto
con.execute("CREATE SCHEMA IF NOT EXISTS staging")       # limpeza
con.execute("CREATE SCHEMA IF NOT EXISTS marts")         # pronto pro modelo

con.close()
print("Lake inicializado.")