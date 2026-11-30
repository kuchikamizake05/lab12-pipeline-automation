with sales as (
    select p.category, p.product_id, p.product_name, sum(f.total_amount) as revenue
    from {{ ref('fact_sales') }} f join {{ ref('dim_product') }} p using (product_id)
    group by p.category, p.product_id, p.product_name
)
select *, row_number() over (partition by category order by revenue desc, product_id) as product_rank
from sales
qualify product_rank <= 5
