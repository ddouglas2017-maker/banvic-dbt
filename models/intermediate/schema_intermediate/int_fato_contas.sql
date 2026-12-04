{{config(materialized = 'view')}}

with contas as (

select *
from {{ref("stg_contas")}} ),

selecionar_colunas as (
select * 
from contas )

select pk_conta
    , fk_cliente
    , fk_agencia
    , fk_colaborador
    , saldo_total
    , saldo_disponivel
    , ts_ultimo_lancamento
from selecionar_colunas