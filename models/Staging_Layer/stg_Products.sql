SELECT
     Invoice,
     StockCode,
     Description
FROM {{ source('project_data', 'online_retail') }}