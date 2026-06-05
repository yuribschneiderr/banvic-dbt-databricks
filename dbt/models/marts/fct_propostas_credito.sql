with
    propostas as (
        select *
        from {{ ref('int_fato_propostas_credito') }}
    )

select *
from propostas
