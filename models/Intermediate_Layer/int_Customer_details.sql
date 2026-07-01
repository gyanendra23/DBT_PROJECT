SELECT sc.ID , 
sc.Dt_Customer as Joining_Date,
sc.Recency,
YEAR(CURRENT_DATE()) - scd.Year_Birth AS Age,
scd.Marital_Status,
scd.Income,
(scd.Kidhome+scd.Teenhome)AS Total_Child 
FROM stg_customers_demo scd JOIN
stg_customers sc 
on scd.ID = sc.ID