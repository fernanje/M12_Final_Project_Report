SELECT *, CASE
           WHEN `Battery` = 0
           AND `Murder` = 0
           AND `Operating_While_Intoxicated` = 0
           AND `Armed_No_Murder_Battery` = 0
           AND `Arson`= 0
           AND `Battery_Non_Domestic` = 0
           AND `Crimes_Against_Children` = 0
           AND `Child_Non_Support` = 0
           AND `Domestic_Battery` = 0
           AND `Rape` = 0
           THEN 1
           ELSE 0
       END AS Other

 FROM sakila.allencountyinmatebigcategory;