SELECT Round(SUM(Revenue),2) AS Total_Revenue
FROM {{ref("int_sales")}}