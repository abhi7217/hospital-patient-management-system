"""
cli.py
A simple command-line interface for interacting with the Hospital
Patient Management System database.
"""

from db_connection import get_connection


def add_patient(conn):
    name = input("Name: ")
    dob = input("Date of birth (YYYY-MM-DD): ")
    gender = input("Gender (M/F/O): ")
    contact = input("Contact number: ")
    address = input("Address: ")

    cursor = conn.cursor()
    cursor.execute(
        "INSERT INTO Patients (name, date_of_birth, gender, contact_number, address) "
        "VALUES (?, ?, ?, ?, ?)",
        name, dob, gender, contact, address
    )
    conn.commit()
    print("Patient added successfully.\n")


def book_appointment(conn):
    patient_id = input("Patient ID: ")
    doctor_id = input("Doctor ID: ")
    appointment_date = input("Appointment date/time (YYYY-MM-DD HH:MM): ")

    cursor = conn.cursor()
    cursor.execute(
        "{CALL BookAppointment (?, ?, ?)}",
        patient_id, doctor_id, appointment_date
    )
    conn.commit()
    print("Appointment booked.\n")


def view_department_report(conn):
    cursor = conn.cursor()
    cursor.execute("""
        SELECT d.name AS department, COUNT(DISTINCT a.patient_id) AS total_patients
        FROM Appointments a
        JOIN Doctors doc ON a.doctor_id = doc.doctor_id
        JOIN Departments d ON doc.department_id = d.department_id
        WHERE a.status = 'Completed'
        GROUP BY d.name
        ORDER BY total_patients DESC
    """)
    rows = cursor.fetchall()

    print("\nDepartment | Patients Treated")
    print("-" * 30)
    for row in rows:
        print(f"{row.department:<15} | {row.total_patients}")
    print()


def main_menu():
    conn = get_connection()

    actions = {
        "1": ("Add a new patient", add_patient),
        "2": ("Book an appointment", book_appointment),
        "3": ("View department report", view_department_report),
    }

    while True:
        print("\n=== Hospital Patient Management System ===")
        for key, (label, _) in actions.items():
            print(f"{key}. {label}")
        print("0. Exit")

        choice = input("Choose an option: ")
        if choice == "0":
            break
        elif choice in actions:
            actions[choice][1](conn)
        else:
            print("Invalid option, try again.")

    conn.close()


if __name__ == "__main__":
    main_menu()
