WITH source AS (
    SELECT *
    FROM read_csv_auto('../data/raw/secex/secex_algodao_raw.csv')
),

renamed AS (
    SELECT
        Ano                                    AS year,
        Mês                                    AS month_year,
        CAST(Ano AS VARCHAR) || '-' ||
            LPAD(CAST(
                CASE LEFT(TRIM(Mês), 3)
                    WHEN '01.' THEN 1
                    WHEN '02.' THEN 2
                    WHEN '03.' THEN 3
                    WHEN '04.' THEN 4
                    WHEN '05.' THEN 5
                    WHEN '06.' THEN 6
                    WHEN '07.' THEN 7
                    WHEN '08.' THEN 8
                    WHEN '09.' THEN 9
                    WHEN '10.' THEN 10
                    WHEN '11.' THEN 11
                    WHEN '12.' THEN 12
                END
            AS VARCHAR), 2, '0')              AS month_year_number,
        "Valor US$ FOB"                        AS value_usd_fob,
        "Quilograma Líquido"                   AS liquid_weight_kg
        
    FROM source
)

SELECT * FROM renamed
ORDER BY month_year_number