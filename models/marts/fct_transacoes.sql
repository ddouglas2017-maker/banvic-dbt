{{config(materialized = 'table')}}

select *
from {{ ref('int_fato_transacoes') }}