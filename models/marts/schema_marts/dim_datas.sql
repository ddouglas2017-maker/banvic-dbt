{{config(materialized = 'table')}}


with datas as (
select *
from {{ ref('int_dimensao_data') }} )

select * 
from datas