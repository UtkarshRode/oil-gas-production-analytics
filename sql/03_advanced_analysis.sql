-- 1. Year-over-year oil production change

WITH yearly AS (
    SELECT
        reporting_year,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY reporting_year
),
growth AS (
    SELECT
        reporting_year,
        oil_bbl,
        LAG(oil_bbl) OVER (ORDER BY reporting_year) AS previous_year
    FROM yearly
)
SELECT
    reporting_year,
    oil_bbl,
    previous_year,
    ROUND(
        ((oil_bbl - previous_year) / NULLIF(previous_year, 0)) * 100,
        2
    ) AS yoy_growth_pct
FROM growth
ORDER BY reporting_year;


-- 2. Top 3 fields in each year

WITH field_year AS (
    SELECT
        reporting_year,
        production_field,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY reporting_year, production_field
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY reporting_year
            ORDER BY oil_bbl DESC
        ) AS field_rank
    FROM field_year
)
SELECT
    reporting_year,
    production_field,
    oil_bbl,
    field_rank
FROM ranked
WHERE field_rank <= 3
ORDER BY reporting_year, field_rank;


-- 3. Top 3 companies in each year

WITH company_year AS (
    SELECT
        reporting_year,
        company_name,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY reporting_year, company_name
),
ranked AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY reporting_year
            ORDER BY oil_bbl DESC
        ) AS company_rank
    FROM company_year
)
SELECT
    reporting_year,
    company_name,
    oil_bbl,
    company_rank
FROM ranked
WHERE company_rank <= 3
ORDER BY reporting_year, company_rank;


-- 4. Highest-producing well for every year

WITH well_year AS (
    SELECT
        reporting_year,
        api_well_number,
        well_name,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY reporting_year, api_well_number, well_name
),
ranked AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY reporting_year
            ORDER BY oil_bbl DESC
        ) AS rn
    FROM well_year
)
SELECT
    reporting_year,
    api_well_number,
    well_name,
    oil_bbl
FROM ranked
WHERE rn = 1
ORDER BY reporting_year;


-- 5. Production concentration by company

WITH company AS (
    SELECT
        company_name,
        SUM(oil_produced_bbl) AS oil_bbl
    FROM oil_gas_production
    GROUP BY company_name
),
total AS (
    SELECT SUM(oil_bbl) AS total_oil
    FROM company
)
SELECT
    c.company_name,
    c.oil_bbl,
    ROUND((c.oil_bbl / NULLIF(t.total_oil, 0)) * 100, 2)
        AS production_share_pct
FROM company c
CROSS JOIN total t
ORDER BY c.oil_bbl DESC;