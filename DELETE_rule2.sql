-- in JodelPosts Constraint löschen
ALTER TABLE JodelPosts
DROP CONSTRAINT fk_jp_kanal;

-- Constraint ohne Cascade neu anlegen
ALTER TABLE JodelPosts
ADD CONSTRAINT fk_jp_kanal
FOREIGN KEY (KanalID)
REFERENCES Kanal (KanalID);

-- in Student_Kanal Constraint löschen
ALTER TABLE Student_Kanal
DROP CONSTRAINT fk_sk_kanal;

-- Constraint ohne Cascade neu anlegen
ALTER TABLE Student_Kanal
ADD CONSTRAINT fk_sk_kanal
FOREIGN KEY (KanalID)
REFERENCES Kanal(KanalID);

DELETE FROM Kanal 
WHERE KanalID = 200;
