WITH monthly_revenue AS (

    SELECT
        MONTH(InvoiceDate) AS Month,
        MONTHNAME(InvoiceDate) AS Month_Name,
        Round(SUM(Revenue),2) AS Total_Revenue
    FROM {{ ref('int_sales') }}
    GROUP BY
        MONTH(InvoiceDate),
        MONTHNAME(InvoiceDate)

)

SELECT
    Month,
    Month_Name,
    Total_Revenue,
    Round(SUM(Total_Revenue) OVER (
        ORDER BY Month , 2 )
    ) AS Running_Revenue
FROM monthly_revenue
ORDER BY Month;