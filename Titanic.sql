CREATE DATABASE titanic;

USE titanic;

DESCRIBE `titanic-dataset`;

SELECT *
FROM `titanic-dataset`;

SELECT 
    SUM(CASE
        WHEN PassengerId IS NULL THEN 1
        ELSE 0
    END) AS null_passengerid,
    SUM(CASE
        WHEN Survived IS NULL THEN 1
        ELSE 0
    END) AS null_survived,
    SUM(CASE
        WHEN Pclass IS NULL THEN 1
        ELSE 0
    END) AS null_pclass,
    SUM(CASE
        WHEN Name IS NULL THEN 1
        ELSE 0
    END) AS null_name,
    SUM(CASE
        WHEN Sex IS NULL THEN 1
        ELSE 0
    END) AS null_sex,
    SUM(CASE
        WHEN Age IS NULL THEN 1
        ELSE 0
    END) AS null_age,
    SUM(CASE
        WHEN SibSp IS NULL THEN 1
        ELSE 0
    END) AS null_sibsp,
    SUM(CASE
        WHEN Parch IS NULL THEN 1
        ELSE 0
    END) AS null_parch,
    SUM(CASE
        WHEN Ticket IS NULL THEN 1
        ELSE 0
    END) AS null_ticket,
    SUM(CASE
        WHEN Fare IS NULL THEN 1
        ELSE 0
    END) AS null_fare,
    SUM(CASE
        WHEN Cabin IS NULL THEN 1
        ELSE 0
    END) AS null_cabin,
    SUM(CASE
        WHEN Embarked IS NULL THEN 1
        ELSE 0
    END) AS null_embarked
FROM
    `titanic-dataset`;

-- COLUMN HEADERS CLEANING

ALTER TABLE `titanic-dataset`
CHANGE Survived IsSurvived INT;

ALTER TABLE `titanic-dataset`
CHANGE Pclass PassengerbyClass INT;

SELECT 
    Sex
FROM
    `titanic-dataset`;

UPDATE `titanic-dataset` 
SET 
    Sex = LOWER(Sex);

ALTER TABLE `titanic-dataset`
CHANGE Sex Gender text;

ALTER TABLE `titanic-dataset`
CHANGE SibSp SiblingSpouse int;

ALTER TABLE `titanic-dataset`
CHANGE Parch ParentChildren int;

ALTER TABLE `titanic-dataset`
CHANGE Ticket TicketNumber text;

SELECT 
    *
FROM
    `titanic-dataset`;

-- DATA CLEANING PROCESS
-- PassengerId

SELECT DISTINCT
    PassengerId
FROM
    `titanic-dataset`
WHERE
    PassengerId IS NOT NULL;

-- IsSurvived

SELECT 
    COUNT(*)
FROM
    `titanic-dataset`
WHERE
    IsSurvived NOT IN (0 , 1);

-- PassengerbyClass

SELECT DISTINCT
    PassengerbyClass
FROM
    `titanic-dataset`
WHERE
    PassengerbyClass NOT IN (1 , 2, 3);

-- Name

SELECT 
    COUNT(*)
FROM
    `titanic-dataset`
WHERE
    Name IS NULL OR Name = '';

UPDATE `titanic-dataset` 
SET 
    Name = TRIM(Name)
WHERE
    Name IS NOT NULL;

-- Gender

SELECT DISTINCT
    Gender
FROM
    `titanic-dataset`
WHERE
    Gender NOT IN ('male' , 'female');

-- DUPLICATES & NULL VALUES

SELECT 
    COUNT(*) AS DuplicateCount
FROM
    `titanic-dataset`
GROUP BY PassengerId
HAVING COUNT(*) > 1;

SELECT 
    COUNT(*)
FROM
    `titanic-dataset`
WHERE
    PassengerId IS NULL;

SELECT 
    *
FROM
    `titanic-dataset`;

-- EDA ANALYSIS

SELECT 
    COUNT(DISTINCT PassengerId) AS UniqueCount,
    COUNT(*) AS TotalCount
FROM
    `titanic-dataset`;

SELECT 
    IsSurvived, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY IsSurvived;

SELECT 
    PassengerbyClass, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY PassengerbyClass;

SELECT 
    SUBSTRING_INDEX(Name, ' ', - 1) AS Title, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY Title
ORDER BY Count DESC;

SELECT 
    Gender, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY Gender;

SELECT 
    MIN(Age) AS MinAge,
    MAX(Age) AS MaxAge,
    AVG(Age) AS AverageAge,
    COUNT(*) AS CountMissing
FROM
    `titanic-dataset`
WHERE
    Age IS NULL;

SELECT 
    SiblingSpouse, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY SiblingSpouse
ORDER BY SiblingSpouse;

SELECT 
    ParentChildren, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY ParentChildren
ORDER BY ParentChildren;

SELECT 
    SUBSTRING(TicketNumber, 1, 1) AS TicketPrefix,
    COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY TicketPrefix;

SELECT 
    MIN(Fare) AS `Min Fare`,
    ROUND(MAX(Fare), 2) AS `Max Fare`,
    ROUND(AVG(Fare), 3) AS `Average Fare`
FROM
    `titanic-dataset`;

SELECT 
    PassengerbyClass, ROUND(AVG(Fare), 4) AS AverageFare
FROM
    `titanic-dataset`
GROUP BY PassengerbyClass
HAVING AVG(Fare) > (SELECT 
        AVG(Fare)
    FROM
        `titanic-dataset`);

SELECT 
    PassengerbyClass, MAX(Fare) AS MaxFare
FROM
    `titanic-dataset`
GROUP BY PassengerbyClass
HAVING MAX(Fare) = (SELECT 
        MAX(Fare)
    FROM
        `titanic-dataset` AS T2
    WHERE
        T2.PassengerbyClass = `titanic-dataset`.PassengerbyClass);

SELECT 
    T1.Name,
    T1.Fare,
    T1.IsSurvived,
    T2.Name AS `Similar Passenger`
FROM
    `titanic-dataset` AS T1
        JOIN
    `titanic-dataset` AS T2 ON T1.Fare = T2.Fare
        AND T1.PassengerId != T2.PassengerId
WHERE
    T1.IsSurvived = T2.IsSurvived;

SELECT 
    COUNT(*) AS TotalCabins,
    COUNT(DISTINCT Cabin) AS UniqueCabins,
    COUNT(*) AS CountMissing
FROM
    `titanic-dataset`
WHERE
    Cabin IS NULL;
    
SELECT 
    Embarked, COUNT(*) AS Count
FROM
    `titanic-dataset`
GROUP BY Embarked;

SELECT 
    ROUND(Fare, 0) AS Fare
FROM
    `titanic-dataset`;

UPDATE `titanic-dataset` 
SET 
    Fare = ROUND(Fare, 0);

SELECT 
    Cabin
FROM
    `titanic-dataset`;

DELETE FROM `titanic-dataset` 
WHERE
    Cabin IS NULL;

UPDATE `titanic-dataset` 
SET 
    Cabin = NULL
WHERE
    Cabin = '';

SELECT 
    TicketNumber
FROM
    `titanic-dataset`;

ALTER TABLE `titanic-dataset`
Drop column TicketNumbers,
Drop column TicketText,
Drop column TicketTexts;

ALTER TABLE `titanic-dataset` 
ADD COLUMN TicketNumbers VARCHAR(20);

ALTER TABLE `titanic-dataset` 
ADD COLUMN TicketText VARCHAR(20);

UPDATE `titanic-dataset` 
SET 
    TicketNumbers = REGEXP_REPLACE(TicketNumber, '[^0-9]', ''),
    TicketText = REGEXP_REPLACE(TicketNumber, '[0-9]', '');

ALTER TABLE `titanic-dataset` 
ADD COLUMN TicketDetails VARCHAR(40);

UPDATE `titanic-dataset` 
SET 
    TicketDetails = CONCAT(TicketText, TicketNumbers);

ALTER TABLE `titanic-dataset`
Drop column TicketNumber,
Drop column TicketNumbers,
Drop column TicketText;

ALTER TABLE `titanic-dataset` 
MODIFY COLUMN TicketDetails VARCHAR(20) AFTER Name;

SELECT 
    Gender
FROM
    `titanic-dataset`;

UPDATE `titanic-dataset` 
SET 
    Gender = CONCAT(UPPER(SUBSTRING(Gender, 1, 1)),
            LOWER(SUBSTRING(Gender, 2)));

SELECT 
    Embarked
FROM
    `titanic-dataset`;

UPDATE `titanic-dataset` 
SET 
    Embarked = CASE
        WHEN Embarked = 'C' THEN 'Cherbourg'
        WHEN Embarked = 'Q' THEN 'Queenstown'
        WHEN Embarked = 'S' THEN 'Southampton'
        ELSE Embarked
    END;

SELECT 
    Name, Gender, Fare, Cabin, TicketDetails, Embarked 
FROM
    `titanic-dataset`;
    
    
    
    
