import pandas as pd
import mysql.connector

df = pd.read_csv(
    "data/processed/oil_gas_cleaned.csv",
    low_memory=False
)

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="pqowie@019283",
    database="oil_gas_analytics",
    autocommit=False
)

cursor = conn.cursor()

columns = [
    "api_well_number",
    "county",
    "company_name",
    "api_hole_number",
    "sidetrack_code",
    "completion_code",
    "well_type_code",
    "production_field",
    "well_status_code",
    "well_name",
    "town",
    "producing_formation",
    "months_in_production",
    "gas_produced_mcf",
    "water_produced_bbl",
    "oil_produced_bbl",
    "reporting_year",
    "georeference",
    "total_hydrocarbon_bbl",
    "oil_production_per_month",
    "gas_production_per_month"
]

placeholders = ", ".join(["%s"] * len(columns))

query = f"""
INSERT INTO oil_gas_production ({", ".join(columns)})
VALUES ({placeholders})
"""

batch_size = 1000
total_inserted = 0

for start in range(0, len(df), batch_size):
    batch = df.iloc[start:start + batch_size]

    data = []

    for _, row in batch.iterrows():
        values = []

        for col in columns:
            value = row[col]
            values.append(None if pd.isna(value) else value)

        data.append(tuple(values))

    try:
        cursor.executemany(query, data)
        conn.commit()

        total_inserted += len(data)
        print(f"Inserted: {total_inserted}/{len(df)}")

    except Exception as e:
        conn.rollback()
        print("Error:", e)
        break

cursor.close()
conn.close()

print(f"Finished. Total inserted: {total_inserted}")