-- 02_seed_data.sql
-- Sample data for testing the Hospital Patient Management System

INSERT INTO Departments (name, location) VALUES
('Cardiology', 'Block A - Floor 2'),
('Orthopedics', 'Block B - Floor 1'),
('Pediatrics', 'Block A - Floor 1'),
('General Medicine', 'Block C - Floor 1');

INSERT INTO Doctors (name, specialization, department_id, phone_number) VALUES
('Dr. Rakesh Sharma', 'Cardiologist', 1, '9876543210'),
('Dr. Anita Rao', 'Orthopedic Surgeon', 2, '9876543211'),
('Dr. Priya Nair', 'Pediatrician', 3, '9876543212'),
('Dr. Suresh Kumar', 'General Physician', 4, '9876543213');

INSERT INTO Patients (name, date_of_birth, gender, contact_number, address) VALUES
('Ramesh Reddy', '1985-04-12', 'M', '9000011111', 'Kakinada, AP'),
('Sowmya Devi', '1992-09-23', 'F', '9000022222', 'Rajahmundry, AP'),
('Arjun Varma', '2015-01-30', 'M', '9000033333', 'Vijayawada, AP'),
('Lakshmi Prasanna', '1978-11-05', 'F', '9000044444', 'Kakinada, AP');

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2026-07-10 10:00', 'Completed'),
(2, 2, '2026-07-15 11:30', 'Completed'),
(3, 3, '2026-07-20 09:00', 'Scheduled'),
(4, 4, '2026-07-22 14:00', 'Scheduled');

INSERT INTO Prescriptions (appointment_id, medicine_name, dosage, duration_days) VALUES
(1, 'Atorvastatin', '10mg once daily', 30),
(2, 'Ibuprofen', '400mg twice daily', 7);

INSERT INTO Billing (patient_id, appointment_id, amount, payment_status) VALUES
(1, 1, 1500.00, 'Paid'),
(2, 2, 900.00, 'Paid'),
(3, 3, 500.00, 'Pending'),
(4, 4, 700.00, 'Pending');
