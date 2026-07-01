Select sd.ID , 
sd.Marital_Status , 
sd.Education,
sc.Recency,
sd.Kidhome ,
sd.Teenhome
from {{ref('stg_customers_demo')}} sd
JOIN {{ref('stg_customers')}} sc 
on sd.ID = sc.ID