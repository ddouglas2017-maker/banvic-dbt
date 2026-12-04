{{config(materialized = 'view')}}

with transacoes AS (

select *
from {{ source('erp', 'transacoes') }}),

editado as (
select
      cast(COD_TRANSACAO as int) as pk_transacao
    , cast(NUM_CONTA as int) as fk_conta
    , cast(COD_TRANSACAO as int) as numero_transacao
    , cast (DATA_TRANSACAO as date) as data_transacao
    , cast (DATA_TRANSACAO as timestamp ) as ts_transacao
    , NOME_TRANSACAO as nome_transacao
    , case
        when cast(VALOR_TRANSACAO as float) > 0 then 'crédito'
        when cast(VALOR_TRANSACAO as float) < 0 then 'débito'
        else null
        end as tipo_transacao
    , cast(VALOR_TRANSACAO as numeric (28,2)) as valor_transacao

from transacoes)

select * 
from editado

