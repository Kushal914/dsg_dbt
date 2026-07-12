select
    id as payment_id,
    order_id,
    payment_method,
    status,
    {{ cent_to_dollar('amount') }} as amount,
    created as created_at
from {{ source('stripe', 'payment') }}