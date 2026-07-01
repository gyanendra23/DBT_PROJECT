SELECT
    "Customer ID" AS customer_id,
    Country,
    Invoice
FROM {{ source('project_data', 'online_retail') }}