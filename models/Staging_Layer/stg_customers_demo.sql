SELECT
   ID,
   Year_Birth,
   Education,
   Marital_Status,
   Income,
   KIdhome,
   Teenhome
FROM {{ source('project_data', 'marketing_campaign') }}