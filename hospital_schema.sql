-- Hospital Management System Schema (SQLite compatible)
-- Normalized to 3NF: Tables are in third normal form with no transitive dependencies.

-- Doctors table
CREATE TABLE Doctors (
    doctor_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    specialty TEXT NOT NULL,
    phone TEXT,
    email TEXT UNIQUE,
    hire_date TEXT NOT NULL
    -- Note: Date validation can be enforced in application logic
);

-- Patients table
CREATE TABLE Patients (
    patient_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    dob TEXT NOT NULL,
    gender TEXT NOT NULL CHECK (gender IN ('M', 'F', 'Other')),
    phone TEXT,
    email TEXT UNIQUE,
    address TEXT
    -- Note: Date validation can be enforced in application logic
);

-- Appointments table
CREATE TABLE Appointments (
    appointment_id INTEGER PRIMARY KEY,
    doctor_id INTEGER NOT NULL,
    patient_id INTEGER NOT NULL,
    appointment_date TEXT NOT NULL,
    appointment_time TEXT NOT NULL,
    status TEXT DEFAULT 'Scheduled' CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),
    notes TEXT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id) ON DELETE CASCADE
    -- Note: Date validation can be enforced in application logic
);
