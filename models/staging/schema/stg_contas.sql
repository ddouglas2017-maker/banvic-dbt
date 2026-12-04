{{config(materialized = 'view')}}

with contas AS (

select 
      cast(NUM_CONTA as int) as pk_conta
    , cast(COD_CLIENTE as int) as fk_cliente
    , cast(COD_AGENCIA as int) as fk_agencia
    , COD_COLABORADOR as fk_colaborador
    , cast(NUM_CONTA as int) as numero_conta
    , tipo_conta
    , cast(DATA_ABERTURA as timestamp) as ts_abertura_conta
    , cast(SALDO_TOTAL as numeric(32,2)) as saldo_total
    , cast(SALDO_DISPONIVEL as numeric(32,2)) as saldo_disponivel
    , cast( DATA_ULTIMO_LANCAMENTO as timestamp) as ts_ultimo_lancamento

from {{ source('erp', 'contas') }}

)

select * 
from contas

