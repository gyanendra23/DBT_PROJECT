SELECT country , Round(Sum(Revenue),2) AS Total_Revenue,Count(Distinct Invoice) AS Total_Orders,
Dense_Rank() over(order by Sum(Revenue) Desc ) AS Country_Rank
From {{ref("int_sales")}}
Group BY country