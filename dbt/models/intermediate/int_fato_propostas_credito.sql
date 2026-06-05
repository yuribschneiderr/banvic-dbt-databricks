with
    propostas as (
        select *
        from {{ ref('stg_erp__propostas_credito') }}
    )

    , selecionar_colunas as (
        select
            pk_proposta
            , fk_cliente
            , fk_colaborador
            , data_entrada_proposta
            , taxa_juros_mensal
            , valor_proposta
            , valor_financiamento
            , valor_entrada
            , valor_prestacao
            , quantidade_parcelas
            , carencia
            , status_proposta
        from propostas
    )

select *
from selecionar_colunas
