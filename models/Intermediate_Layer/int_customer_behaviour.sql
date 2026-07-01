Select scd.ID,
scd.Marital_Status,
YEAR(CURRENT_DATE()) - scd.Year_Birth AS Age ,
scd.Kidhome,
scd.Teenhome,
sts.MntWines,
sts.MntFruits,
sts.MntMeatProducts,
sts.MntSweetProducts,
sts.MntGoldProds,
sts.NumDealsPurchases,
sts.NumWebPurchases,
sts.NumCatalogPurchases,
sts.NumStorePurchases,
sts.NumWebVisitsMonth
from {{ref("stg_customers_demo")}}scd
JOIN {{ref("stg_customers_seg")}}sts 
on scd.ID = sts.ID