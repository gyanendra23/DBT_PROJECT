SELECT Education , Round(Avg(Income),2) AS Avg_Income
FROM {{ref("int_education_income")}}
GROUP BY Education