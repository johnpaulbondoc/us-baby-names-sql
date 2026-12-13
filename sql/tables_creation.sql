-- Table Creation and Data Import using DBeaver's Import Data --
CREATE TABLE regions (
	State CHAR(2) PRIMARY KEY NOT NULL,
	Region VARCHAR(20) NOT NULL
);

CREATE TABLE baby_names (
	State CHAR(2) NOT NULL,
	Gender CHAR(1) NOT NULL,
	Year INT NOT NULL,
	Name VARCHAR (25) NOT NULL,
	Births INT NOT NULL,
	FOREIGN KEY (State) REFERENCES regions (State)
);