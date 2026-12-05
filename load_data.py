import sqlite3
from pathlib import Path
import pandas as pd


data_dir = Path("data")
conn = sqlite3.connect("olist.db")

for csv_file in data_dir.glob("*.csv"):
    table_name = csv_file.stem.replace("olist_", "").replace("_dataset", "")
    df = pd.read_csv(csv_file)
    df.to_sql(table_name, conn, if_exists="replace", index=False)
    print(f"Loaded: {table_name} ({len(df)} rows)")

conn.close()
print("Done! olist.db is ready.")
