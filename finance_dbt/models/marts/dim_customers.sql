with order_stats as (select customer_id,
                            min(order_date) as first_order_date,
                            max(order_date) as most_recent_order_date,
                            count(*)        as number_of_orders,
                            sum(case when status = 'completed' then amount else 0 end)
                                            as total_lifetime_value
                     from {{ ref('fct_orders') }}
                     group by customer_id)

select customers.customer_id,
       customers.first_name,
       customers.last_name,
       customers.signup_date,
       order_stats.first_order_date,
       order_stats.most_recent_order_date,
       coalesce(order_stats.number_of_orders, 0)     as number_of_orders,
       coalesce(order_stats.total_lifetime_value, 0) as total_lifetime_value
from {{ ref('stg_customers') }} as customers
    left join order_stats
on customers.customer_id = order_stats.customer_id
