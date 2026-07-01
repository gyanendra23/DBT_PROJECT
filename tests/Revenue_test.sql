SELECT *
FROM {{ ref('int_sales') }}
WHERE abs(quantity) * abs(price) < 0