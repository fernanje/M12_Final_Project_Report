SELECT *, CASE 
		WHEN `Battery` + `Battery_Non_Domestic` + `Murder` >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder
       
		, Case 
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape`  >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape
       
	    , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery`  >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery
       
       , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children`  >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery_Or_Crimes_Against_Children
       
              , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children` +  `Arson` >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery_or_Crimes_Against_Children_or_Arson
       
                     , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children` +  `Arson` + `Operating_While_Intoxicated` >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery_or_Crimes_Against_Children_or_Arson_or_OWI
       
                            , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children` +  `Arson` + `Operating_While_Intoxicated` + `Armed_No_Murder_Battery` >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery_or_Crimes_Against_Children_or_Arson_or_OWI_or_Armed
       
                             , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children` +  `Arson` + `Operating_While_Intoxicated` + `Armed_No_Murder_Battery` + `Child_Non_Support` >=  1 
		THEN 1
		ELSE 0
       END AS Battery_or_Murder_or_Rape_or_Domestic_Battery_or_Crimes_Against_Children_or_Arson_or_OWI_or_Armed

       
                                    , Case
        WHEN `Battery` + `Battery_Non_Domestic` + `Murder` + `Rape` + `Domestic_Battery` + `Crimes_Against_Children` +  `Arson` + `Operating_While_Intoxicated` + `Armed_No_Murder_Battery` + `Child_Non_Support`  >=  0
		THEN 1
		ELSE 0
       END AS Total_inmates
       
 FROM sakila.allencountyinmatebigcategory;
