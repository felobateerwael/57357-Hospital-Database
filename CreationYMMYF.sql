-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema 1final
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema 1final
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `1final` DEFAULT CHARACTER SET utf8 ;
USE `1final` ;

-- -----------------------------------------------------
-- Table `1final`.`Person`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Person` ;

CREATE TABLE IF NOT EXISTS `1final`.`Person` (
  `SSN` VARCHAR(11) NOT NULL,
  `Fname` VARCHAR(15) NOT NULL,
  `Lname` VARCHAR(15) NOT NULL,
  `Bdate` DATE NULL,
  `Address` VARCHAR(45) NULL,
  `Gender` CHAR NULL,
  `Phone` VARCHAR(45) NULL,
  PRIMARY KEY (`SSN`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Room`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Room` ;

CREATE TABLE IF NOT EXISTS `1final`.`Room` (
  `RoomId` INT NOT NULL,
  `Capacity` VARCHAR(45) NULL,
  PRIMARY KEY (`RoomId`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Patient`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Patient` ;

CREATE TABLE IF NOT EXISTS `1final`.`Patient` (
  `PatientSSN` VARCHAR(11) NOT NULL,
  `BloodType` VARCHAR(45) NULL,
  `ContactName` VARCHAR(45) NULL,
  `ContactPhone` VARCHAR(45) NULL,
  `CancerStage` VARCHAR(45) NULL,
  `PatientRoomID` INT NOT NULL,
  `LengthOfStay` INT NULL,
  `Allergies` VARCHAR(45) NULL,
  PRIMARY KEY (`PatientSSN`),
  INDEX `fk_Patient_Room1_idx` (`PatientRoomID` ASC),
  CONSTRAINT `fk_table1_person`
    FOREIGN KEY (`PatientSSN`)
    REFERENCES `1final`.`Person` (`SSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Patient_Room1`
    FOREIGN KEY (`PatientRoomID`)
    REFERENCES `1final`.`Room` (`RoomId`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Department`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Department` ;

CREATE TABLE IF NOT EXISTS `1final`.`Department` (
  `DeptID` VARCHAR(45) NOT NULL,
  `Location` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`DeptID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Staff`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Staff` ;

CREATE TABLE IF NOT EXISTS `1final`.`Staff` (
  `StaffSSN` VARCHAR(11) NOT NULL,
  `Specialization` VARCHAR(45) NULL,
  `Shift` VARCHAR(45) NULL,
  `DeptID` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`StaffSSN`),
  INDEX `fk_Staff_Department1_idx` (`DeptID` ASC),
  CONSTRAINT `fk_staff_person1`
    FOREIGN KEY (`StaffSSN`)
    REFERENCES `1final`.`Person` (`SSN`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_Staff_Department1`
    FOREIGN KEY (`DeptID`)
    REFERENCES `1final`.`Department` (`DeptID`)
    ON DELETE CASCADE
    ON UPDATE CASCADE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Doctor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Doctor` ;

CREATE TABLE IF NOT EXISTS `1final`.`Doctor` (
  `DoctorSSN` VARCHAR(11) NOT NULL,
  PRIMARY KEY (`DoctorSSN`),
  CONSTRAINT `fk_doctor_staff1`
    FOREIGN KEY (`DoctorSSN`)
    REFERENCES `1final`.`Staff` (`StaffSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Nurse`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Nurse` ;

CREATE TABLE IF NOT EXISTS `1final`.`Nurse` (
  `NurseSSN` VARCHAR(11) NOT NULL,
  PRIMARY KEY (`NurseSSN`),
  CONSTRAINT `fk_nurse_staff1`
    FOREIGN KEY (`NurseSSN`)
    REFERENCES `1final`.`Staff` (`StaffSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Cares_ For`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Cares_ For` ;

CREATE TABLE IF NOT EXISTS `1final`.`Cares_ For` (
  `PatientSSN` VARCHAR(11) NOT NULL,
  `NurseSSN` VARCHAR(11) NOT NULL,
  PRIMARY KEY (`PatientSSN`, `NurseSSN`),
  INDEX `fk_nurse_has_Patient_Patient1_idx` (`PatientSSN` ASC),
  INDEX `fk_nurse_has_Patient_nurse1_idx` (`NurseSSN` ASC),
  CONSTRAINT `fk_nurse_has_Patient_nurse1`
    FOREIGN KEY (`NurseSSN`)
    REFERENCES `1final`.`Nurse` (`NurseSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_nurse_has_Patient_Patient1`
    FOREIGN KEY (`PatientSSN`)
    REFERENCES `1final`.`Patient` (`PatientSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Staff_Qualifications`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Staff_Qualifications` ;

CREATE TABLE IF NOT EXISTS `1final`.`Staff_Qualifications` (
  `Qualifications` VARCHAR(100) NOT NULL,
  `StaffSSN` VARCHAR(11) NOT NULL,
  PRIMARY KEY (`Qualifications`, `StaffSSN`),
  INDEX `fk_Staff_Qualifications_Staff1_idx` (`StaffSSN` ASC),
  CONSTRAINT `fk_Staff_Qualifications_Staff1`
    FOREIGN KEY (`StaffSSN`)
    REFERENCES `1final`.`Staff` (`StaffSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Cancer_Treatment`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Cancer_Treatment` ;

CREATE TABLE IF NOT EXISTS `1final`.`Cancer_Treatment` (
  `TreatmentID` VARCHAR(45) NOT NULL,
  `SideEffects` VARCHAR(45) NULL,
  PRIMARY KEY (`TreatmentID`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Pharmacy`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Pharmacy` ;

CREATE TABLE IF NOT EXISTS `1final`.`Pharmacy` (
  `DeptID` VARCHAR(45) NOT NULL,
  `Stock` INT NULL,
  PRIMARY KEY (`DeptID`),
  CONSTRAINT `fk_Pharmacy_Department1`
    FOREIGN KEY (`DeptID`)
    REFERENCES `1final`.`Department` (`DeptID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Medicine`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Medicine` ;

CREATE TABLE IF NOT EXISTS `1final`.`Medicine` (
  `MedicineID` VARCHAR(15) NOT NULL,
  `Dosage` VARCHAR(45) NULL,
  `Type` VARCHAR(45) NULL,
  `PharmacyID` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`MedicineID`),
  INDEX `fk_Medicine_Pharmacy1_idx` (`PharmacyID` ASC),
  CONSTRAINT `fk_Medicine_Cancer_Treatment1`
    FOREIGN KEY (`MedicineID`)
    REFERENCES `1final`.`Cancer_Treatment` (`TreatmentID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Medicine_Pharmacy1`
    FOREIGN KEY (`PharmacyID`)
    REFERENCES `1final`.`Pharmacy` (`DeptID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Raditiontherapy`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Raditiontherapy` ;

CREATE TABLE IF NOT EXISTS `1final`.`Raditiontherapy` (
  `TreatmentID` VARCHAR(45) NOT NULL,
  `Sessions` VARCHAR(45) NULL,
  `Dosage` VARCHAR(45) NULL,
  PRIMARY KEY (`TreatmentID`),
  CONSTRAINT `fk_table2_Cancer_Treatment1`
    FOREIGN KEY (`TreatmentID`)
    REFERENCES `1final`.`Cancer_Treatment` (`TreatmentID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Surgery`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Surgery` ;

CREATE TABLE IF NOT EXISTS `1final`.`Surgery` (
  `TreatmentID` VARCHAR(45) NOT NULL,
  `Procedure` VARCHAR(45) NOT NULL,
  `Outcome` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`TreatmentID`),
  CONSTRAINT `fk_table3_Cancer_Treatment1`
    FOREIGN KEY (`TreatmentID`)
    REFERENCES `1final`.`Cancer_Treatment` (`TreatmentID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Receives_Treatment`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Receives_Treatment` ;

CREATE TABLE IF NOT EXISTS `1final`.`Receives_Treatment` (
  `DoctorSSN` VARCHAR(11) NOT NULL,
  `PatientSSN` VARCHAR(11) NOT NULL,
  `TreatmentID` VARCHAR(45) NOT NULL,
  `Date` DATE NULL,
  `Status` VARCHAR(45) NULL,
  INDEX `fk_Receives_Treatment_Patient1_idx` (`PatientSSN` ASC) ,
  INDEX `fk_Receives_Treatment_Cancer_Treatment1_idx` (`TreatmentID` ASC) ,
  PRIMARY KEY (`TreatmentID`, `PatientSSN`, `DoctorSSN`),
  CONSTRAINT `fk_Receives_Treatment_Doctor1`
    FOREIGN KEY (`DoctorSSN`)
    REFERENCES `1final`.`Doctor` (`DoctorSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Receives_Treatment_Patient1`
    FOREIGN KEY (`PatientSSN`)
    REFERENCES `1final`.`Patient` (`PatientSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Receives_Treatment_Cancer_Treatment1`
    FOREIGN KEY (`TreatmentID`)
    REFERENCES `1final`.`Cancer_Treatment` (`TreatmentID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`BloodDonations`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`BloodDonations` ;

CREATE TABLE IF NOT EXISTS `1final`.`BloodDonations` (
  `BloodBankID` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`BloodBankID`),
  CONSTRAINT `fk_BloodDonations_Department1`
    FOREIGN KEY (`BloodBankID`)
    REFERENCES `1final`.`Department` (`DeptID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`MoneyDonations`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`MoneyDonations` ;

CREATE TABLE IF NOT EXISTS `1final`.`MoneyDonations` (
  `MoneyDeptID` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`MoneyDeptID`),
  CONSTRAINT `fk_MoneyDonations_Department1`
    FOREIGN KEY (`MoneyDeptID`)
    REFERENCES `1final`.`Department` (`DeptID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Donor`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Donor` ;

CREATE TABLE IF NOT EXISTS `1final`.`Donor` (
  `BloodVolume` VARCHAR(45) NULL,
  `BloodType` VARCHAR(45) NULL,
  `BDonationDate` VARCHAR(45) NULL,
  `MoneyAmount` VARCHAR(45) NULL,
  `PaymentMethod` VARCHAR(45) NULL,
  `MDonationDate` VARCHAR(45) NULL,
  `DonorSSN` VARCHAR(11) NOT NULL,
  `BloodBankID` VARCHAR(45) NULL,
  `MoneyDeptID` VARCHAR(45) NULL,
  PRIMARY KEY (`DonorSSN`),
  INDEX `fk_Donor_BloodDonations1_idx` (`BloodBankID` ASC) ,
  INDEX `fk_Donor_MoneyDonations1_idx` (`MoneyDeptID` ASC) ,
  CONSTRAINT `fk_Donor_Person1`
    FOREIGN KEY (`DonorSSN`)
    REFERENCES `1final`.`Person` (`SSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Donor_BloodDonations1`
    FOREIGN KEY (`BloodBankID`)
    REFERENCES `1final`.`BloodDonations` (`BloodBankID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Donor_MoneyDonations1`
    FOREIGN KEY (`MoneyDeptID`)
    REFERENCES `1final`.`MoneyDonations` (`MoneyDeptID`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`TestType`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`TestType` ;

CREATE TABLE IF NOT EXISTS `1final`.`TestType` (
  `TestName` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`TestName`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `1final`.`Test_Result`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `1final`.`Test_Result` ;

CREATE TABLE IF NOT EXISTS `1final`.`Test_Result` (
  `PatientSSN` VARCHAR(11) NOT NULL,
  `TestName` VARCHAR(45) NOT NULL,
  `Result` VARCHAR(45) NULL,
  `Date` DATE NULL,
  PRIMARY KEY (`TestName`, `PatientSSN`),
  INDEX `fk_TestType_has_Patient_Patient1_idx` (`PatientSSN` ASC) ,
  INDEX `fk_TestType_has_Patient_TestType1_idx` (`TestName` ASC) ,
  CONSTRAINT `fk_TestType_has_Patient_TestType1`
    FOREIGN KEY (`TestName`)
    REFERENCES `1final`.`TestType` (`TestName`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_TestType_has_Patient_Patient1`
    FOREIGN KEY (`PatientSSN`)
    REFERENCES `1final`.`Patient` (`PatientSSN`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Data for table `1final`.`Person`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('123-45-6789', 'Ahmed', 'Hassan', '2015-03-22', '15 Tahrir Street', 'M', '012-135-2323');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-56-7890', 'Fatima', 'Mohamed', '2013-07-15', '22 Salah Salem Road', 'F', '012-245-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-67-8901', 'Omar', 'Abdel-Rahman', '2016-11-30 ', '7 Port Said Avenue', 'M', '015-166-2360');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-78-9012', 'Laila', 'Ibrahim', '2011-05-18', '43 Mansoura Street', 'F', '012-345-6783');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-89-0123', 'Mohamed', 'Ali', '2014-09-05 ', '12 Heliopolis Road', 'M', '015-385-7723');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-90-1234', 'Yasmin', 'Mahmoud', '2017-02-14 ', '56 Zamalek Street', 'F', '011-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-01-2345', 'Kareem', 'Mansour', '2012-06-25 ', '18 Suez Road', 'M', '012-885-2990');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-12-3456', 'Nadia', 'Sayed', '2018-10-03 ', '33 Giza Street', 'F', '010-335-6749');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-23-4567', 'Hassan', 'ElSherif', '2015-12-09 ', '64 Aswan Avenue', 'M', '015-239-0188');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-34-5678', 'Amira', 'Khalil', '2013-08-22 ', '9 Luxor Street', 'F', '015-212-678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-45-6789', 'Zaki', 'Abdallah', '2016-04-17', '27 Hurghada Road', 'M', '015-549-0166');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-56-7890', 'Rania', 'Farouk', '2011-01-30', '41 Tanta Street', 'F', '011-345-5785');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-67-8901', 'Ibrahim', 'Abdel-Aziz', '2014-07-11', '76 Ismailia Road', 'M', '010-325-6745');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-78-9012', 'Maha', 'ElSayed', '2017-11-26', '52 Shubra Street', 'F', '010-343-3858');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-89-0123', 'Tarek', 'Mohamed', '2012-03-05', '19 Asyut Avenue', 'M', '010-455-6549');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-90-1234', 'Salma', 'ElBanna', '2018-06-19', '36 Minya Street', 'F', '011-345-5790');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-01-2345', 'Khaled', 'Saber', '2015-09-14 ', '68 Benha Road', 'M', '010-325-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-12-3456', 'Dalia', 'Hassan', '2013-05-07', '45 Damanhur Street', 'F', '010-125-9023');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-23-4567', 'Mostafa', 'ElSayed', '2016-12-22', '82 Qena Avenue', 'M', '012-729-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-34-5678', 'Eman', 'Abdel-Hamid', '2011-08-05', '11 Marsa Matruh Road', 'F', '015-105-2775');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-45-5789', 'Ali', 'ElFarouk', '2014-10-30', '59 Rosetta Street', 'M', '012-239-0166');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-56-7890', 'Noha', 'Mohamed', '2017-02-14', '24 Beni Suef Avenue', 'F', '015-125-9902');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-67-8901', 'Sherif', 'Hassan', '2012-06-09', '47 Zagazig Street', 'M', '012-239-0232');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-78-9012', 'Rana', 'Abdallah', '2018-11-25', '73 Sohag Road', 'F', '012-185-2322');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-89-0123', 'Essam', 'ElSherif', '2015-03-18', '16 Kafr El Sheikh Street', 'M', '015-239-0166');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-90-1234', 'Hala', 'Mahmoud', '2013-07-22', '39 Damietta Avenue', 'F', '011-902-2745');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-01-2345', 'Yasser', 'Ibrahim', '2016-09-05', '61 New Cairo Road', 'M', '012-239-0766');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-12-3456', 'Amal', 'ElBanna', '2011-05-30', '28 Maadi Street', 'F', '010-156-3775');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-23-4567', 'Mohamed', 'Abdel-Rahman', '2014-12-11', '54 Dokki Road', 'M', '011-279-0776');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-34-5678', 'Samar', 'Hassan', '2017-06-27', '37 Nasr City', 'F', '012-185-2322');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-45-6789', 'Hamdy', 'ElSayed', '2012-01-15', '80 El Mahalla El Kubra', 'M', '011-269-0799');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-56-7890', 'Marwa', 'Mohamed', '2018-10-08', '13 Helwan Avenue', 'F', '012-305-5675');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-67-8901', 'Karim', 'Abdel-Aziz', '2015-08-03', '49 El Obour City', 'M', '011-379-0322');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-78-9012', 'Sara', 'Mansour', '2013-04-19', '66 Sharm El Sheikh Road', 'F', '010-145-7545');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-89-0123', 'Ahmed', 'ElKholy', '2016-11-14', '31 Dahab Street', 'M', '012-322-0476');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-90-1234', 'Nour', 'Sayed', '2011-07-06', '58 Mahalat Road', 'F', '010-185-2326');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-01-2345', 'Mahmoud', 'Hassan', '2014-03-29', '25 Siwa Oasis', 'M', '010-312-0246');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-12-3456', 'Laila', 'ElSherif', '2017-09-22', '72 Ain El Sokhna', 'F', '012-185-2323');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-21-4567', 'Omar', 'Abdallah', '2012-06-10', '44 Safaga Road', 'M', '011-312-0326');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-34-5678', 'Aya', 'Mohamed', '2018-01-27', '17 Ras Sedr', 'F', '015-187-2322');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-45-6789', 'Sherif', 'ElBanna', '2015-05-12', '85 Nuweiba', 'M', '015-632-0246');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-56-7890', 'Heba', 'Hassan', '2013-10-05', '51 Dahshur Road', 'F', '010-183-5054');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-67-8901', 'Tarek', 'Abdel-Rahman', '2016-07-20', '35 Fayoum Oasis', 'M', '011-312-0263');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-78-9012', 'Mona', 'ElSayed', '2011-12-03', '69 Wadi El Natrun', 'F', '012-185-2329');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-89-0123', 'Hassan', 'Ibrahim', '2014-02-16', '40 Ras El Bar', 'M', '015-343-0247');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-90-1234', 'Dalia', 'Mahmoud', '2017-11-08', '63 Baltim', 'F', '012-185-0023');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-16-7890', 'Sayed', 'El-Kady', '1995-10-20', '16 Delta Avenue Menufia', 'M', '011-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-67-3902', 'Hala', 'El-Banna', '1986-01-14', 'Kafr El Sheikh Governorate', 'F', '012-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-78-9013', 'Mostafa', 'El-Husseiny', '1991-08-03', '11 Red Sea Street Hurghada', 'M', '015-890-1234');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-89-0121', 'Rana', 'El-Sherbini', '1983-04-26', 'Damanhur El Beheira', 'F', '010-901-2345');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-90-1232', 'Hamdy', 'El-Khouly', '1994-11-07', '6 Mediterranean Street Alexandria', 'M', '011-012-3456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-01-2343', 'Soha', 'Abou-Zeid', '1985-07-19', 'New Cairo City', 'F', '012-123-4567');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-23-4563', 'Karim', 'El-Daly', '1992-09-30', '9 Nile Corniche Aswan', 'M', '015-234-5678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-34-5375', 'Marwa', 'El-Said', '1987-03-15', 'Mohandessin Giza', 'F', '010-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('123-45-6748', 'Essam', 'Abdel-Hamid', '1994-06-22', '22 Salah Salem Street Cairo', 'M', '011-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-56-2399', 'Lamiaa', 'El-Gohary', '1983-11-08', 'Port Said City', 'F', '012-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-67-8908', 'Walid', 'El-Badawy', '1991-02-14', '14 Pyramids Road Giza', 'M', '015-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-78-9417', 'Inas', 'Soliman', '1986-08-05', 'Helwan District Cairo', 'F', '010-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-89-0226', 'Sherif', 'El-Morsy', '1993-05-17', '7 Alexandria Road Damanhur', 'M', '011-890-1234');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('638-90-3235', 'Noha', 'Abdel-Latif', '1984-12-30', 'Zagazig Sharqia', 'F', '012-901-2345');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-01-2343', 'Akram', 'El-Sayed', '1990-07-25', '16 Suez Canal Street Ismailia', 'M', '015-012-3456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-12-3432', 'Manal', 'El-Sheikh', '1982-01-19', 'Maadi Cairo', 'F', '010-123-4567');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-23-4561', 'Medhat', 'El-Haddad', '1995-04-08', '5 Delta Street Tanta', 'M', '011-234-5678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-34-5671', 'Amal', 'El-Naggar', '1988-10-12', 'Hurghada Red Sea', 'F', '012-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('123-45-6782', 'Adel', 'El-Mahdy', '1992-03-05', '22 Mediterranean Street Alexandria', 'M', '015-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('234-76-7894', 'Sahar', 'El-Essawy', '1985-06-20', 'Luxor Upper Egypt', 'F', '010-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('345-67-8305', 'Hisham', 'El-Wakil', '1996-11-15', '30 Nile Street Aswan', 'M', '011-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('456-78-9017', 'Sawsan', 'El-Fouly', '1981-09-03', 'Asyut Governorate', 'F', '012-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-39-0125', 'Ramzi', 'El-Batran', '1989-02-28', '11 Red Sea Street Hurghada', 'M', '015-890-1234');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-90-1235', 'Ghada', 'El-Shennawy', '1983-07-16', 'Minya City Upper Egypt', 'F', '010-901-2345');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-31-2342', 'Yasser', 'El-Gammal', '1991-12-09', '8 Nasser Street Suez', 'M', '011-012-3456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-12-3431', 'Mona', 'El-Gebaly', '1986-05-22', 'Beni Suef Governorate', 'F', '010-901-2325');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('356-78-9012', 'Mohra', 'Hany', '1996-05-22', '8 Nasser Street Suez', 'F', '012-312-4456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('567-19-0122', 'Hatem ', 'Sokar', '1983-04-12', 'Mostord, Shobra', 'M', '015-278-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('678-99-1234', 'Wael', 'Hany', '1986-12-05', 'Faisal St, Giza', 'M', '010-201-2747');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('789-01-2245', 'Mohamed', 'Ahmed', '1992-12-05', 'Helwan, Industrial Area', 'M', '011-322-3456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('890-02-3433', 'Mazen', 'Fouad', '1996-05-22', 'Beni Suef Governorate', 'M', '015-278-9018');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('901-23-2327', 'Gomma', 'Mahmoud', '1986-12-05', 'Mohandessin Giza', 'M', '012-231-2555');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('012-34-8911', 'Mariam', 'Ahmed', '2001-07-23', '43 Mansoura Street', 'F', '011-328-9212');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('111-00-6780', 'Maram', 'Mohand', '2000-09-21', '25 Siwa Oasis', 'F', '012-534-3212');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-45-6789', 'Ahmed', 'Hassan', '1975-03-22 ', 'Giza Governorate', 'M', '012-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-56-7890', 'Fatma', 'El-Sayed', '1982-11-15 ', 'Cairo Governorate', 'F', '011-234-5678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-67-8901', 'Mohamed', 'Abdel-Aziz', '1968-07-30 ', 'Alexandria Governorate', 'M', '010-987-6543');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-78-9012', 'Laila', 'Ibrahim', '1990-04-18 ', 'Luxor Governorate', 'F', '015-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-89-0123', 'Omar', 'El-Masri', '1973-09-05 ', 'Aswan Governorate', 'M', '012-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-90-1234', 'Nadia', 'Ahmed', '1985-12-25 ', 'Port Said Governorate', 'F', '011-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-01-2345', 'Karim', 'Mansour', '1979-06-12 ', 'Suez Governorate', 'M', '010-234-5678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-12-3456', 'Yasmin', 'El-Fayoumi', '1988-02-07 ', 'Dakahlia Governorate', 'F', '015-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-23-4567', 'Mahmoud', 'Soliman', '1965-10-30 ', 'Beheira Governorate', 'M', '012-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-34-5678', 'Amira', 'El-Koumi', '1993-08-16 ', 'Sharqia Governorate', 'F', '011-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-45-6780', 'Ibrahim', 'Zaki', '1971-05-09 ', 'Menoufia Governorate', 'M', '010-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-56-7891', 'Sara', 'El-Gammal', '1987-01-23 ', 'Gharbia Governorate', 'F', '015-890-1234');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-67-8902', 'Hamdi', 'Abdel-Rahman', '1976-11-11 ', 'Kafr El Sheikh Governorate', 'M', '012-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-78-9013', 'Rana', 'El-Sherbini', '1992-07-04 ', 'Ismailia Governorate', 'F', '011-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-89-0124', 'Tarek', 'El-Sayed', '1969-03-28 ', 'Damietta Governorate', 'M', '010-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-90-1235', 'Mona', 'Ibrahim', '1984-09-17', 'New Valley Governorate', 'F', '015-901-2345');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-01-2346', 'Khaled', 'El-Masri', '1977-12-02', 'Red Sea Governorate', 'M', '012-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-12-3457', 'Dalia', 'Ahmed', '1991-06-20', 'Matrouh Governorate', 'F', '011-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-23-4568', 'Sami', 'El-Fayoumi', '1972-08-14 ', 'North Sinai Governorate', 'M', '010-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('999-34-5679', 'Huda', 'Soliman', '1989-04-05 ', 'South Sinai Governorate', 'F', '015-012-3456');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-45-6789', 'Yousef', 'El-Sayed', '1978-05-19', 'Alexandria Governorate', 'M', '010-123-4567');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-56-7890', 'Mariam', 'Hassan', '1985-11-22 ', 'Cairo Governorate', 'F', '012-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-67-8901', 'Kareem', 'Abdel-Wahab', '1970-03-07 ', 'Giza Governorate', 'M', '011-456-7890');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-78-9012', 'Rania', 'El-Sherbini', '1993-09-14 ', 'Luxor Governorate', 'F', '015-678-9012');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-89-0123', 'Essam', 'Ibrahim', '1965-07-30 ', 'Aswan Governorate', 'M', '010-234-5678');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-90-1234', 'Laila', 'El-Masri', '1988-02-11 ', 'Port Said Governorate', 'F', '012-567-8901');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-01-2345', 'Amir', 'Soliman', '1974-12-25 ', 'Suez Governorate', 'M', '011-789-0123');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-12-3456', 'Nadia', 'El-Fayoumi', '1991-06-18 ', 'Dakahlia Governorate', 'F', '015-901-2345');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-23-4567', 'Adel', 'El-Gammal', '1972-10-03', 'Beheira Governorate', 'M', '010-345-6789');
INSERT INTO `1final`.`Person` (`SSN`, `Fname`, `Lname`, `Bdate`, `Address`, `Gender`, `Phone`) VALUES ('888-34-5678', 'Hana', 'Zaki', '1986-04-22 ', 'Sharqia Governorate', 'F', '012-678-9012');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Room`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (102, '3');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (103, '2');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (104, '5');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (105, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (106, '6');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (107, '2');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (108, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (109, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (110, '3');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (111, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (112, '7');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (113, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (114, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (115, '3');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (116, '3');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (117, '5');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (118, '2');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (119, '7');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (120, '6');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (121, '4');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (122, '6');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (123, '7');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (124, '8');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (125, '8');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (126, '8');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (127, '5');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (128, '5');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (129, '7');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (130, '9');
INSERT INTO `1final`.`Room` (`RoomId`, `Capacity`) VALUES (101, '5');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Patient`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('123-45-6789', 'O+', 'Amira Khalid', '010-123-4567', 'Stage 2', 101, 7 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('234-56-7890', 'AB-', 'Fatima Mahmoud', '011-987-6543', 'Stage 1', 101, 3 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('345-67-8901', 'A+', 'Youssef Ahmed', '012-456-7890', 'Stage 3', 101, 14 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('456-78-9012', 'B-', 'Nadia Essam', '010-789-0123', 'Stage 2', 102, 10 , 'morphineر');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('567-89-0123', 'AB+', 'Khaled Mostafa', '011-234-5678', 'Stage 1', 102, 5 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('678-90-1234', 'O-', 'Lamia Hassan', '012-567-8901', 'Stage 3', 103, 21 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('789-01-2345', 'A-', 'Samir Kamal', '010-890-1234', 'Stage 2', 104, 12 , 'Penicillin');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('890-12-3456', 'B+', 'Marwa Saeed', '011-345-6789', 'Stage 1', 104, 7 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('901-23-4567', 'AB-', 'Adel Fathi', '012-678-9012', 'Stage 3', 105, 18 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('012-34-5678', 'O+', 'Dalia Mokhtar', '010-012-3456', 'Stage 2', 105, 9 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('234-45-6789', 'AB-', 'Heba Rashad', '011-456-7890', 'Stage 1', 106, 4 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('345-56-7890', 'A+', 'Ahmed Gamal', '012-789-0123', 'Stage 3', 106, 16 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('456-67-8901', 'B-', 'Aya Taha', '010-234-5678', 'Stage 2', 106, 11 , 'amoxicillin');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('567-78-9012', 'AB+', 'Mahmoud Anwar', '011-567-8901', 'Stage 1', 107, 6 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('678-89-0123', 'O-', 'Salma Maher', '012-890-1234', 'Stage 3', 108, 22 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('789-90-1234', 'A-', 'Ayman Karim', '010-345-6789', 'Stage 2', 108, 13 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('890-01-2345', 'B+', 'Mona Hesham', '011-678-9012', 'Stage 1', 109, 8 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('901-12-3456', 'AB-', 'Omar Ashraf', '012-012-3456', 'Stage 3', 109, 19 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('012-23-4567', 'O+', 'Lina Sami', '010-456-7890', 'Stage 2', 109, 10 , 'Penicillin');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('234-34-5678', 'A+', 'Mohamed Emad', '011-789-0123', 'Stage 1', 110, 5 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('345-45-5789', 'B-', 'Rania Tamer', '012-234-5678', 'Stage 3', 111, 15 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('456-56-7890', 'AB+', 'Karim Magdy', '010-567-8901', 'Stage 2', 112, 8 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('567-67-8901', 'O-', 'Hend Ahmed', '011-890-1234', 'Stage 1', 113, 6 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('678-78-9012', 'A-', 'Sherif Tarek', '012-345-6789', 'Stage 3', 114, 20 , 'nut ');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('789-89-0123', 'B+', 'Eman Hesham', '010-678-9012', 'Stage 2', 115, 12 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('890-90-1234', 'AB-', 'Mazen Ashraf', '011-012-3456', 'Stage 1', 116, 7 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('901-01-2345', 'O+', 'Fatma Sami', '012-456-7890', 'Stage 3', 116, 18 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('012-12-3456', 'A+', 'Ahmed Emad', '010-789-0123', 'Stage 2', 117, 9 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('234-23-4567', 'B-', 'Reem Tamer', '011-234-5678', 'Stage 1', 118, 5 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('345-34-5678', 'AB+', 'Karim Magdy', '012-567-8901', 'Stage 3', 119, 16 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('456-45-6789', 'O-', 'Hend Ahmed', '010-890-1234', 'Stage 2', 119, 10 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('567-56-7890', 'A-', 'Sherif Tarek', '011-345-6789', 'Stage 1', 120, 7 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('678-67-8901', 'B+', 'Eman Hesham', '012-678-9012', 'Stage 3', 120, 21 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('789-78-9012', 'AB-', 'Mazen Ashraf', '010-012-3456', 'Stage 2', 121, 13 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('890-89-0123', 'O+', 'Fatma Sami', '011-456-7890', 'Stage 1', 122, 8 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('901-90-1234', 'A+', 'Ahmed Emad', '012-789-0123', 'Stage 3', 123, 19 , 'Aspirin');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('012-01-2345', 'B-', 'Reem Tamer', '010-234-5678', 'Stage 2', 124, 11 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('234-12-3456', 'AB+', 'Karim Magdy', '011-567-8901', 'Stage 1', 124, 6 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('345-21-4567', 'O-', 'Hend Ahmed', '012-890-1234', 'Stage 3', 125, 22 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('456-34-5678', 'A-', 'Sherif Tarek', '010-345-6789', 'Stage 2', 125, 13 , 'egg ');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('567-45-6789', 'B+', 'Eman Hesham', '011-678-9012', 'Stage 1', 127, 8 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('678-56-7890', 'AB-', 'Mazen Ashraf', '012-012-3456', 'Stage 3', 127, 19 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('789-67-8901', 'O+', 'Fatma Sami', '010-456-7890', 'Stage 2', 127, 10 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('890-78-9012', 'A+', 'Ahmed Emad', '011-789-0123', 'Stage 1', 128, 5 , NULL);
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('901-89-0123', 'B-', 'Reem Tamer', '012-234-5678', 'Stage 3', 128, 15 , 'egg ');
INSERT INTO `1final`.`Patient` (`PatientSSN`, `BloodType`, `ContactName`, `ContactPhone`, `CancerStage`, `PatientRoomID`, `LengthOfStay`, `Allergies`) VALUES ('012-90-1234', 'AB+', 'Karim Magdy', '010-567-8901', 'Stage 2', 130, 8 , NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Department`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('ONCO1', 'Building A');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('ONCO2', 'Building A');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('NURS1', 'Building B');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('NURS2', 'Building B');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('PHARM1', 'Building A');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('CARD1', 'Building C');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('NEUR1', 'Building C');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('PEDI1', 'Building D');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('FIN001', 'Building F');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('BB001', 'Building F');
INSERT INTO `1final`.`Department` (`DeptID`, `Location`) VALUES ('PHARM2', 'Building D');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Staff`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('345-16-7890', 'Pediatric Nursing', 'Day', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('456-67-3902', 'Emergency Medicine', 'Night', 'EMER1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('567-78-9013', 'Oncology', 'Evening', 'ONCO1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('678-89-0121', 'Critical Care Nursing', 'Day', 'ONCO1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('789-90-1232', 'Internal Medicine', 'Night', 'ONCO1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('890-01-2343', 'Radiation Oncology', 'Evening', 'ONCO2');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('901-23-4563', 'Geriatric Nursing', 'Day', 'ONCO2');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('012-34-5375', 'Cardiology', 'Night', 'ONCO2');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('123-45-6748', 'Medical Oncology', 'Evening', 'ONCO2');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('234-56-2399', 'Surgical Nursing', 'Day', 'PHARM1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('345-67-8908', 'Neurology', 'Night', 'PHARM1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('456-78-9417', 'Pediatric Oncology', 'Evening', 'PHARM1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('567-89-0226', 'Psychiatric Nursing', 'Day', 'PHARM1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('638-90-3235', 'Orthopedics', 'Night', 'CARD1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('789-01-2343', 'Hematology-Oncology', 'Evening', 'CARD1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('890-12-3432', 'Maternal-Child Nursing', 'Day', 'CARD1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('901-23-4561', 'Pulmonology', 'Night', 'CARD1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('012-34-5671', 'Surgical Oncology', 'Evening', 'CARD1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('123-45-6782', 'Community Health Nursing', 'Day', 'NEUR1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('234-76-7894', 'Gastroenterology', 'Night', 'NEUR1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('345-67-8305', 'Clinical Oncology', 'Evening', 'NEUR1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('456-78-9017', 'Orthopedic Nursing', 'Day', 'NEUR1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('567-39-0125', 'Endocrinology', 'Night', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('678-90-1235', 'Radiation Therapy', 'Evening', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('789-31-2342', 'Intensive Care Nursing', 'Day', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('890-12-3431', 'Nephrology', 'Night', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-56-7890', 'Mental Nursing', 'Day', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-67-8901', 'Orthopedic Nursing', 'Night', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-78-9012', 'Psychiatric Nursing', 'Evening', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-89-0123', 'Physical Nursing', 'Day', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-23-4567', 'Intensive Care Nursing', 'Night', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-01-2345', 'Analysis Nursing', 'Day', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-12-3456', 'Psychiatric Nursing', 'Night', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-90-1234', 'Basic Nursing', 'Evening', 'NURS1');
INSERT INTO `1final`.`Staff` (`StaffSSN`, `Specialization`, `Shift`, `DeptID`) VALUES ('888-34-5678', 'Mental Nursing', 'Night', 'NURS1');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Doctor`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('456-67-3902');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('567-78-9013');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('789-90-1232');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('890-01-2343');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('012-34-5375');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('123-45-6748');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('345-67-8908');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('456-78-9417');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('789-01-2343');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('901-23-4561');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('012-34-5671');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('234-76-7894');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('345-67-8305');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('567-39-0125');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('678-90-1235');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('890-12-3431');
INSERT INTO `1final`.`Doctor` (`DoctorSSN`) VALUES ('638-90-3235');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Nurse`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('345-16-7890');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('678-89-0121');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('901-23-4563');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('234-56-2399');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('567-89-0226');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('890-12-3432');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('123-45-6782');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('456-78-9017');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('789-31-2342');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-56-7890');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-67-8901');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-78-9012');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-89-0123');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-90-1234');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-01-2345');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-12-3456');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-23-4567');
INSERT INTO `1final`.`Nurse` (`NurseSSN`) VALUES ('888-34-5678');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Cares_ For`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('123-45-6789', '345-16-7890');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('345-67-8901', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('234-56-7890', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('567-89-0123', '890-12-3432');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('456-78-9012', '567-89-0226');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('678-90-1234', '890-12-3432');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-12-3456', '123-45-6782');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('789-01-2345', '789-31-2342');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-12-3456', '456-78-9017');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('012-34-5678', '888-12-3456');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('901-23-4567', '888-12-3456');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('234-45-6789', '888-12-3456');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('345-56-7890', '888-12-3456');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('456-67-8901', '888-01-2345');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('567-78-9012', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('678-89-0123', '888-23-4567');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('789-90-1234', '888-34-5678');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('012-23-4567', '888-56-7890');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-01-2345', '888-67-8901');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('901-12-3456', '888-78-9012');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('234-34-5678', '888-89-0123');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('345-45-5789', '888-89-0123');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('456-56-7890', '888-90-1234');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('567-67-8901', '888-90-1234');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('678-78-9012', '888-90-1234');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('789-89-0123', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-90-1234', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('901-01-2345', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('012-12-3456', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('234-23-4567', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('345-34-5678', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('456-45-6789', '888-90-1234');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('567-56-7890', '888-90-1234');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('678-67-8901', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('789-78-9012', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-89-0123', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('901-90-1234', '123-45-6782');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('012-01-2345', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('234-12-3456', '123-45-6782');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('345-21-4567', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('456-34-5678', '123-45-6782');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('567-45-6789', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('678-56-7890', '678-89-0121');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('789-67-8901', '234-56-2399');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('890-78-9012', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('901-89-0123', '901-23-4563');
INSERT INTO `1final`.`Cares_ For` (`PatientSSN`, `NurseSSN`) VALUES ('012-90-1234', '456-78-9017');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Staff_Qualifications`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Pediatric Nursing', '345-16-7890');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Emergency Medicine', '456-67-3902');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Oncology', '567-78-9013');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Critical Care Nursing', '678-89-0121');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Internal Medicine', '789-90-1232');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Radiation Oncology', '890-01-2343');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Geriatric Nursing', '901-23-4563');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Cardiology', '012-34-5375');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Medical Oncology', '123-45-6748');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Surgical Nursing', '234-56-2399');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Neurology', '345-67-8908');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Pediatric Oncology', '456-78-9417');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Psychiatric Nursing', '567-89-0226');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Orthopedics', '638-90-3235');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Hematology-Oncology', '789-01-2343');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Maternal-Child Nursing', '890-12-3432');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Pulmonology', '901-23-4561');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Surgical Oncology', '012-34-5671');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Gastroenterology', '234-76-7894');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Clinical Oncology', '345-67-8305');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Orthopedic Nursing', '456-78-9017');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Endocrinology', '567-39-0125');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('PhD in Radiation Therapy', '678-90-1235');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('Master of Science in Intensive Care Nursing', '789-31-2342');
INSERT INTO `1final`.`Staff_Qualifications` (`Qualifications`, `StaffSSN`) VALUES ('MD in Nephrology', '890-12-3431');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Cancer_Treatment`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG002', 'Fatigue');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD001', 'Weakness');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD002', 'Swelling');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('CHEM001', 'Hair Loss');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('CHEM002', 'Bleeding');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG003', 'Hair Loss');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD003', 'Fatigue');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('CHEM003', 'Bleeding');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG004', 'Fatigue');
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD004', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD005', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD006', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD007', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD008', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD009', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('RAD010', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG005', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG006', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG007', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG008', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG009', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG010', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED001', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED002', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED003', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED004', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED005', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED006', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED007', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED008', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED009', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('MED010', NULL);
INSERT INTO `1final`.`Cancer_Treatment` (`TreatmentID`, `SideEffects`) VALUES ('SURG001', NULL);

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Pharmacy`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Pharmacy` (`DeptID`, `Stock`) VALUES ('PHARM1', 1350);
INSERT INTO `1final`.`Pharmacy` (`DeptID`, `Stock`) VALUES ('PHARM2', 2000);

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Medicine`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED001', '1000mg', 'Tablet', 'PHARM1');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED002', '100mg', 'Capsule', 'PHARM1');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED003', '200mg', 'Injection', 'PHARM1');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED004', '50mg', 'Capsule', 'PHARM1');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED005', '150mg', 'Injection', 'PHARM1');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED006', '1000mg', 'Tablet', 'PHARM2');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED007', '1500mg', 'Injection', 'PHARM2');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED008', '4000mg', 'Capsule', 'PHARM2');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED009', '300mg', 'Injection', 'PHARM2');
INSERT INTO `1final`.`Medicine` (`MedicineID`, `Dosage`, `Type`, `PharmacyID`) VALUES ('MED010', '750mg', 'Tablet', 'PHARM2');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Raditiontherapy`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('TreatmentID', 'Sessions', 'Dosage');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD001', '30', '2.0 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD002', '25', '1.8 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD003', '35', '2.2 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD004', '28', '1.9 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD005', '32', '2.1 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD006', '27', '1.7 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD007', '33', '2.3 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD008', '29', '2.0 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD009', '31', '1.8 Gy');
INSERT INTO `1final`.`Raditiontherapy` (`TreatmentID`, `Sessions`, `Dosage`) VALUES ('RAD010', '26', '2.1 Gy');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Surgery`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG002', 'Lymph Node Biopsy', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG003', 'Mastectomy', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG004', 'Tumor Resection', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG005', 'Reconstructive Surgery', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG006', 'Lumpectomy', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG007', 'Sentinel Node Biopsy', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG008', 'Debulking Surgery', 'Failed');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG009', 'Preventive Surgery', 'Failed');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG010', 'Palliative Surgery', 'Successful');
INSERT INTO `1final`.`Surgery` (`TreatmentID`, `Procedure`, `Outcome`) VALUES ('SURG001', 'Bone Marrow Removal', 'Successful');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Receives_Treatment`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('456-67-3902', '123-45-6789', 'SURG001', '2023-03-23', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '234-56-7890', 'RAD001', '2024-03-26', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('789-90-1232', '345-67-8901', 'CHEM003', '2023-07-05', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '789-90-1234', 'RAD002', '2023-12-06', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5375', '567-89-0123', 'MED010', '2023-10-31', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('123-45-6748', '678-90-1234', 'MED003', '2024-03-19', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '789-01-2345', 'RAD009', '2024-11-28', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('456-78-9417', '901-23-4567', 'CHEM003', '2023-05-08', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('789-01-2343', '901-23-4567', 'MED005', '2023-01-31 ', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('901-23-4561', '789-90-1234', 'MED004', '2023-12-06', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-12-3431', '456-78-9012', 'SURG002', '2023-07-02', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('678-90-1235', '890-12-3456', 'SURG003', '2023-04-01', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('638-90-3235', '012-34-5678', 'SURG004', '2023-07-06', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-39-0125', '234-45-6789', 'SURG005', '2023-10-12', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8305', '345-56-7890', 'SURG006', '2023-11-11', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('234-76-7894', '456-67-8901', 'SURG007', '2023-01-02', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8305', '567-78-9012', 'SURG007', '2023-05-07', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('234-76-7894', '678-89-0123', 'RAD004', '2023-04-03', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('789-90-1232', '012-23-4567', 'RAD003', '2023-11-02', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '890-01-2345', 'SURG007', '2023-07-06', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('234-76-7894', '901-12-3456', 'SURG007', '2023-01-03', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '234-34-5678', 'RAD004', '2023-01-04', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '345-45-5789', 'SURG007', '2023-01-06', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('234-76-7894', '456-56-7890', 'SURG007', '2023-01-03', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '567-67-8901', 'SURG007', '2023-01-22', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '678-78-9012', 'SURG007', '2023-05-21', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('678-90-1235', '789-89-0123', 'SURG007', '2023-06-12', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('678-90-1235', '890-90-1234', 'SURG007', '2023-01-09', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '901-01-2345', 'RAD005', '2023-04-04', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '012-12-3456', 'RAD005', '2023-05-05', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '234-23-4567', 'RAD006', '2023-09-04', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '345-34-5678', 'RAD006', '2023-05-03', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '456-45-6789', 'RAD006', '2023-05-19', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '567-56-7890', 'RAD006', '2023-05-09', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '678-67-8901', 'RAD007', '2023-05-10', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '789-78-9012', 'RAD008', '2023-04-29', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '890-89-0123', 'RAD008', '2023-03-05 ', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '901-90-1234', 'RAD010', '2023-12-12', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '012-01-2345', 'RAD010', '2023-08-31 ', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '234-12-3456', 'MED006', '2023-03-31 ', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '345-21-4567', 'MED006', '2023-10-10', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '456-34-5678', 'SURG008', '2024-03-19', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('890-01-2343', '678-56-7890', 'SURG009', '2023-03-01', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('567-78-9013', '890-78-9012', 'SURG008', '2024-01-10', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('012-34-5671', '789-67-8901', 'SURG008', '2023-01-31 ', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '890-78-9012', 'SURG010', '2023-05-21', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '901-89-0123', 'SURG009', '2023-02-12', 'Ongoing');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('345-67-8908', '901-89-0123', 'SURG010', '2023-09-30', 'Finished');
INSERT INTO `1final`.`Receives_Treatment` (`DoctorSSN`, `PatientSSN`, `TreatmentID`, `Date`, `Status`) VALUES ('901-23-4561', '012-90-1234', 'SURG008', '2023-11-11', 'Ongoing');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`BloodDonations`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`BloodDonations` (`BloodBankID`) VALUES ('BB001');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`MoneyDonations`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`MoneyDonations` (`MoneyDeptID`) VALUES ('FIN001');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Donor`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('450ml', 'A+', '2023-10-01', NULL, NULL, NULL, '356-78-9012', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('500ml', 'O+', '2023-10-02', NULL, NULL, NULL, '567-19-0122', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('400ml', 'B+', '2023-10-03', NULL, NULL, NULL, '678-99-1234', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('0ml', NULL, NULL, '3000', 'Credit Card', '2023-10-08', '789-01-2245', NULL, 'FIN001');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('0ml', NULL, NULL, '2500', 'Bank Transfer', '2023-10-09', '890-12-3456', NULL, 'FIN001');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('0ml', NULL, NULL, '1750', 'Cash', '2023-10-10', '901-23-4567', NULL, 'FIN001');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('500ml', 'B-', '2023-10-07', '2250', 'Credit Card', '2023-10-11', '012-34-1111', 'BB001', 'FIN001');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('450ml', 'AB-', '2023-10-08', '1250', 'Bank Transfer', '2023-10-12', '111-45-6780', 'BB001', 'FIN001');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('450ml', 'A+', '2023-10-01', NULL, NULL, NULL, '999-45-6789', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('500ml', 'O+', '2023-10-02', NULL, NULL, NULL, '999-56-7890', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('350ml', 'B-', '2023-10-03', NULL, NULL, NULL, '999-67-8901', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('475ml', 'AB+', '2023-10-04', NULL, NULL, NULL, '999-78-9012', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES ('425ml', 'A-', '2023-10-05', NULL, NULL, NULL, '999-89-0123', 'BB001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '5000.00', 'Credit Card', '2023-10-06', '999-90-1234', 'FIN001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '3500.50', 'Bank Transfer', '2023-10-07', '999-01-2345', 'FIN001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '7500.75', 'Cash', '2023-10-08', '999-12-3456', 'FIN001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '2000.25', 'InstaPay', '2023-10-09', '999-23-4567', 'FIN001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '6000.00', 'Vodafone Cash', '2023-10-10', '999-34-5678', 'FIN001', NULL);
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '4200.00', 'Vodafone Cash', '2023-10-11', '999-45-6780', 'FIN001', '999-45-6780');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '6750.50', 'InstaPay', '2023-10-12', '999-56-7891', 'FIN001', '999-56-7891');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '3100.25', 'Vodafone Cash', '2023-10-13', '999-67-8902', 'FIN001', '999-67-8902');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '8500.75', 'InstaPay', '2023-10-14', '999-78-9013', 'FIN001', '999-78-9013');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '2800.00', 'Vodafone Cash', '2023-10-15', '999-89-0124', 'FIN001', '999-89-0124');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '5600.50', 'InstaPay', '2023-10-16', '999-90-1235', 'FIN001', '999-90-1235');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '4900.25', 'Vodafone Cash', '2023-10-17', '999-01-2346', 'FIN001', '999-01-2346');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '7200.00', 'InstaPay', '2023-10-18', '999-12-3457', 'FIN001', '999-12-3457');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '3750.75', 'Vodafone Cash', '2023-10-19', '999-23-4568', 'FIN001', '999-23-4568');
INSERT INTO `1final`.`Donor` (`BloodVolume`, `BloodType`, `BDonationDate`, `MoneyAmount`, `PaymentMethod`, `MDonationDate`, `DonorSSN`, `BloodBankID`, `MoneyDeptID`) VALUES (NULL, NULL, NULL, '6100.00', 'InstaPay', '2023-10-20', '999-34-5679', 'FIN001', '999-34-5679');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`TestType`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('X-rays');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('CT Scans');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('PET Scans');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('Bone Scans');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('ctDNA');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('Gastroscopy');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('Cystoscopy');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('Spectroscopy');
INSERT INTO `1final`.`TestType` (`TestName`) VALUES ('Needle Biopsy');

COMMIT;


-- -----------------------------------------------------
-- Data for table `1final`.`Test_Result`
-- -----------------------------------------------------
START TRANSACTION;
USE `1final`;
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('123-45-6789', 'X-rays', 'Tumor detected', '2023-03-15');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('234-56-7890', 'X-rays', 'No abnormalities', '2023-06-22');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('345-67-8901', 'X-rays', 'Possible fracture', '2023-09-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('456-78-9012', 'X-rays', 'Lung nodule identified', '2024-01-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('567-89-0123', 'X-rays', 'Normal chest X-ray', '2024-04-18');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('678-90-1234', 'CT Scans', 'Metastasis detected', '2023-02-14');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('789-01-2345', 'CT Scans', 'No significant findings', '2023-07-30');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('890-12-3456', 'CT Scans', 'Tumor size measured', '2023-11-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('901-23-4567', 'CT Scans', 'Multiple lesions', '2024-02-20');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('012-34-5678', 'CT Scans', 'Cleared for treatment', '2024-05-12');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('234-45-6789', 'PET Scans', 'Active cancer cells', '2023-04-25');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('345-56-7890', 'PET Scans', 'No metabolic activity', '2023-08-15');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('456-67-8901', 'PET Scans', 'Potential metastasis', '2023-12-01');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('567-78-9012', 'PET Scans', 'Treatment response assessment', '2024-03-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('678-89-0123', 'PET Scans', 'Remission confirmed', '2024-06-22');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('789-90-1234', 'Bone Scans', 'Bone metastasis', '2023-05-17');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('890-01-2345', 'Bone Scans', 'No bone abnormalities', '2023-10-03');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('901-12-3456', 'Bone Scans', 'Potential bone lesions', '2024-01-22');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('012-23-4567', 'Bone Scans', 'Healing fracture', '2024-04-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('234-34-5678', 'Bone Scans', 'Bone density normal', '2024-07-01');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('345-45-5789', 'ctDNA', 'Positive cancer markers', '2023-02-28');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('456-56-7890', 'ctDNA', 'Negative', '2023-09-14');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('567-67-8901', 'ctDNA', 'Minimal residual disease', '2023-11-20');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('678-78-9012', 'ctDNA', 'Genetic mutation detected', '2024-02-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('789-89-0123', 'ctDNA', 'No circulating tumor DNA', '2024-05-30');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('890-89-0123', 'Gastroscopy', 'Stomach ulcer identified', '2023-03-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('901-90-1234', 'Gastroscopy', 'Normal digestive tract', '2023-07-22');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('012-01-2345', 'Gastroscopy', 'Inflammation detected', '2023-10-08');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('234-12-3456', 'Gastroscopy', 'Polyp removed', '2024-01-15');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('345-21-4567', 'Gastroscopy', 'Biopsy recommended', '2024-04-25');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('456-34-5678', 'Cystoscopy', 'Bladder tumor found', '2023-04-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('567-45-6789', 'Cystoscopy', 'No abnormalities', '2023-08-19');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('678-56-7890', 'Cystoscopy', 'Minor inflammation', '2023-12-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('789-67-8901', 'Cystoscopy', 'Suspicious growth', '2024-02-14');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('890-78-9012', 'Cystoscopy', 'Clear bladder', '2024-05-17');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('901-89-0123', 'Spectroscopy', 'Molecular changes detected', '2023-05-01');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('012-90-1234', 'Spectroscopy', 'Normal tissue composition', '2023-09-25');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('345-16-7890', 'Spectroscopy', 'Potential cancer markers', '2023-11-15');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('456-67-3902', 'Spectroscopy', 'Metabolic abnormality', '2024-01-30');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('567-78-9013', 'Spectroscopy', 'No significant findings', '2024-04-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('678-89-0121', 'Needle Biopsy', 'Malignant tumor', '2023-02-10');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('789-90-1232', 'Needle Biopsy', 'Benign tissue', '2023-07-05');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('890-01-2343', 'Needle Biopsy', 'Inconclusive results', '2023-10-20');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('901-23-4563', 'Needle Biopsy', 'Cancer cells present', '2024-03-01');
INSERT INTO `1final`.`Test_Result` (`PatientSSN`, `TestName`, `Result`, `Date`) VALUES ('012-34-5375', 'Needle Biopsy', 'Negative for malignancy', '2024-06-15');

COMMIT;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
