SELECT COUNT(*) AS total_rows
FROM oil_gas_production;

SELECT MIN(reporting_year) AS first_year,
       MAX(reporting_year) AS last_year
FROM oil_gas_production;

SELECT COUNT(DISTINCT api_well_number) AS unique_wells
FROM oil_gas_production;


SELECT COUNT(DISTINCT company_name) AS companies
FROM oil_gas_production;

SELECT COUNT(DISTINCT production_field) AS fields
FROM oil_gas_production;

SELECT COUNT(DISTINCT county) AS counties
FROM oil_gas_production;

SELECT
    SUM(oil_produced_bbl) AS total_oil_bbl,
    SUM(gas_produced_mcf) AS total_gas_mcf,
    SUM(water_produced_bbl) AS total_water_bbl
FROM oil_gas_production;

SELECT
    reporting_year,
    SUM(oil_produced_bbl) AS oil_bbl,
    SUM(gas_produced_mcf) AS gas_mcf,
    SUM(water_produced_bbl) AS water_bbl
FROM oil_gas_production
GROUP BY reporting_year
ORDER BY reporting_year;
