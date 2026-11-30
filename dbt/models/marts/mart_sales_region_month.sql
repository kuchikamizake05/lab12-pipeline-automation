select d.ym, c.region, sum(f.total_amount) as revenue
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c using (customer_id)
join {{ ref('dim_date') }} d using (date_key)
group by d.ym, c.region
