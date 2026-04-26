WITH secex AS (
    SELECT * FROM "lake"."main_staging"."stg_secex_exportacoes"
),






joined AS (
    SELECT
        CAST(month_year_number || '-01' AS DATE) AS date,
        value_usd_fob,
        liquid_weight_kg

        
        

    FROM secex

    
    
),

final AS (
    SELECT
        date,
        SUM(value_usd_fob)     AS total_value_usd_fob,
        SUM(liquid_weight_kg)  AS total_liquid_weight_kg
    FROM joined
    GROUP BY date
    ORDER BY date
)

SELECT * FROM final