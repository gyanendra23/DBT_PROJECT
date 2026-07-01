SELECT
     "Customer ID" AS customer_id,
     Invoice,
     InvoiceDate,
     Quantity,
     Price
FROM {{ source('project_data', 'online_retail') }}