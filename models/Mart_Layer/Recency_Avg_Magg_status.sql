SELECT Marital_Status , Round(Avg(Recency)) AS Avg_Days_Visit 
FROM {{ref("int_Customer_details")}}
GROUP BY Marital_Status