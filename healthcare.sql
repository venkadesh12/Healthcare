create database healthcare;
use healthcare;
select * from appointments;
select * from diagnoses ;
select * from doctors;
select * from medications;
select * from patients;

#Task 1 : Write a query to fetch details of all completed appointments, including the patient’s name, doctor’s name, and specialization.

select appointments.appointment_id,appointments.patient_id,patients.name,appointments.doctor_id,doctors.name,doctors.specialization from appointments
join doctors on appointments.doctor_id=doctors.doctor_id
join patients on appointments.patient_id=patients.patient_id order by appointment_id;

#Task 2 : Retrieve all patients who have never had an appointment. Include their name, contact details, and address in the output. 

select patients.patient_id,patients.name,patients.contact_number,patients.address from patients 
left join appointments on patients.patient_id = appointments.patient_id
where appointments.patient_id is null;

#Task 3 : Find the total number of diagnoses for each doctor, including doctors who haven’t diagnosed any patients. Display the doctor’s name, specialization, and total diagnoses.  

select doctors.doctor_id,doctors.name,doctors.specialization,count(diagnoses.diagnosis_id) as No_of_diagnosis from doctors
right join diagnoses on doctors.doctor_id=diagnoses.doctor_id
group by doctors.doctor_id order by doctors.doctor_id;

#Task 4 : Write a query to identify mismatches between the appointments and diagnoses tables. Include all appointments and diagnoses with their corresponding patient and doctor details.

select patients.patient_id,appointments.appointment_id,appointments.doctor_id,diagnoses.diagnosis_id from patients 
join appointments on patients.patient_id= appointments.patient_id
join diagnoses on patients.patient_id=diagnoses.patient_id;

#Task 5 : : For each doctor, rank their patients based on the number of appointments in descending order

select doctor_id,rank () over (order by count(appointment_id)) as Rank_no from appointments group by doctor_id;

#Task 6 : Write a query to categorize patients by age group (e.g., 18-30, 31-50, 51+). Count he number of patients in each age group

select 
case when age between 18 and 30 then '18-30'
when age between 31 and 50 then '31-50'
when age >51 then '51+' else 'NA' end as age_group,count(age) as N0_of_patients from patients group by age_group;

#Task 7 : Retrieve a list of patients whose contact numbers end with "1234" and display their names in uppercase.

select upper(name) as Patient_name, contact_number from patients where contact_number like '%1234';

#Task 8 : Calculate the average duration (in days) for which medications are prescribed for each diagnosis.

select diagnosis_id,avg(datediff(end_date,start_date)) as days from medications group by diagnosis_id order by diagnosis_id;

#Task 9 : Write a query to identify the doctor who has attended the most unique patients. Include the doctor’s name, specialization, and the count of unique patients. Expected Learning: Combining Joins, Grouping, and COUNT(DISTINCT)

select doctors.doctor_id,doctors.name as doctor_name,doctors.specialization,count(distinct appointments.patient_id) as unique_patients from doctors 
join appointments  on doctors.doctor_id = appointments.doctor_id
group by doctors.doctor_id, doctors.name, doctors.specialization
order by unique_patients desc;