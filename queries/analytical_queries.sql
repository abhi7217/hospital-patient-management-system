-- analytical_queries.sql
-- Reporting and analytics queries for the Hospital Patient Management System

-- 1. Total patients treated per department
SELECT d.name AS department, COUNT(DISTINCT a.patient_id) AS total_patients
FROM Appointments a
JOIN Doctors doc ON a.doctor_id = doc.doctor_id
JOIN Departments d ON doc.department_id = d.department_id
WHERE a.status = 'Completed'
GROUP BY d.name
ORDER BY total_patients DESC;

-- 2. Doctor-wise appointment counts for the current month
SELECT doc.name AS doctor, COUNT(*) AS appointment_count
FROM Appointments a
JOIN Doctors doc ON a.doctor_id = doc.doctor_id
WHERE MONTH(a.appointment_date) = MONTH(GETDATE())
  AND YEAR(a.appointment_date) = YEAR(GETDATE())
GROUP BY doc.name
ORDER BY appointment_count DESC;

-- 3. Monthly revenue summary from billing
SELECT FORMAT(billing_date, 'yyyy-MM') AS month, SUM(amount) AS total_revenue
FROM Billing
WHERE payment_status = 'Paid'
GROUP BY FORMAT(billing_date, 'yyyy-MM')
ORDER BY month;

-- 4. Most frequently prescribed medicines
SELECT medicine_name, COUNT(*) AS times_prescribed
FROM Prescriptions
GROUP BY medicine_name
ORDER BY times_prescribed DESC;

-- 5. Patients with pending bills
SELECT p.name AS patient, b.amount, b.billing_date
FROM Billing b
JOIN Patients p ON b.patient_id = p.patient_id
WHERE b.payment_status = 'Pending'
ORDER BY b.billing_date;
