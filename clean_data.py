import pandas as pd
import os

INPUT = "data/raw/oil_gas_production.csv"
OUTPUT = "data/processed/oil_gas_cleaned.csv"

df = pd.read_csv(INPUT, low_memory=False)

# Clean column names
df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(",", "", regex=False)
    .str.replace(" ", "_", regex=False)
)

# Clean numeric columns
numeric_cols = [
    "months_in_production",
    "gas_produced_mcf",
    "water_produced_bbl",
    "oil_produced_bbl"
]

for col in numeric_cols:
    df[col] = (
        df[col]
        .astype(str)
        .str.replace(",", "", regex=False)
        .str.strip()
        .replace({"": None, "nan": None, "NaN": None})
    )
    df[col] = pd.to_numeric(df[col], errors="coerce")

# Clean text columns
text_cols = df.select_dtypes(include="object").columns

for col in text_cols:
    df[col] = df[col].astype("string").str.strip()

# Convert year
df["reporting_year"] = pd.to_numeric(
    df["reporting_year"], errors="coerce"
).astype("Int64")

# Remove exact duplicates
df = df.drop_duplicates()

# Create useful derived columns
df["total_hydrocarbon_bbl"] = (
    df["oil_produced_bbl"].fillna(0)
)

df["oil_production_per_month"] = (
    df["oil_produced_bbl"] /
    df["months_in_production"].replace(0, pd.NA)
)

df["gas_production_per_month"] = (
    df["gas_produced_mcf"] /
    df["months_in_production"].replace(0, pd.NA)
)

# Save
os.makedirs("data/processed", exist_ok=True)
df.to_csv(OUTPUT, index=False)

print("Rows:", len(df))
print("Columns:", len(df.columns))
print("\nMissing values:")
print(df.isna().sum())

print("\nSaved:", OUTPUT)