-- stored_procedures.sql
-- Reusable stored procedures for the Hospital Patient Management System

-- Book a new appointment
CREATE PROCEDURE BookAppointment
    @PatientId INT,
    @DoctorId INT,
    @AppointmentDate DATETIME
AS
BEGIN
    INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status)
    VALUES (@PatientId, @DoctorId, @AppointmentDate, 'Scheduled');
END;
GO

-- Mark an appointment as completed and generate a bill
CREATE PROCEDURE CompleteAppointmentAndBill
    @AppointmentId INT,
    @Amount DECIMAL(10, 2)
AS
BEGIN
    DECLARE @PatientId INT;
    SELECT @PatientId = patient_id FROM Appointments WHERE appointment_id = @AppointmentId;

    UPDATE Appointments
    SET status = 'Completed'
    WHERE appointment_id = @AppointmentId;

    INSERT INTO Billing (patient_id, appointment_id, amount, payment_status)
    VALUES (@PatientId, @AppointmentId, @Amount, 'Pending');
END;
GO

-- Cancel an appointment
CREATE PROCEDURE CancelAppointment
    @AppointmentId INT
AS
BEGIN
    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = @AppointmentId;
END;
GO
