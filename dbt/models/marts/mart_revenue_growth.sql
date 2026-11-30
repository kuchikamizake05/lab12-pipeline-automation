with monthly as (
    select ym, sum(revenue) as revenue from {{ ref('mart_monthly_revenue') }} group by ym
), prior as (
    select *, lag(revenue) over (order by ym) as previous_revenue from monthly
)
select *, 100.0 * (revenue - previous_revenue) / nullif(previous_revenue,0) as growth_pct from prior
