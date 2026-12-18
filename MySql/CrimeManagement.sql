CREATE TABLE Crime (
    CrimeID INT PRIMARY KEY, 
    IncidentType VARCHAR(255), 
    IncidentDate DATE, 
    Location VARCHAR(255),     
    Description TEXT,     
    Status VARCHAR(20) ); 

 CREATE TABLE Victim (     
    VictimID INT PRIMARY KEY,     
    CrimeID INT,     
    Name VARCHAR(255),     
    ContactInfo VARCHAR(255),     
    Injuries VARCHAR(255),     
    FOREIGN KEY (CrimeID) REFERENCES Crime(CrimeID) ); 

CREATE TABLE Suspect (     
    SuspectID INT PRIMARY KEY,     
    CrimeID INT,     
    Name VARCHAR(255),     
    Description TEXT,    
    CriminalHistory TEXT,     
    FOREIGN KEY (CrimeID) REFERENCES Crime(CrimeID) ); 

INSERT INTO Crime (
    CrimeID, IncidentType, IncidentDate, Location, Description, Status) VALUES     
    (1, 'Robbery', '2023-09-15', '123 Main St, Cityville', 'Armed robbery at a convenience store', 'Open'),     
    (2, 'Homicide', '2023-09-20', '456 Elm St, Townsville', 'Investigation into a murder case', 'Under Investigation'),     
    (3, 'Theft', '2023-09-10', '789 Oak St, Villagetown', 'Shoplifting incident at a mall', 'Closed'); 


INSERT INTO Victim (
    VictimID, CrimeID, Name, ContactInfo, Injuries) VALUES     
    (1, 1, 'John Doe', 'johndoe@example.com', 'Minor injuries'),     
    (2, 2, 'Jane Smith', 'janesmith@example.com', 'Deceased'), 
    (3, 3, 'Alice Johnson', 'alicejohnson@example.com', 'None'); 

INSERT INTO Suspect (
    SuspectID, CrimeID, Name, Description, CriminalHistory) 
    VALUES (1, 1, 'Robber 1', 'Armed and masked robber', 'Previous robbery convictions'), 
    (2, 2, 'Unknown', 'Investigation ongoing', NULL),
    (3, 3, 'Suspect 1', 'Shoplifting suspect', 'Prior shoplifting arrests'); 

-- Select all open incidents.
SELECT *
FROM Crime
WHERE Status = 'Open';

-- Find the total number of incidents
SELECT COUNT(*) AS Total_Incidents FROM Crime;

-- List all unique incident types
SELECT DISTINCT IncidentType FROM Crime;

-- Retrieve incidents that occurred between '2023-09-01' and '2023-09-10'
SELECT *
FROM Crime
WHERE IncidentDate
BETWEEN '2023-09-01' AND '2023-09-10';

-- Alter both table by adding age column
ALTER TABLE Victim
ADD Age INT;

ALTER TABLE Suspect
ADD Age INT;

UPDATE Victim
SET Age = CASE
    WHEN VictimID = 1 THEN 30
    WHEN VictimID = 2 THEN 35
    WHEN VictimID = 3 THEN 25
END;

UPDATE Suspect
SET Age = CASE
    WHEN SuspectID = 1 THEN 28
    WHEN SuspectID = 2 THEN 40
    WHEN SuspectID = 3 THEN 32
END;


SELECT * FROM Victim;
SELECT * FROM Suspect;

-- List persons involved in incidents in descending order of age.
SELECT Name, Age
FROM Victim
UNION ALL
SELECT Name, Age
FROM Suspect
ORDER BY Age DESC;

-- Find the average age of persons involved in incidents.
SELECT AVG(Age) AS Average_Age
FROM (
    SELECT Age FROM Victim
    UNION ALL
    SELECT Age FROM Suspect
) AS Persons;


-- List incident types and their counts, only for open cases.
SELECT IncidentType,
       COUNT(*) AS Total_Count
FROM Crime
WHERE Status = 'Open'
GROUP BY IncidentType;

-- Find persons with names containing 'Doe'.
SELECT Name
FROM Victim
WHERE Name LIKE '%Doe%'
UNION
SELECT Name
FROM Suspect
WHERE Name LIKE '%Doe%';


-- Retrieve the names of persons involved in open cases and closed cases.
SELECT v.Name, c.Status
FROM Victim v
JOIN Crime c
ON v.CrimeID = c.CrimeID
WHERE c.Status IN ('Open', 'Closed')
UNION ALL
SELECT s.Name, c.Status
FROM Suspect s
JOIN Crime c
ON s.CrimeID = c.CrimeID
WHERE c.Status IN ('Open', 'Closed');


-- List incident types where there are persons aged 30 or 35 involved.
SELECT DISTINCT c.IncidentType
FROM Crime c
JOIN Victim v
ON c.CrimeID = v.CrimeID
WHERE v.Age IN (30, 35)
UNION
SELECT DISTINCT c.IncidentType
FROM Crime c
JOIN Suspect s
ON c.CrimeID = s.CrimeID
WHERE s.Age IN (30, 35);


-- Find persons involved in incidents of the same type as 'Robbery'.
SELECT Name
FROM Victim
WHERE CrimeID IN (
    SELECT CrimeID
    FROM Crime
    WHERE IncidentType = 'Robbery'
)
UNION
SELECT Name
FROM Suspect
WHERE CrimeID IN (
    SELECT CrimeID
    FROM Crime
    WHERE IncidentType = 'Robbery'
);

-- List incident types with more than one open case.
SELECT Name
FROM Victim
WHERE CrimeID IN (
    SELECT CrimeID
    FROM Crime
    WHERE IncidentType = 'Robbery'
)
UNION
SELECT Name
FROM Suspect
WHERE CrimeID IN (
    SELECT CrimeID
    FROM Crime
    WHERE IncidentType = 'Robbery'
);

-- List all incidents with suspects whose names also appear as victims in other incidents.

SELECT DISTINCT
       c.CrimeID,
       c.IncidentType,
       s.Name AS Suspect_Name
FROM Crime c
JOIN Suspect s
ON c.CrimeID = s.CrimeID
JOIN Victim v
ON s.Name = v.Name
AND s.CrimeID <> v.CrimeID;

-- Retrieve all incidents along with victim and suspect details.
SELECT
    c.CrimeID,
    c.IncidentType,
    c.IncidentDate,
    c.Status,
    v.Name AS Victim_Name,
    v.Injuries,
    s.Name AS Suspect_Name,
    s.CriminalHistory
FROM Crime c
LEFT JOIN Victim v
ON c.CrimeID = v.CrimeID
LEFT JOIN Suspect s
ON c.CrimeID = s.CrimeID;

-- Find incidents where the suspect is older than any victim.

SELECT DISTINCT
       c.CrimeID,
       c.IncidentType,
       s.Name AS Suspect_Name,
       s.Age AS Suspect_Age
FROM Crime c
JOIN Suspect s
ON c.CrimeID = s.CrimeID
WHERE EXISTS (
    SELECT 1
    FROM Victim v
    WHERE v.CrimeID = c.CrimeID
    AND s.Age > v.Age
);

-- The original Suspect table has only one CrimeID per suspect. 
-- We need a separate table to connect one suspect to multiple incidents.

CREATE TABLE SuspectCrime (
    SuspectID INT,
    CrimeID INT,
    PRIMARY KEY (SuspectID, CrimeID),
    FOREIGN KEY (SuspectID) REFERENCES Suspect(SuspectID),
    FOREIGN KEY (CrimeID) REFERENCES Crime(CrimeID)
);

INSERT INTO SuspectCrime VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 3);


-- Find suspects involved in multiple incidents
SELECT s.SuspectID, s.Name, COUNT(sc.CrimeID) AS Total_Incidents
FROM Suspect s
JOIN SuspectCrime sc ON s.SuspectID = sc.SuspectID
GROUP BY s.SuspectID, s.Name
HAVING COUNT(sc.CrimeID) > 1;

-- List incidents with no suspects involved
SELECT c.*
FROM Crime c
LEFT JOIN Suspect s ON c.CrimeID = s.CrimeID
WHERE s.SuspectID IS NULL;

-- Add CaseID to Crime table
ALTER TABLE Crime
ADD CaseID INT;

UPDATE Crime
SET CaseID = 100
WHERE CrimeID IN (1, 2);

UPDATE Crime
SET CaseID = 200
WHERE CrimeID = 3;


-- Find cases with at least one Homicide and all other incidents as Robbery
SELECT CaseID
FROM Crime
GROUP BY CaseID
HAVING SUM(CASE
    WHEN IncidentType = 'Homicide' THEN 1
    ELSE 0
END) >= 1
AND SUM(CASE
    WHEN IncidentType NOT IN ('Homicide', 'Robbery') THEN 1
    ELSE 0
END) = 0;

-- Display all incidents and suspects, or 'No Suspect'
SELECT c.CrimeID, c.IncidentType,
       IFNULL(s.Name, 'No Suspect') AS Suspect_Name
FROM Crime c
LEFT JOIN Suspect s ON c.CrimeID = s.CrimeID;

-- Find suspects involved in Robbery or Assault incidents
SELECT s.SuspectID, s.Name, c.IncidentType
FROM Suspect s
JOIN Crime c ON s.CrimeID = c.CrimeID
WHERE c.IncidentType IN ('Robbery', 'Assault');

