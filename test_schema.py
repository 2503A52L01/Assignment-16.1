import sqlite3

# Connect to an in-memory SQLite database
conn = sqlite3.connect(':memory:')
cursor = conn.cursor()

# Read and execute the hospital schema
with open('hospital_schema.sql', 'r') as f:
    schema = f.read()

try:
    cursor.executescript(schema)
    print("Hospital schema executed successfully.")

    # Insert sample data
    cursor.execute("""
    INSERT INTO Doctors (name, specialty, phone, email, hire_date)
    VALUES ('Dr. John Smith', 'Cardiology', '123-456-7890', 'john.smith@hospital.com', '2020-01-15')
    """)

    cursor.execute("""
    INSERT INTO Patients (name, dob, gender, phone, email, address)
    VALUES ('Alice Johnson', '1990-05-20', 'F', '987-654-3210', 'alice.johnson@email.com', '123 Main St')
    """)

    cursor.execute("""
    INSERT INTO Appointments (doctor_id, patient_id, appointment_date, appointment_time, status, notes)
    VALUES (1, 1, '2023-12-01', '10:00:00', 'Scheduled', 'Routine checkup')
    """)

    print("Sample data inserted successfully.")

    # Execute the hospital queries and display results

    # Query 1: List all appointments for a specific doctor (doctor_id = 1)
    print("\nAppointments for Doctor 1:")
    cursor.execute("""
        SELECT
            a.appointment_id,
            a.appointment_date,
            a.appointment_time,
            a.status,
            a.notes,
            p.name AS patient_name,
            p.phone AS patient_phone,
            p.email AS patient_email
        FROM
            Appointments a
        JOIN
            Patients p ON a.patient_id = p.patient_id
        WHERE
            a.doctor_id = 1
        ORDER BY
            a.appointment_date, a.appointment_time;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

    # Query 2: Retrieve patient history by patient ID (patient_id = 1)
    print("\nPatient History for Patient 1:")
    cursor.execute("""
        SELECT
            a.appointment_id,
            a.appointment_date,
            a.appointment_time,
            a.status,
            a.notes,
            d.name AS doctor_name,
            d.specialty AS doctor_specialty,
            d.phone AS doctor_phone,
            d.email AS doctor_email
        FROM
            Appointments a
        JOIN
            Doctors d ON a.doctor_id = d.doctor_id
        WHERE
            a.patient_id = 1
        ORDER BY
            a.appointment_date DESC, a.appointment_time DESC;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

    # Query 3: Count total patients treated by each doctor
    print("\nTotal Patients Treated by Each Doctor:")
    cursor.execute("""
        SELECT
            d.doctor_id,
            d.name AS doctor_name,
            d.specialty,
            COUNT(DISTINCT a.patient_id) AS total_patients_treated
        FROM
            Doctors d
        LEFT JOIN
            Appointments a ON d.doctor_id = a.doctor_id AND a.status = 'Completed'
        GROUP BY
            d.doctor_id, d.name, d.specialty
        ORDER BY
            total_patients_treated DESC;
    """)
    results = cursor.fetchall()
    for row in results:
        print(row)

except sqlite3.Error as e:
    print(f"An error occurred: {e}")

finally:
    conn.close()
