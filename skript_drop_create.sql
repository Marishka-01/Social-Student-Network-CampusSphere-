 --DDL-Skript
DROP TABLE Gruscheln CASCADE CONSTRAINTS;
DROP TABLE Kommentar CASCADE CONSTRAINTS;
DROP TABLE JodelPosts CASCADE CONSTRAINTS;
DROP TABLE Student_Kanal CASCADE CONSTRAINTS;
DROP TABLE Student_LVA CASCADE CONSTRAINTS;

DROP TABLE LVA CASCADE CONSTRAINTS;
DROP TABLE Kanal CASCADE CONSTRAINTS;

DROP TABLE Student CASCADE CONSTRAINTS;
DROP TABLE Dozent CASCADE CONSTRAINTS;

DROP TABLE Benutzer CASCADE CONSTRAINTS;
DROP TABLE Universitaet CASCADE CONSTRAINTS;


CREATE TABLE Benutzer (
	UserID INTEGER,
	Login VARCHAR2(150) NOT NULL,
	Passwort VARCHAR2(100) NOT NULL,
	Anmeldedatum DATE NOT NULL,

	CONSTRAINT pk_benutzer 
		PRIMARY KEY (UserID),
	CONSTRAINT uq_benutzer_login 
		UNIQUE (Login)
);

CREATE TABLE Universitaet (
	UniID INTEGER, 
	Name VARCHAR2(100) NOT NULL, 
	Stadt VARCHAR2(100), 
	WebDomain VARCHAR2(150),

	CONSTRAINT pk_universitaet
		PRIMARY KEY (UniID)
);

	CREATE TABLE Student (
	UserID INTEGER, 
	Matrikelnummer CHAR(8) UNIQUE, 
	Studienrichtung VARCHAR2 (100),
	Semester SMALLINT, 
	UniID INTEGER NOT NULL,

	CONSTRAINT pk_student 
		PRIMARY KEY (UserID),
	CONSTRAINT fk_student_benutzer 
		FOREIGN KEY (UserID)
		REFERENCES Benutzer (UserID)
		ON DELETE CASCADE,
	CONSTRAINT fk_student_uni
		FOREIGN KEY (UniID)
		REFERENCES Universitaet (UniID)
		ON DELETE CASCADE
);

CREATE TABLE Dozent (
	UserID INTEGER, 
	Personalnummer CHAR (10) UNIQUE, 
	Titel VARCHAR2 (50), 
	Buero VARCHAR2 (30), 
	UniID INTEGER NOT NULL,
		
	CONSTRAINT pk_dozent
		PRIMARY KEY (UserID),
	CONSTRAINT fk_dozent_benutzer
		FOREIGN KEY (UserID)
		REFERENCES Benutzer (UserID)
		ON DELETE CASCADE,
	CONSTRAINT fk_dozent_uni
		FOREIGN KEY (UniID)
		REFERENCES Universitaet (UniID)
		ON DELETE CASCADE
);

CREATE TABLE LVA (
	LVNr INTEGER, 
	Titel VARCHAR2(150), 
	ECTS INTEGER
	CHECK (ECTS >= 0), 
	Typ VARCHAR2 (50), 
	UserID INTEGER NOT NULL,

	CONSTRAINT pk_lva
		PRIMARY KEY (LVNr),
	CONSTRAINT fk_lva_dozent
		FOREIGN KEY (UserID)
		REFERENCES Dozent (UserID)
		ON DELETE CASCADE
);

CREATE TABLE Kanal (
	KanalID INTEGER, 
	Kanalname VARCHAR2(100), 
	Thema VARCHAR2(100), 
	Beschreibung VARCHAR2(300), 
	Anzahl_der_Mitglieder INTEGER, 
	UniID INTEGER NOT NULL,

	CONSTRAINT pk_kanal 
		PRIMARY KEY (KanalID),
	CONSTRAINT fk_kanal_Uni
		FOREIGN KEY (UniID)
		REFERENCES Universitaet (UniID)
		ON DELETE CASCADE
);

CREATE TABLE Student_LVA (
	UserID INTEGER, 
	LVNr INTEGER, 
	Note REAL,

	CONSTRAINT pk_student_lva 
		PRIMARY KEY (UserID, LVNr),
	CONSTRAINT fk_sl_student
		FOREIGN KEY (UserID)
		REFERENCES Student (UserID)
		ON DELETE CASCADE,
	CONSTRAINT fk_sl_lva
		FOREIGN KEY (LVNr)
		REFERENCES LVA (LVNr)
		ON DELETE CASCADE
);

CREATE TABLE Student_Kanal (
	UserID INTEGER, 
	KanalID INTEGER,

	CONSTRAINT pk_student_kanal
		PRIMARY KEY (UserID, KanalID),
	CONSTRAINT fk_sk_student
		FOREIGN KEY (UserID)
		REFERENCES Student (UserID)
		ON DELETE CASCADE,
	CONSTRAINT fk_sk_kanal
		FOREIGN KEY (KanalID)
		REFERENCES Kanal(KanalID)
		ON DELETE CASCADE
);

CREATE TABLE JodelPosts (
	JodelID INTEGER, 
	Zeit_der_Publikation TIMESTAMP
	DEFAULT CURRENT_TIMESTAMP, 
	Bewertung SMALLINT, 
	Inhalt VARCHAR2(500), 
	UserID INTEGER NOT NULL, 
	KanalID INTEGER NOT NULL,

	CONSTRAINT pk_jodelposts 
		PRIMARY KEY (JodelID),
	CONSTRAINT fk_jp_student 
		FOREIGN KEY (UserID)
		REFERENCES Student (UserID)
		ON DELETE CASCADE,
	CONSTRAINT fk_jp_kanal 
		FOREIGN KEY (KanalID)
		REFERENCES Kanal (KanalID)
		ON DELETE CASCADE
); 

CREATE TABLE Kommentar (
	JodelID    INTEGER,
	Laufnummer INTEGER,
	Inhalt_des_Kommentares VARCHAR2(400),
	Erstellzeit TIMESTAMP
	DEFAULT CURRENT_TIMESTAMP,
	UserID     INTEGER NOT NULL,

	CONSTRAINT pk_kommentar 
		PRIMARY KEY (JodelID, Laufnummer),
	CONSTRAINT fk_kom_jodel 
		FOREIGN KEY (JodelID)
		REFERENCES JodelPosts (JodelID)
		ON DELETE CASCADE,
	CONSTRAINT fk_kom_student 
		FOREIGN KEY (UserID)
		REFERENCES Student (UserID)
		ON DELETE CASCADE
);

CREATE TABLE Gruscheln (
    	UserID_1 INTEGER,
    	UserID_2 INTEGER,
    	Zeitpunkt TIMESTAMP,

    	CONSTRAINT pk_gruscheln 
			PRIMARY KEY (UserID_1, UserID_2, Zeitpunkt),
    	CONSTRAINT fk_gr1 
			FOREIGN KEY (UserID_1)
        	REFERENCES Student (UserID)
			ON DELETE CASCADE,
    	CONSTRAINT fk_gr2 
			FOREIGN KEY (UserID_2)
        	REFERENCES Student (UserID)
			ON DELETE CASCADE
);
