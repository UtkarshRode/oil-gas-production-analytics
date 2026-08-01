SELECT
    production_field,
    SUM(oil_produced_bbl) AS total_oil_bbl,
    SUM(gas_produced_mcf) AS total_gas_mcf
FROM oil_gas_production
GROUP BY production_field
ORDER BY total_oil_bbl DESC
LIMIT 10;

SELECT
    company_name,
    SUM(oil_produced_bbl) AS total_oil_bbl,
    SUM(gas_produced_mcf) AS total_gas_mcf
FROM oil_gas_production
GROUP BY company_name
ORDER BY total_oil_bbl DESC
LIMIT 10;

SELECT
    company_name,
    SUM(oil_produced_bbl) AS total_oil_bbl,
    SUM(gas_produced_mcf) AS total_gas_mcf
FROM oil_gas_production
GROUP BY company_name
ORDER BY total_oil_bbl DESC
LIMIT 10;

