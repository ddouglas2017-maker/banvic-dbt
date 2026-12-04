-- teste de valores, ou seja, valores agregados para identificar erros de valores monetário -- 

--  esses testes são chamados de testes singulares, pois ajudam a identificar diferenças qtd e r$ -- 

with
    soma_total_2018 as (

select 
      extract(year from data_transacao) as ano
    , sum(valor_transacao) as total

from {{ref('int_fato_transacoes')}}
group by 1)


select
     total
from soma_total_2018
where ano = '2018'
AND total NOT BETWEEN 822808.39 and 822808.49