with receita as (select count( distinct o.order_id) as qtade_pedidos ,round(sum(price),2)total_mes, month(order_purchase_timestamp) as mes, year(order_purchase_timestamp) as ano from order_items i join orders o on i.order_id = o.order_id  where order_status = 'delivered' group by month(order_purchase_timestamp),year(order_purchase_timestamp) 
order by year(order_purchase_timestamp), month(order_purchase_timestamp) 
)

select ano, mes, qtade_pedidos, total_mes, Lag(total_mes) over( order by ano,mes ) as valor_anterior,
round((total_mes - lag(total_mes) Over(order by ano,mes)) / lag(total_mes) over(order by ano,mes) * 100, 2) as crescimento_pct
from receita order by ano,mes;
