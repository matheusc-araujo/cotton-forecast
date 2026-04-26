WITH secex AS (
    SELECT * FROM {{ ref('stg_secex_exportacoes') }}
),

{# quando tiver novas fontes, adicione CTEs aqui #}
{# imea AS ( #}
{#     SELECT * FROM ref('stg_imea_safra') #}
{# ), #}

joined AS (
    SELECT
        CAST(month_year_number || '-01' AS DATE) AS date,
        value_usd_fob,
        liquid_weight_kg

        {# , i.safra_estimada #}
        {# , u.demanda_china #}

    FROM secex

    {# LEFT JOIN imea i USING (month_year_number) #}
    {# LEFT JOIN usda u USING (month_year_number) #}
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