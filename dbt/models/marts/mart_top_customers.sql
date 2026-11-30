select c.customer_id, c.customer_name, sum(f.total_amount) as total_spending,
       dense_rank() over (order by sum(f.total_amount) desc) as spending_rank
from {{ ref('fact_sales') }} f join {{ ref('dim_customer') }} c using (customer_id)
group by c.customer_id,c.customer_name
