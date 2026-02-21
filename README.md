# Social-Student-Network-CampusSphere
## Project Objectives:

The main objective of the CampusSphere project was to design and implement a fully normalized relational database for a social student network that combines academic organization features with social interaction functionality. The system integrates course management, enrollment, grading, communication channels, posts, comments, and peer interaction through the “Gruscheln” feature.

The project focused on developing a complete conceptual ER model and transforming it into a logical relational schema. Another major objective was to normalize the schema to Third Normal Form (3NF) and implement the database physically using Oracle SQL. Particular emphasis was placed on enforcing data integrity through primary keys, foreign keys, constraints, triggers, and sequences. The project also aimed to demonstrate referential integrity and deletion rules, integrate business logic at the database level, and critically evaluate an alternative AI-generated schema.



## Key Questions Answered:

The project addressed how a social student network can be properly modeled in a relational database system. It examined how academic and social features can coexist within a single normalized schema. It analyzed the correct implementation of specialization between Benutzer, Student, and Dozent. It clarified how many-to-many relationships should be resolved using junction tables and how weak entities such as Kommentar must be modeled. The recursive relationship between students through Gruscheln was also designed and implemented.

Additionally, the project explored how deletion rules such as ON DELETE CASCADE affect data consistency and how restrictive constraints change system behavior. It also demonstrated how auto-increment functionality can be implemented in Oracle using sequences and triggers. Finally, it verified whether the resulting schema satisfies the requirements of 1NF, 2NF, and 3NF.



## Dataset Description:

The dataset represents a structured university-based social environment. It includes users divided into students and lecturers, universities with unique domains, courses offered by lecturers, student enrollments including grades, and communication channels within each university.

The system also stores student posts within channels, comments as weak entities dependent on posts, and social interactions between students via Gruscheln. The dataset is relational and fully structured, with enforced referential integrity across all entities. It simulates realistic university operations combined with social networking functionality.



## Data Dictionary:

The entity UNIVERSITAET contains UniID as the primary key, as well as Name, Stadt, and WebDomain.

The entity BENUTZER contains UserID as the primary key, Login as a unique attribute, Passwort, Anmeldedatum, and UniID as a foreign key referencing UNIVERSITAET.

The entity STUDENT uses UserID as both primary and foreign key referencing BENUTZER. It includes Matrikelnummer as a unique attribute, Studienrichtung, and Semester.

The entity DOZENT uses UserID as both primary and foreign key referencing BENUTZER. It includes Personalnummer as a unique attribute, Titel, and Buero.

The entity LVA contains LVNr as primary key, Titel, ECTS, Typ, and DozentUserID as a foreign key.

The relation STUDENT_LVA has a composite primary key consisting of UserID and LVNr and stores the attribute Note.

The entity KANAL contains KanalID as primary key, Kanalname, Thema, Beschreibung, Anzahl_der_Mitglieder, and UniID as a foreign key.

The relation STUDENT_KANAL has a composite primary key consisting of UserID and KanalID.

The entity JODELPOST contains JodelID as primary key, Inhalt, Bewertung, Publikationszeit, UserID as foreign key, and KanalID as foreign key.

The weak entity KOMMENTAR uses a composite primary key consisting of JodelID and Laufnummer and includes Inhalt, Erstellzeit, and UserID as foreign key.

The relation GRUSCHELN has a composite primary key consisting of UserID1, UserID2, and Zeitstempel and represents recursive student interaction.



## Tools Used:

The implementation was completed using Oracle SQL and SQL Developer. The project used DDL and DML statements, sequences, triggers, views, ER modeling techniques, functional dependency analysis, and the 3NF synthesis algorithm.



## SQL Analysis and Queries:

The SQL implementation includes a complete DDL script with primary keys, foreign keys, unique constraints, and check constraints. Constraint violations were tested to demonstrate referential integrity. The behavior of ON DELETE CASCADE was analyzed and compared with restrictive foreign key behavior.

A sequence and trigger were implemented to simulate auto-increment functionality in Oracle. A business logic trigger was created to automatically maintain the member count of channels when students join or leave. A view combining student and university data was created to demonstrate query abstraction. Deletion rules were tested to verify cascading effects across dependent tables.


## Key Insights:

The project demonstrates that proper normalization prevents redundancy and ensures structural clarity. Separating university data into its own relation avoids transitive dependencies. Weak entities must strictly depend on their parent entity to preserve integrity. Recursive relationships require careful composite key design. The use of ON DELETE CASCADE simplifies maintenance but must be applied deliberately.

Implementing business logic at the database level increases consistency and reliability. The comparison with an AI-generated model showed that automated designs may be syntactically correct but conceptually weaker. A well-designed social platform database must prioritize flexible communication structures while maintaining academic integrity.
