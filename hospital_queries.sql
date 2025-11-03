-- Hospital Management System Queries

-- 1. List all appointments for a specific doctor (e.g., doctor_id = 1)
-- This query joins Appointments with Patients to get patient details, and filters by doctor_id.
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

-- 2. Retrieve patient history by patient ID (e.g., patient_id = 1)
-- This query lists all appointments for a patient, including doctor details.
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

-- 3. Count total patients treated by each doctor
-- This query counts distinct patients per doctor from completed appointments.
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
