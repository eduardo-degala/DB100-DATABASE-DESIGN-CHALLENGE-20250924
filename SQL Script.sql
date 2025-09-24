/*
SQL SCRIPT.SQL:  DB100 DATABASE DESIGN CHALLENGE (MYSQL), "Hospital Management System"
ERD:  used table and converted to mermaid script, excalidraw icon/generate/mermaid to excalidraw
*/

/*
FYSA, create a database on TERMINAL:  
    CREATE DATABASE hospital_db;
    USE hospital_db;
        copy/paste sql script
    OR, run from a .sql or .txt file
        mysql -u root -p hospital_db < path/to/hospital_schema.sql

What Happens in the Terminal?
Once you paste or run your SQL:
MySQL reads each CREATE TABLE statement.
It creates the tables in the selected database.
Foreign key constraints are enforced, so referenced tables must already exist.
If successful, MySQL outputs something like: Query OK, 0 rows affected (0.02 sec)

VERIFY:  SHOW TABLES;
*/

CREATE TABLE Patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    patient_phone VARCHAR(20),
    patient_blood_type VARCHAR(3),
    patient_weight FLOAT,
    patient_dob DATE,
    room_id INT,--foreign key
    FOREIGN KEY (room_id) REFERENCES Room(room_id)
);

CREATE TABLE Disease (
    disease_id INT AUTO_INCREMENT PRIMARY KEY,
    disease_name VARCHAR(100) NOT NULL,
    disease_description TEXT
);

CREATE TABLE Diagnosis (
    diagnosis_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,--foreign key
    employee_id INT,--foreign key
    disease_id INT,--foreign key
    diagnosis_date DATE,
    diagnosis_notes TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id),
    FOREIGN KEY (disease_id) REFERENCES Disease(disease_id)
);

CREATE TABLE Employee (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    employee_phone VARCHAR(20),
    role_id INT,--foreign key
    FOREIGN KEY (role_id) REFERENCES Role(role_id)
);

CREATE TABLE Role (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_title VARCHAR(100) NOT NULL
);

CREATE TABLE Room (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL,
    room_type_id INT,--foreign key
    FOREIGN KEY (room_type_id) REFERENCES RoomType(room_type_id)
);

CREATE TABLE RoomType (
    room_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(100) NOT NULL
);

CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,--foreign key
    employee_id INT,--foreign key
    appointment_time DATETIME,
    appointment_purpose VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (employee_id) REFERENCES Employee(employee_id)
);

CREATE TABLE Treatment (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    diagnosis_id INT,--foreign key
    treatment_description TEXT,
    FOREIGN KEY (diagnosis_id) REFERENCES Diagnosis(diagnosis_id)
);

CREATE TABLE Medication (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_id INT,--foreign key
    medication_name VARCHAR(100),
    medication_dosage VARCHAR(50),
    FOREIGN KEY (treatment_id) REFERENCES Treatment(treatment_id)
);

/*
LIST:

Patient:    A table to store patient information such as name, phone number, blood type, weight, etc.
Disease:    A table to store diseases that can be treated by the hospital.
Diagnosis:  A table to store diagnoses given to patients by doctors.
Employee:   A table to store employee information such as name and phone number.
Role:       A table to store the roles that Employees can work in within the organization (such as Doctor, Nurse, Allied Health Professional, or Support Staff)
Room:       A table to store the names of the physical rooms within a hospital (e.g. Room 112, Room 114, and Room 220)
RoomType:   A table describing the different types of rooms within a Hospital (e.g. Waiting Room, Operating Room, and Examination Room)

Appointment:    create three additional tables based on hospital workflow
Treatment:      create three additional tables based on hospital workflow
Medication:     create three additional tables based on hospital workflow

SUMMARY:  (data types, constraints, attributes)
| Type            | Keywords                                                                                  |
| --------------- | ----------------------------------------------------------------------------------------- |
| **Data Types**  | `INT`, `BIGINT`, `VARCHAR(n)`, `TEXT`, `BOOLEAN`, `DATE`, `TIMESTAMP`, `FLOAT`, `DECIMAL` |
| **Constraints** | `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `NOT NULL`, `CHECK`, `DEFAULT`                    |
| **Attributes**  | `AUTO_INCREMENT`, `UNSIGNED`, `ZEROFILL`, `IDENTITY`, `ON UPDATE`                         |

DATA TYPES:  (what kind of data the column holds)
| Category      | Common Data Types                                         | Example                |
| ------------- | --------------------------------------------------------- | ---------------------- |
| **Numbers**   | `INT`, `BIGINT`, `SMALLINT`, `DECIMAL`, `FLOAT`, `DOUBLE` | `age INT`              |
| **Text**      | `VARCHAR(n)`, `CHAR(n)`, `TEXT`                           | `name VARCHAR(100)`    |
| **Date/Time** | `DATE`, `DATETIME`, `TIMESTAMP`, `TIME`, `YEAR`           | `created_at TIMESTAMP` |
| **Boolean**   | `BOOLEAN`, `TINYINT(1)` *(MySQL)*                         | `is_active BOOLEAN`    |
| **Binary**    | `BLOB`, `BINARY`, `VARBINARY`                             | `image_data BLOB`      |

CONSTRAINTS:  (control rules about the data)
| Constraint         | Meaning                                        |
| ------------------ | ---------------------------------------------- |
| `PRIMARY KEY` (PK) | Uniquely identifies each row in the table      |
| `FOREIGN KEY` (FK) | Links to a primary key in another table        |
| `UNIQUE`           | Values in this column must be unique           |
| `NOT NULL`         | Column must have a value (can’t be NULL)       |
| `NULL`             | Column can be left empty (default)             |
| `CHECK`            | Validates that data meets a specific condition |
| `DEFAULT`          | Sets a default value if none is provided       |

ATTRIBUTES/MODIFIERS:
| Attribute                     | Description                                           |
| ----------------------------- | ----------------------------------------------------- |
| `AUTO_INCREMENT`              | Auto-increments a numeric value (used for IDs, MySQL) |
| `SERIAL`                      | Shortcut for auto-increment (PostgreSQL)              |
| `IDENTITY`                    | SQL Server's version of auto-increment                |
| `ZEROFILL`                    | Pads numeric values with zeros (MySQL)                |
| `UNSIGNED`                    | Only allows positive numbers (MySQL)                  |
| `ON UPDATE CURRENT_TIMESTAMP` | Automatically updates timestamp on change             |
*/