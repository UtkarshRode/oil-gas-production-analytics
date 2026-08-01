-- 1. Year-over-year oil growth

WITH yearly AS (
    SELECT
        reporting_year,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY reporting_year
)
SELECT
    reporting_year,
    ROUND(oil_bbl, 0) AS oil_bbl,
    ROUND(
        100 * (
            oil_bbl - LAG(oil_bbl) OVER (ORDER BY reporting_year)
        ) / NULLIF(
            LAG(oil_bbl) OVER (ORDER BY reporting_year), 0
        ),
        2
    ) AS yoy_growth_pct
FROM yearly
ORDER BY reporting_year;


-- 2. Top 10 fields and contribution %

WITH fields AS (
    SELECT
        production_field,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY production_field
),
total AS (
    SELECT SUM(oil_bbl) AS total_oil
    FROM fields
)
SELECT
    production_field,
    ROUND(oil_bbl, 0) AS oil_bbl,
    ROUND(100 * oil_bbl / total_oil, 2) AS contribution_pct
FROM fields
CROSS JOIN total
ORDER BY oil_bbl DESC
LIMIT 10;


-- 3. Top 5 companies and contribution %

WITH companies AS (
    SELECT
        company_name,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY company_name
),
total AS (
    SELECT SUM(oil_bbl) AS total_oil
    FROM companies
)
SELECT
    company_name,
    ROUND(oil_bbl, 0) AS oil_bbl,
    ROUND(100 * oil_bbl / total_oil, 2) AS contribution_pct
FROM companies
CROSS JOIN total
ORDER BY oil_bbl DESC
LIMIT 5;


-- 4. Top producing formations and contribution %

WITH formations AS (
    SELECT
        producing_formation,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY producing_formation
),
total AS (
    SELECT SUM(oil_bbl) AS total_oil
    FROM formations
)
SELECT
    producing_formation,
    ROUND(oil_bbl, 0) AS oil_bbl,
    ROUND(100 * oil_bbl / total_oil, 2) AS contribution_pct
FROM formations
CROSS JOIN total
ORDER BY oil_bbl DESC
LIMIT 10;


-- 5. Oil production per well by year

SELECT
    reporting_year,
    COUNT(DISTINCT api_well_number) AS wells,
    ROUND(SUM(oil_produced_bbl), 0) AS oil_bbl,
    ROUND(
        SUM(oil_produced_bbl) /
        NULLIF(COUNT(DISTINCT api_well_number), 0),
        2
    ) AS oil_per_well
FROM oil_gas_production
GROUP BY reporting_year
ORDER BY reporting_year;