CREATE TABLE allencountyinmateindexanduniquekeyfieldsjson (
  `INDEX` INT,
  `INMATEINFOLINK` VARCHAR(255),
  `NAME` VARCHAR(255),
  PRIMARY KEY (`INMATEINFOLINK`, `NAME`)
);

CREATE TABLE allencountyinmatebasicinfojson (
  `INDEX` INT,
  `INMATEINFOLINK` VARCHAR(255),
  `NAME` VARCHAR(255),
  `SUFFIX` VARCHAR(255),
  `AGE` INT,
  `GENDER` VARCHAR(255),
  `RACE` VARCHAR(255),
  `HEIGHT_FEET_INTEGER` INT,
  `HEIGHT_INCHES_MORE_THAN_FEET_INTEGER` INT,
  `WEIGHT` INT,
  `HAIR_COLOR` VARCHAR(255),
  `EYE_COLOR` VARCHAR(255),
  `BOOKING_DATE_Formatted` DATETIME,
  PRIMARY KEY (`INMATEINFOLINK`, `NAME`),
  FOREIGN KEY (`INMATEINFOLINK`, `NAME`)
    REFERENCES allencountyinmateindexanduniquekeyfieldsjson(`INMATEINFOLINK`, `NAME`)
);

CREATE TABLE allencountyinmatebigcategory (
  `INMATEINFOLINK` VARCHAR(255),
  `NAME` VARCHAR(255),
  `Battery` INT,
  `Murder` INT,
  `Operating_While_Intoxicated` INT,
  `Armed_No_Murder_Battery` INT,
  `Arson` INT,
  `Battery_Non_Domestic` INT,
  `Crimes_Against_Children` INT,
  `Child_Non_Support` INT,
  `Domestic_Battery` INT,
  `Rape` INT,
  `Federal_Inmate` INT,
  `Hold_For_Other_Jurisdiction` INT,
  PRIMARY KEY (`INMATEINFOLINK`, `NAME`),
  FOREIGN KEY (`INMATEINFOLINK`, `NAME`)
    REFERENCES allencountyinmateindexanduniquekeyfieldsjson(`INMATEINFOLINK`, `NAME`)
);

CREATE TABLE allencountyinmategreatestbondamountsjson (
  `INMATEINFOLINK` VARCHAR(255),
  `NAME` VARCHAR(255),
  `GreatestBONDAMOUNT` BIGINT,
  PRIMARY KEY (`INMATEINFOLINK`, `NAME`),
  FOREIGN KEY (`INMATEINFOLINK`, `NAME`)
    REFERENCES allencountyinmateindexanduniquekeyfieldsjson(`INMATEINFOLINK`, `NAME`)
);

CREATE TABLE allencountyinmategreatestbondtype (
  `INMATEINFOLINK` VARCHAR(255),
  `NAME` VARCHAR(255),
  `No_Bond` VARCHAR(255),
  PRIMARY KEY (`INMATEINFOLINK`, `NAME`),
  FOREIGN KEY (`INMATEINFOLINK`, `NAME`)
    REFERENCES allencountyinmateindexanduniquekeyfieldsjson(`INMATEINFOLINK`, `NAME`)
);




