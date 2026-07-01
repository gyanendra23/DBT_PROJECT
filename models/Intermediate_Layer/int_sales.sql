SELECT
    
    o.customer_id,
    oi.InvoiceDate,
    o.country,

    oi.Invoice,
   

    ABS(oi.quantity) AS Quantity,
    ABS(oi.price) AS Price ,

    ABS(oi.quantity) * ABS(oi.price) AS Revenue

FROM {{ ref('stg_orders') }} o

INNER JOIN {{ ref('stg_order_items') }} oi
    ON o.invoice= oi.invoice

