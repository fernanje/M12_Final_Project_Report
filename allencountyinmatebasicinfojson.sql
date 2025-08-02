Select `INDEX`, `INMATEINFOLINK`, `NAME`,`SUFFIX`,`AGE`,`GENDER`,`RACE`,`HEIGHT_FEET_INTEGER`,`HEIGHT_INCHES_MORE_THAN_FEET_INTEGER`,`WEIGHT`,`HAIR_COLOR`,`EYE_COLOR`,`BOOKING_DATE_FORMATTED`
From (
SELECT *, Greatest(CAST(`BOND_AMT_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_2_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_3_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_4_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_5_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_6_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_7_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_8_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_9_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_10_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_11_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_12_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_13_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_14_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_15_Formatted` AS DECIMAL(10,2)),
CAST(`BOND_AMT_16_Formatted` AS DECIMAL(10,2))
) AS GreatestBONDAMOUNT,
CASE
           WHEN `BOND_TYPE` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_2` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_3` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_4` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_5` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_6` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_7` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_8` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_9` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_10` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_11` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_12` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_13` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_14` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_15` = 'NO BOND' Then 'NO BOND'
           WHEN `BOND_TYPE_16` = 'NO BOND' Then 'NO BOND'
           ELSE 'Bond'
       END AS No_Bond
 FROM sakila.allencountyinmateencodedjsonoutput ) as sub;

