{{config(materialized = 'view')}}

with contas as (

select *
from {{ref("stg_contas")}} ),

selecionar_colunas as (
select * 
from contas )

select pk_conta
    , numero_conta
    , tipo_conta
    , ts_abertura_conta
from selecionar_colunas