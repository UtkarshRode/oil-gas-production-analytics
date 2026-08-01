import pandas as pd
import mysql.connector
import os

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="pqowie@019283",
    database="oil_gas_analytics"
)

queries = {
    "yearly_production": """
        SELECT
            reporting_year,
            SUM(oil_produced_bbl) AS oil_bbl,
            SUM(gas_produced_mcf) AS gas_mcf,
            SUM(water_produced_bbl) AS water_bbl,
            COUNT(DISTINCT api_well_number) AS active_wells
        FROM oil_gas_production
        GROUP BY reporting_year
        ORDER BY reporting_year
    """,

    "field_production": """
        SELECT
            production_field,
            SUM(oil_produced_bbl) AS oil_bbl,
            SUM(gas_produced_mcf) AS gas_mcf,
            COUNT(DISTINCT api_well_number) AS wells
        FROM oil_gas_production
        GROUP BY production_field
        ORDER BY oil_bbl DESC
    """,

    "company_production": """
        SELECT
            company_name,
            SUM(oil_produced_bbl) AS oil_bbl,
            SUM(gas_produced_mcf) AS gas_mcf,
            COUNT(DISTINCT api_well_number) AS wells
        FROM oil_gas_production
        GROUP BY company_name
        ORDER BY oil_bbl DESC
    """,

    "county_production": """
        SELECT
            county,
            SUM(oil_produced_bbl) AS oil_bbl,
            SUM(gas_produced_mcf) AS gas_mcf,
            COUNT(DISTINCT api_well_number) AS wells
        FROM oil_gas_production
        GROUP BY county
        ORDER BY oil_bbl DESC
    """,

    "formation_production": """
        SELECT
            producing_formation,
            SUM(oil_produced_bbl) AS oil_bbl,
            SUM(gas_produced_mcf) AS gas_mcf
        FROM oil_gas_production
        GROUP BY producing_formation
        ORDER BY oil_bbl DESC
    """
}

os.makedirs("data/processed/powerbi", exist_ok=True)

for name, query in queries.items():
    df = pd.read_sql(query, conn)
    path = f"data/processed/powerbi/{name}.csv"
    df.to_csv(path, index=False)
    print(f"Saved: {path}")

conn.close()