Select
  CASE
    WHEN Battery_or_Murder = 1 THEN 'ComboA_Battery_or_Murder'
    WHEN Battery_or_Murder_or_Rape = 1 And Battery_or_Murder = 0 THEN 'ComboB_Rape_Not_in_ComboA'
    WHEN Battery_or_Murder_or_Rape_or_Domestic_Battery = 1 AND Battery_or_Murder_or_Rape = 0 And Battery_or_Murder = 0 THEN 'ComboC_Domestic__Battery_Not_in_ComboAB'
    WHEN Batt_or_Murd_or_Rape_or_Dom_Batt_Or_CAC = 1 AND Battery_or_Murder_or_Rape_or_Domestic_Battery = 0 AND Battery_or_Murder_or_Rape = 0 And Battery_or_Murder = 0 THEN 'ComboD_CAC_Not_in_ComboABC'
    WHEN Batt_or_Murd_or_Rape_or_Dom_Batt_or_CAC_or_Arson = 1 AND Batt_or_Murd_or_Rape_or_Dom_Batt_Or_CAC = 0 AND Battery_or_Murder_or_Rape_or_Domestic_Battery = 0 AND Battery_or_Murder_or_Rape = 0 And Battery_or_Murder = 0 THEN 'ComboE_Arson_Not_in_ComboABCD'
    WHEN Batt_or_Murder_or_Rape_or_Dom_Batt_or_CAC_or_Arson_or_OWI = 1 AND Batt_or_Murd_or_Rape_or_Dom_Batt_or_CAC_or_Arson = 0 AND Batt_or_Murd_or_Rape_or_Dom_Batt_Or_CAC = 0 AND Battery_or_Murder_or_Rape_or_Domestic_Battery = 0 AND Battery_or_Murder_or_Rape = 0 And Battery_or_Murder = 0  THEN 'ComboF_OWI_Not_in_ComboABCDE'
    WHEN Batt_or_Murd_or_Rape_or_Dom_Batt_or_CAC_or_Arson_or_OWI_or_Armed = 1 AND Batt_or_Murder_or_Rape_or_Dom_Batt_or_CAC_or_Arson_or_OWI = 0 AND Batt_or_Murd_or_Rape_or_Dom_Batt_or_CAC_or_Arson = 0 AND Batt_or_Murd_or_Rape_or_Dom_Batt_Or_CAC = 0 AND Battery_or_Murder_or_Rape_or_Domestic_Battery = 0 AND Battery_or_Murder_or_Rape = 0 And Battery_or_Murder = 0 THEN 'ComboG_Armed_Not_in_ComboABCDEF'
	Else 'None_of_previous_combos'
  END AS CrimeType,

  CASE
    WHEN No_Bond = 'Bond' THEN 'With Bond'
    ELSE 'No Bond'
  END AS BondStatus,


Race,
  COUNT(*) AS InmateCount,

    CASE
    WHEN Race = 'W' THEN  COUNT(*) / (274786 + (47975- 37490))
    WHEN Race = 'B' THEN  COUNT(*) / 37490
	WHEN Race = 'H' THEN  COUNT(*) / 31514
	WHEN Race = 'A' THEN  COUNT(*) / 20331
  END AS Inmatecount_weighted_accounting_for_county_racial_demographics_one_end_of_range ,

	CASE
    WHEN Race = 'W' THEN  COUNT(*) / 274786
    WHEN Race = 'B' THEN  COUNT(*) / 47975
	WHEN Race = 'H' THEN  COUNT(*) / 31514
	WHEN Race = 'A' THEN  COUNT(*) / 20331
  END AS Inmatecount_weighted_accounting_for_county_racial_demographics_other_end_of_range

FROM allencountyinmatebigcategorymulticategorypull
Inner Join `allencountyinmategreatestbondtype` on `allencountyinmategreatestbondtype`.INMATEINFOLINK = allencountyinmatebigcategorymulticategorypull.INMATEINFOLINK AND `allencountyinmategreatestbondtype`.NAME = allencountyinmatebigcategorymulticategorypull.NAME
Inner Join `allencountyinmatebasicinfojson` on  `allencountyinmatebasicinfojson`.INMATEINFOLINK = allencountyinmatebigcategorymulticategorypull.INMATEINFOLINK AND `allencountyinmategreatestbondtype`.NAME = allencountyinmatebigcategorymulticategorypull.NAME

GROUP BY BondStatus, Race
ORDER BY BondStatus, Race;