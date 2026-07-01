SELECT
    ID,
    Dt_Customer,
    Recency
   
FROM {{ source('project_data', 'marketing_campaign') }}