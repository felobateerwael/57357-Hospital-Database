-- Query 1: Retrieves all the test type names
SELECT *
FROM testtype;

-- Query 2: Retrieves the number of patients grouped by their cancer stage and provides how many patients are at each stage of cancer.
SELECT CancerStage, COUNT(*) AS PatientCount 
FROM Patient 
GROUP BY CancerStage;

-- Query 3: Retrieves all Department ID's and their locations
SELECT * 
FROM department;

-- Query 4: Retrieves the patients Emergency contact’s name and phone number
SELECT ContactName AS 'Emergency Contact Name', ContactPhone AS 'Emergency Contact Phone'
FROM patient;

-- Query 5: Retrieves all Donors who contain blood type A+, First, last name, amount of blood donated, and donation date
SELECT Fname, Lname, d.BloodVolume, d. BDonationDate, DonorSSN
FROM person p, donor d
WHERE d.DonorSSN=p.SSN AND d.BloodType = "A+";



-- Query 6: Retrieves the list of patients and test types they made
SELECT P.FName, P.LName, TR.TestName 
FROM Patient PT 
JOIN Test_Result TR ON PT.PatientSSN = TR.PatientSSN 
JOIN Person P ON PT.PatientSSN = P.SSN;


-- Query 7: Selects TestName and Result for patients who are treated by the doctor with DoctorSSN = '901-23-4561'.
SELECT t.TestName, t.Result
FROM test_result t
WHERE t.PatientSSN IN (
SELECT rt.PatientSSN
FROM receives_treatment rt
WHERE rt.DoctorSSN= '901-23-4561'
);

-- Query 8 Retrieves the TreatmentID and side effects of cancer treatments received by patients assigned to room 102
SELECT ct.TreatmentID, ct.SideEffects
FROM cancer_treatment ct
WHERE ct.TreatmentID IN (
    SELECT rt.TreatmentID
    FROM receives_treatment rt
    WHERE rt.PatientSSN IN (
        SELECT p.PatientSSN
        FROM patient p
        JOIN room r ON r.RoomId = p.PatientRoomID
        WHERE r.RoomId = '102'
    )
);

-- Query 9: Retrieves the treatment IDs and side effects of cancer treatments received by patients with blood type AB-
SELECT ct.TreatmentID, ct.SideEffects
FROM cancer_treatment ct
WHERE ct.TreatmentID IN (
    SELECT rt.TreatmentID
    FROM receives_treatment rt
    WHERE rt.PatientSSN IN (
        SELECT p.PatientSSN
        FROM patient p
        WHERE p.BloodType = 'AB-'
    )
);

-- Query 10: Retrieves the first and last names of nurses working the night shift
SELECT Person.FName, Person.LName 
FROM Person 
INNER JOIN Staff ON SSN = StaffSSN 
INNER JOIN Nurse ON NurseSSN = Staff.StaffSSN 
WHERE Shift = 'Night';

-- Query 11: Retrieves First and last names of staff who have a Phd
SELECT Fname, Lname, sq.Qualifications 
FROM Person p
INNER JOIN Staff s ON s.StaffSSN = p.SSN
INNER JOIN staff_qualifications sq ON s.StaffSSN = sq.StaffSSN
WHERE sq.Qualifications LIKE '%Phd%';

-- Query 12: Retrieves the first name, last name, and blood donation date of donors who donated blood in the year 2023.
SELECT p.FName, p.LName, d.BDonationDate
FROM Person p
JOIN Donor d ON p.SSN = d.DonorSSN
WHERE YEAR(d.BDonationDate) = 2023;


-- Query 13: Retrieves the first name, last name, contact name, and contact phone number of patients whose Emergency contact phone starts with is Etisalat "011".
SELECT p.Fname, p.Lname, pa.ContactName, pa.ContactPhone
FROM Person p
JOIN Patient pa ON p.SSN = pa.PatientSSN
WHERE pa.ContactPhone LIKE '011%';

-- Query 14: selects the emergency contacts name and phone number for patients who will stay in the hospital for 10-15 Days.
SELECT p.ContactName,p.ContactPhone, LengthOfStay
FROM patient p 
where p.LengthOfStay between 10 and 15
ORDER BY LengthOfStay DESC;

-- Query 15: Retrieves First, last name of the doctors who treat more than one patient
SELECT DISTINCT p.Fname, p.Lname
FROM Person p 
INNER JOIN Doctor d ON p.SSN = d.DoctorSSN
INNER JOIN Receives_Treatment ON d.DoctorSSN = Receives_Treatment.DoctorSSN
GROUP BY d.DoctorSSN
HAVING COUNT(DISTINCT Receives_Treatment.PatientSSN) > 1;

-- Query 16: Retrieves the first name, last name, of doctors were involved in successful surgeries.
SELECT p.FName, p.LName
FROM Person p
JOIN Doctor d ON p.SSN = d.DoctorSSN
JOIN Receives_Treatment rt ON d.DoctorSSN = rt.DoctorSSN
JOIN Cancer_Treatment ct ON rt.TreatmentID = ct.TreatmentID
JOIN Surgery s ON ct.TreatmentID = s.TreatmentID
WHERE s.Outcome = "Successful";

-- Query 17 Retrieves names of donors who donated through InstaPay
SELECT DISTINCT p.FName, p.LName
FROM Person p
JOIN Donor ON DonorSSN = SSN
WHERE PaymentMethod = 'InstaPay';

-- Query 18 Retrieves names of donors who donated more than 5000 
SELECT DISTINCT P.FName, P.LName 
FROM Donor D 
JOIN Person P ON D.DonorSSN = P.SSN 
WHERE D.MoneyAmount > 5000;

-- Query 19: Retrieves nurses who are assigned to patients with cancer stage  3
SELECT DISTINCT P.FName, P.LName 
FROM Nurse N 
JOIN  `cares_ for` CF ON N.NurseSSN = CF.NurseSSN 
JOIN Patient PT ON CF.PatientSSN = PT.PatientSSN 
JOIN Person P ON N.NurseSSN = P.SSN 
WHERE PT.CancerStage = 'Stage 3';

-- Query 20: Retrieves the names of donors who donated blood on or after 2023
SELECT FName, BDonationDate 
FROM Donor 
JOIN Person ON Donor.DonorSSN = Person.SSN 
WHERE BDonationDate >= '2023-01-01';

-- Query 21: selects the distinct payment methods used by donors, excluding any NULL values.
SELECT DISTINCT PaymentMethod 
FROM Donor
WHERE PaymentMethod IS NOT NULL;