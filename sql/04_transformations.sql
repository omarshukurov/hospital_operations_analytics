CREATE TABLE dim_patient(
patient_id INT PRIMARY KEY,
gender NVARCHAR(20),
date_of_birth DATE
);

INSERT INTO dim_patient
SELECT DISTINCT 
patient_id,
gender,
date_of_birth
FROM stg_patients


CREATE TABLE dim_doctor(
doctor_id INT PRIMARY KEY,
first_name NVARCHAR(50),
last_name NVARCHAR(50),
doctor_name NVARCHAR(100),
specialization NVARCHAR(100)
);

INSERT INTO dim_doctor
SELECT distinct
doctor_id,
first_name,
last_name,
CONCAT(first_name, ' ', last_name) as doctor_name,
specialization
FROM stg_doctors


CREATE TABLE dim_date(
date_key DATE PRIMARY KEY,
year INT,
month INT,
month_name NVARCHAR(20),
day INT
);

INSERT INTO dim_date
SELECT DISTINCT
appointment_date,
year(appointment_date),
month(appointment_date),
DATENAME(month, appointment_date),
DAY(appointment_date)
FROM stg_appointments


CREATE TABLE fact_appointments(
appointment_id NVARCHAR(20) PRIMARY KEY,
patient_id INT,
doctor_id INT,
appointment_date DATE,
status NVARCHAR(20),
CONSTRAINT fk_appt_patient FOREIGN KEY(patient_id) REFERENCES dim_patient(patient_id),
CONSTRAINT fk_appt_doctor FOREIGN KEY(doctor_id) REFERENCES dim_doctor(doctor_id)
);

INSERT INTO fact_appointments
SELECT 
appointment_id,
patient_id,
doctor_id,
appointment_date,
status
FROM stg_appointments;


CREATE TABLE fact_treatments(
treatment_id NVARCHAR(20) PRIMARY KEY,
appointment_id NVARCHAR(20),
treatment_date DATE,
treatment_type NVARCHAR(100)
);

INSERT INTO fact_treatments
SELECT 
treatment_id,
appointment_id,
treatment_date,
treatment_type
FROM stg_treatments


CREATE TABLE fact_billing(
bill_id NVARCHAR(20),
treatment_id NVARCHAR(20),
bill_date DATE,
amount DECIMAL(12, 2),
payment_status NVARCHAR(20)
);

INSERT INTO fact_billing
SELECT
bill_id,
treatment_id,
bill_date,
amount,
payment_status
FROM stg_billing

-- Appointment completion rate --
SELECT COUNT(CASE WHEN status = 'Completed' THEN 1 END)*1.0 / COUNT(*) as completion_rate 
FROM fact_appointments;

-- REVENUE BY DOCTOR -- Doctor information was only available at appointment level, so I modeled doctor as a dimension and linked it via appointments to treatments and billing. --
SELECT
  d.doctor_name,
  SUM(b.amount) AS total_revenue
FROM fact_billing b
JOIN fact_treatments t
  ON b.treatment_id = t.treatment_id
JOIN fact_appointments a
  ON t.appointment_id = a.appointment_id
JOIN dim_doctor d
  ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_name
ORDER BY SUM(b.amount) desc;