-- ============================================
-- ZONDI HEALTH CLINIC — ANALYSIS QUERIES
-- Author: Sithembele Zondi
-- ============================================

-- 1. All registered patients
SELECT 
    patient_id,
    first_name || ' ' || last_name AS full_name,
    date_of_birth,
    gender,
    medical_aid,
    registered_date
FROM patients
ORDER BY registered_date;

-- 2. Appointment summary by status
SELECT 
    status,
    COUNT(*) AS total,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM appointments), 1) AS percentage
FROM appointments
GROUP BY status
ORDER BY total DESC;

-- 3. Number of appointments per doctor
SELECT 
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialisation,
    COUNT(a.appointment_id) AS total_appointments,
    SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed
FROM doctors d
LEFT JOIN appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id
ORDER BY total_appointments DESC;

-- 4. Revenue summary
SELECT 
    ROUND(SUM(amount), 2) AS total_billed,
    ROUND(SUM(CASE WHEN paid = 1 THEN amount ELSE 0 END), 2) AS total_paid,
    ROUND(SUM(CASE WHEN paid = 0 THEN amount ELSE 0 END), 2) AS total_outstanding,
    COUNT(CASE WHEN paid = 0 THEN 1 END) AS unpaid_bills
FROM billing;

-- 5. Revenue by payment method
SELECT 
    payment_method,
    COUNT(*) AS transactions,
    ROUND(SUM(amount), 2) AS total_amount
FROM billing
WHERE paid = 1
GROUP BY payment_method
ORDER BY total_amount DESC;

-- 6. Full patient appointment history
SELECT 
    p.first_name || ' ' || p.last_name AS patient_name,
    d.first_name || ' ' || d.last_name AS doctor_name,
    d.specialisation,
    a.appointment_date,
    a.status,
    a.reason
FROM appointments a
JOIN patients p ON a.patient_id = p.patient_id
JOIN doctors d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date;

-- 7. Diagnoses and their prescriptions
SELECT 
    p.first_name || ' ' || p.last_name AS patient_name,
    di.diagnosis_desc,
    di.diagnosed_date,
    pr.medication_name,
    pr.dosage,
    pr.duration_days
FROM diagnoses di
JOIN patients p ON di.patient_id = p.patient_id
LEFT JOIN prescriptions pr ON di.diagnosis_id = pr.diagnosis_id
ORDER BY di.diagnosed_date;

-- 8. Patients with unpaid bills
SELECT 
    p.first_name || ' ' || p.last_name AS patient_name,
    p.phone,
    b.amount AS outstanding_amount,
    a.appointment_date
FROM billing b
JOIN patients p ON b.patient_id = p.patient_id
JOIN appointments a ON b.appointment_id = a.appointment_id
WHERE b.paid = 0
ORDER BY b.amount DESC;

-- 9. Most common diagnoses
SELECT 
    diagnosis_desc,
    COUNT(*) AS frequency
FROM diagnoses
GROUP BY diagnosis_desc
ORDER BY frequency DESC;

-- 10. Monthly appointments trend
SELECT 
    strftime('%Y-%m', appointment_date) AS month,
    COUNT(*) AS total_appointments,
    SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
    SUM(CASE WHEN status = 'No Show' THEN 1 ELSE 0 END) AS no_shows
FROM appointments
GROUP BY month
ORDER BY month;