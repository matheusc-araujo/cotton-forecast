WITH source AS (
    SELECT *
    FROM read_csv_auto('../data/raw/imea/imea_algodao_raw.csv')
),

renamed AS (
    SELECT
        Indicador AS indicador,
        "Macrorregião" AS macrorregiao,
        Cidade AS cidade,
        TRY_CAST(Data AS DATE) AS data,
        CAST(Valor AS DECIMAL(38, 12)) AS valor, -- supports many decimal places
        Unidade AS unidade,
        Safra AS safra,
        Status AS status,
        "Estado Destino" AS estado_destino,
        "Cidade Destino" AS cidade_destino
    FROM source
    WHERE Indicador IN ('Preço de pluma disponível',
    'Preço de pluma paridade contrato de julho',
    'Preço do frete de pluma de algodão',
    'Comercialização de pluma de algodão',
    'Preço médio mensal de comercialização de pluma de algodão',
    'Colheita de algodão'
    )
)

SELECT * FROM renamed