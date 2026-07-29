-- 01_create_tables.sql
-- Hospital Patient Management System — core schema (SQL Server / T-SQL)

CREATE TABLE Departments (
    department_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

CREATE TABLE Doctors (
    doctor_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    department_id INT NOT NULL,
    phone_number VARCHAR(20),
    CONSTRAINT FK_Doctors_Department FOREIGN KEY (department_id)
        REFERENCES Departments(department_id)
);

CREATE TABLE Patients (
    patient_id INT IDENTITY(1,1) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F', 'O')),
    contact_number VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE Appointments (
    appointment_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) DEFAULT 'Scheduled'
        CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),
    CONSTRAINT FK_Appointments_Patient FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),
    CONSTRAINT FK_Appointments_Doctor FOREIGN KEY (doctor_id)
        REFERENCES Doctors(doctor_id)
);

CREATE TABLE Prescriptions (
    prescription_id INT IDENTITY(1,1) PRIMARY KEY,
    appointment_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    duration_days INT,
    CONSTRAINT FK_Prescriptions_Appointment FOREIGN KEY (appointment_id)
        REFERENCES Appointments(appointment_id)
);

CREATE TABLE Billing (
    bill_id INT IDENTITY(1,1) PRIMARY KEY,
    patient_id INT NOT NULL,
    appointment_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'Pending'
        CHECK (payment_status IN ('Pending', 'Paid', 'Refunded')),
    billing_date DATETIME DEFAULT GETDATE(),
    CONSTRAINT FK_Billing_Patient FOREIGN KEY (patient_id)
        REFERENCES Patients(patient_id),
    CONSTRAINT FK_Billing_Appointment FOREIGN KEY (appointment_id)
        REFERENCES Appointments(appointment_id)
);
