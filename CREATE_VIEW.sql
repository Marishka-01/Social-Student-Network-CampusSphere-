CREATE VIEW vw_student_universitaet AS
SELECT
    s.UserID,
    s.Matrikelnummer,
    s.Studienrichtung,
    s.Semester,
    u.Name AS Universitaetsname,
    u.Stadt
FROM Student s
JOIN Universitaet u
ON s.UniID = u.UniID;


SELECT *
FROM vw_student_universitaet
WHERE Semester > 3;