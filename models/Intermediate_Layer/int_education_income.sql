SELECT Education , 
Income ,
Year_Birth,
Year_Birth_Category 
from (Select Education, Income , Year_Birth , case when Year_Birth <= 1940 then '1930 - 1940'
                  when Year_Birth <= 1950 then '1940 - 1950'
                  when Year_Birth <= 1960 then '1950 - 1960'
                  when Year_Birth <=1970 then  '1960 - 1970'
                  when Year_Birth <= 1980 then '1970 - 1980'
                  when Year_Birth <= 1990 then '1980 - 1990'
                  when Year_Birth <= 2000 then '1990 - 2000' 
                  end AS Year_Birth_Category
                  From
{{ ref('stg_customers_demo') }})t