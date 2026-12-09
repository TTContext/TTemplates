-- TFeature:mssql
CREATE SEQUENCE PersonsID
  AS int
  START WITH 1
  INCREMENT BY 1;

CREATE TABLE Persons(
  ID int NOT NULL,
  Firstname nvarchar(100) NOT NULL,
  Lastname nvarchar(100) NOT NULL,
  VersionID int NOT NULL,
  CONSTRAINT PK_Persons PRIMARY KEY CLUSTERED (ID ASC)
);
