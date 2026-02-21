--Benutzer
INSERT INTO Benutzer
VALUES (1, 'hermine1', 'pw1', TO_DATE('2023-02-14', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (2, 'harry2', 'pw2', TO_DATE('2022-09-01', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (3, 'ron3', 'pw3', TO_DATE('2021-11-20', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (4, 'snape', 'pw4', TO_DATE('2019-01-10', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (5, 'mcgonagal', 'pw5', TO_DATE('2020-03-05', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (6, 'boehm', 'pw6', TO_DATE('2024-06-18', 'YYYY-MM-DD'));

INSERT INTO Benutzer
VALUES (7, 'anna7', 'pw7', TO_DATE('2022-12-30', 'YYYY-MM-DD'));
COMMIT;

-- Universitaet
INSERT INTO Universitaet
VALUES (10, 'Universitaet Wien', 'Wien', 'univie.ac.at');

INSERT INTO Universitaet
VALUES (101, 'Hogwartsly', 'London', 'Hogwartsly.com');
COMMIT;


--Student
INSERT INTO Student
VALUES (1, 'M0000001', 'ravenclaw', 6, 101);

INSERT INTO Student
VALUES (2, 'M0000002', 'ravenclaw', 6, 101);

INSERT INTO Student
VALUES (3, 'M0000003', 'ravenclaw', 6, 101);

INSERT INTO Student
VALUES (7, 'M0000007', 'Informatik', 3, 10);
COMMIT;

-- Dozent
INSERT INTO Dozent
VALUES (4, 'P000000004', 'Dr', 'r 33', 101);

INSERT INTO Dozent
VALUES (5, 'P000000005', 'Dr', 'r 50', 101);

INSERT INTO Dozent
VALUES (6, 'P000000006', 'Dr', 'pc 3', 10);
COMMIT;


-- lva
INSERT INTO LVA
VALUES (11, 'potions', 8, 'VU', 4);

INSERT INTO LVA
VALUES (12, 'DBS', 6, 'VO', 6);
COMMIT;

-- Kanal
INSERT INTO Kanal
VALUES (200, 'DBS Fans', 'Datenbanken', 'A channel for database enthusiasts', 15, 10);

INSERT INTO Kanal
VALUES (300, 'Hogwartsly Community', 'Magic and School Life', 'All things Hogwartsly', 50, 101);
COMMIT;


-- STUDENT_LVA
INSERT INTO STUDENT_LVA
VALUES (1, 11, 1.2);

INSERT INTO STUDENT_LVA
VALUES (2, 11, 3.6);

INSERT INTO STUDENT_LVA
VALUES (3, 11, 3.9);

INSERT INTO STUDENT_LVA
VALUES (7, 12, 2);
COMMIT;

-- STUDENT_KANAL
INSERT INTO STUDENT_KANAL
VALUES (1, 300);

INSERT INTO STUDENT_KANAL
VALUES (2, 300);

INSERT INTO STUDENT_KANAL
VALUES (3, 300);

INSERT INTO STUDENT_KANAL
VALUES (7, 200);
commit;

-- JodelPosts
INSERT INTO JodelPosts
VALUES (1001, TO_TIMESTAMP('2026-01-19 14:30:00', 'YYYY-MM-DD HH24:MI:SS'), 5, 'Ich liebe die neue Zaubertrank-Vorlesung!', 1, 300);
COMMIT;

-- KOMMENTAR
INSERT INTO KOMMENTAR
VALUES (1001, 1, 'Klar, weil stundenlang Kräuter zerhacken und seltsame Tränke anrühren ja genau mein Traum ist.', TO_TIMESTAMP('2026-01-19 14:32:00', 'YYYY-MM-DD HH24:MI:SS'), 3);
COMMIT;


-- GRUSCHELN
INSERT INTO GRUSCHELN
VALUES (1, 3, TO_TIMESTAMP('2026-01-19 14:41:00', 'YYYY-MM-DD HH24:MI:SS'));

COMMIT;
