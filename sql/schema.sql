-- ============================================
-- ZONDI HEALTH CLINIC — DATABASE SCHEMA
-- Author: Sithembele Zondi
-- ============================================

CREATE TABLE patients (
    patient_id      INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    date_of_birth   DATE NOT NULL,
    gender          TEXT CHECK(gender IN ('Male', 'Female', 'Other')),
    phone           TEXT,
    email           TEXT,
    address         TEXT,
    medical_aid     TEXT,
    registered_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE doctors (
    doctor_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    specialisation  TEXT NOT NULL,
    phone           TEXT,
    email           TEXT,
    hire_date       DATE
);

CREATE TABLE appointments (
    appointment_id  INTEGER PRIMARY KEY AUTOINCREMENT,
    patient_id      INTEGER NOT NULL,
    doctor_id       INTEGER NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TEXT NOT NULL,
    status          TEXT CHECK(status IN ('Scheduled', 'Completed', 'Cancelled', 'No Show')),
    reason          TEXT,
    notes           TEXT,
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE diagnoses (
    diagnosis_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    appointment_id  INTEGER NOT NULL,
    patient_id      INTEGER NOT NULL,
    doctor_id       INTEGER NOT NULL,
    diagnosis_code  TEXT,
    diagnosis_desc  TEXT NOT NULL,
    diagnosed_date  DATE NOT NULL,
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE prescriptions (
    prescription_id INTEGER PRIMARY KEY AUTOINCREMENT,
    diagnosis_id    INTEGER NOT NULL,
    patient_id      INTEGER NOT NULL,
    doctor_id       INTEGER NOT NULL,
    medication_name TEXT NOT NULL,
    dosage          TEXT NOT NULL,
    duration_days   INTEGER,
    prescribed_date DATE NOT NULL,
    FOREIGN KEY (diagnosis_id) REFERENCES diagnoses(diagnosis_id),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

CREATE TABLE billing (
    bill_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    patient_id      INTEGER NOT NULL,
    appointment_id  INTEGER NOT NULL,
    amount          REAL NOT NULL,
    paid            INTEGER DEFAULT 0 CHECK(paid IN (0, 1)),
    payment_date    DATE,
    payment_method  TEXT CHECK(payment_method IN ('Cash', 'Card', 'Medical Aid', 'EFT')),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);