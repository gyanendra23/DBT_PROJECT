SELECT *
FROM {{ ref('stg_customers_demo') }}
WHERE Income <= 0