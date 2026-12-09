-- TFeature:pg
CREATE SEQUENCE PersonsID START 1;

CREATE TABLE Persons(
  ID integer NOT NULL,
  Firstname varchar(100) NOT NULL,
  Lastname varchar(100) NOT NULL,
  VersionID integer NOT NULL,
  PRIMARY KEY (ID)
);
