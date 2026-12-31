select id                        as customer_id,
       first_name,
       last_name,
       email,
       cast(signup_date as date) as signup_date
from {{ source('raw', 'raw_customers') }}
