-- Project 2: Healthcare Appointments Analysis - SQL Queries
-- Table: healthcare_appointments (import healthcare_appointments_cleaned.csv into SQLite)
-- File: 800 appointments, Jan-Jun 2026. Dates are stored as text "M/D/YYYY", e.g. 4/22/2026.

-- Q1 + Q2 Combined: Appointments and Avg Wait per Department
SELECT
    Department,
    COUNT(*) AS Total_Appointments,
    ROUND(AVG(Wait_Time_Minutes), 2) AS Avg_Wait_Time
FROM healthcare_appointments
GROUP BY Department
ORDER BY Avg_Wait_Time DESC;

-- Q1 only: How many appointments in each department?
SELECT Department, COUNT(*) AS Total_Appointments
FROM healthcare_appointments
GROUP BY Department
ORDER BY Total_Appointments DESC;

-- Q3: How many appointments were Completed, Cancelled, and No-show?
SELECT Status, COUNT(*) AS Total_Appointments
FROM healthcare_appointments
GROUP BY Status
ORDER BY Total_Appointments DESC;

-- Extra: Status by Department (which department has the most cancellations?)
SELECT Department, Status, COUNT(*) AS Total_Appointments
FROM healthcare_appointments
GROUP BY Department, Status
ORDER BY Department, Total_Appointments DESC;

-- Extra: Cancelled appointments only, by Department
SELECT Department, COUNT(*) AS Cancelled_Appointments
FROM healthcare_appointments
WHERE Status = 'Cancelled'
GROUP BY Department
ORDER BY Cancelled_Appointments DESC;

-- Extra: Avg Wait by Status
SELECT Status, COUNT(*) AS Total_Appointments,
       ROUND(AVG(Wait_Time_Minutes), 2) AS Avg_Wait_Time
FROM healthcare_appointments
GROUP BY Status;

-- Extra: Avg Wait by Appointment Type
SELECT Appointment_Type, COUNT(*) AS Total_Appointments,
       ROUND(AVG(Wait_Time_Minutes), 2) AS Avg_Wait_Time
FROM healthcare_appointments
GROUP BY Appointment_Type
ORDER BY Avg_Wait_Time DESC;

-- Extra: Overall KPIs
SELECT COUNT(*) AS Total_Appointments,
       ROUND(AVG(Wait_Time_Minutes), 2) AS Overall_Avg_Wait,
       MIN(Wait_Time_Minutes) AS Min_Wait,
       MAX(Wait_Time_Minutes) AS Max_Wait
FROM healthcare_appointments;

-- Extra: Appointments by month (Appointment_Date is stored as text "M/D/YYYY")

SELECT substr(Appointment_Date, length(Appointment_Date)-3) || '-' ||
       printf('%02d', CAST(substr(Appointment_Date, 1, instr(Appointment_Date,'/')-1) AS INTEGER)) AS Month,
       COUNT(*) AS Total_Appointments,
       ROUND(AVG(Wait_Time_Minutes), 2) AS Avg_Wait_Time
FROM healthcare_appointments
GROUP BY Month ORDER BY Month;
