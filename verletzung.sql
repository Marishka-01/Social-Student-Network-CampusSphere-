--Primärschlüssel-Verletzung:
INSERT INTO Benutzer VALUES (1, 'studentX', 'pw', SYSDATE);
--Fremdschlüssel-Verletzung:
INSERT INTO Student VALUES (99, '99999999', 'Physik', 1, 10);