SELECT
   ID,
   MntWines,
   MntFruits,	
   MntMeatProducts,
   MntSweetProducts,
   MntGoldProds,	  
   NumDealsPurchases,	
   NumWebPurchases,	
   NumCatalogPurchases,	
   NumStorePurchases,	
   NumWebVisitsMonth
   
FROM {{ source('project_data', 'marketing_campaign') }}