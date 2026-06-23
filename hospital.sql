CREATE DATABASE hospital_db;

USE hospital_db;
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(15),
    disease VARCHAR(100),
    admission_date DATE
);

INSERT INTO patients VALUES
(1,'Arun Kumar',34,'Male','9876543210','Fever','2026-01-10'),
(2,'Priya Sharma',28,'Female','9876543211','Diabetes','2026-01-12'),
(3,'Rahul Das',45,'Male','9876543212','Heart Issue','2026-01-15'),
(4,'Meena Devi',30,'Female','9876543213','Migraine','2026-01-18'),
(5,'Suresh Patel',52,'Male','9876543214','BP','2026-01-20'),
(6,'Anita Roy',26,'Female','9876543215','Fever','2026-01-22'),
(7,'Karan Singh',40,'Male','9876543216','Asthma','2026-01-25'),
(8,'Neha Gupta',33,'Female','9876543217','Allergy','2026-01-26'),
(9,'Ravi Verma',60,'Male','9876543218','Diabetes','2026-01-27'),
(10,'Pooja Mehta',22,'Female','9876543219','Cold','2026-01-28'),
(11,'Ajay Kumar',36,'Male','9876543220','Fever','2026-02-01'),
(12,'Sneha Reddy',29,'Female','9876543221','Skin Infection','2026-02-02'),
(13,'Vikram Rao',50,'Male','9876543222','Heart Issue','2026-02-03'),
(14,'Deepa Iyer',41,'Female','9876543223','BP','2026-02-05'),
(15,'Ramesh Gupta',55,'Male','9876543224','Diabetes','2026-02-07'),
(16,'Kavita Joshi',31,'Female','9876543225','Migraine','2026-02-09'),
(17,'Manoj Sharma',48,'Male','9876543226','Asthma','2026-02-11'),
(18,'Sunita Nair',38,'Female','9876543227','Fever','2026-02-12'),
(19,'Harish Patel',44,'Male','9876543228','Allergy','2026-02-13'),
(20,'Lakshmi Devi',35,'Female','9876543229','Cold','2026-02-14');



SELECT * FROM patients;
#1. Find total number of patients
select count(*) as total_patients from patients;
#2. Find average age of patients
select avg(age) as average_age from patients;
#3. Find maximum patient age
SELECT MAX(age) FROM patients;
#4. Find minimum patient age
SELECT MIN(age) FROM patients;
#5. Count patients per disease
SELECT disease,COUNT(*) AS patient_count FROM patients GROUP BY disease;
#6. Find diseases affecting more than 2 patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
HAVING COUNT(*) > 2;
#7. Find diseases affecting exactly 1 patient
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
HAVING COUNT(*) = 1;
#8. Find diseases affecting the highest number of patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
ORDER BY patient_count DESC
LIMIT 1;
#9. Find diseases affecting the least number of patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
ORDER BY patient_count ASC
LIMIT 1;
#10. Find diseases where average patient age is above 40
SELECT disease,
       AVG(age) AS average_age
FROM patients
GROUP BY disease
HAVING AVG(age) > 40;
#11. Find diseases where maximum patient age exceeds 50
SELECT disease,
       MAX(age) AS max_age
FROM patients
GROUP BY disease
HAVING MAX(age) > 50;
#12. Find diseases where minimum patient age is below 30
SELECT disease,
       MIN(age) AS min_age
FROM patients
GROUP BY disease
HAVING MIN(age) < 30;
#13. Find admission dates with more than one patient
SELECT admission_date,
       COUNT(*) AS patient_count
FROM patients
GROUP BY admission_date
HAVING COUNT(*) > 1;
#14. Find number of patients admitted each day
SELECT admission_date,
       COUNT(*) AS patient_count
FROM patients
GROUP BY admission_date;
#15. Find number of patients admitted each month
SELECT MONTH(admission_date) AS month,
       COUNT(*) AS patient_count
FROM patients
GROUP BY MONTH(admission_date);
#16. Find earliest admission date
SELECT MIN(admission_date) AS earliest_date FROM patients;
#17. Find latest admission date
SELECT MAX(admission_date) AS latest_date FROM patients;
#18. Find patients admitted before February 1, 2025
SELECT *
FROM patients
WHERE admission_date < '2025-02-01';
#19. Find patients admitted after January 25, 2025
SELECT *
FROM patients
WHERE admission_date > '2025-01-25';
#20. Find patients admitted between two dates
SELECT *
FROM patients
WHERE admission_date
BETWEEN '2025-01-15' AND '2025-02-05';
#21. Find diseases where total patient age exceeds 100
SELECT disease,
       SUM(age) AS total_age
FROM patients
GROUP BY disease
HAVING SUM(age) > 100;
#22. Find diseases with average patient age above hospital average
SELECT disease,
       AVG(age) AS avg_age
FROM patients
GROUP BY disease
HAVING AVG(age) >
(
    SELECT AVG(age)
    FROM patients
);
#23. Find patients older than average patient age
SELECT *
FROM patients
WHERE age >
(
    SELECT AVG(age)
    FROM patients
);
#24. Find patients younger than average patient age
SELECT *
FROM patients
WHERE age <
(
    SELECT AVG(age)
    FROM patients
);
#25. Find patients with same age
SELECT age,
       COUNT(*) AS count
FROM patients
GROUP BY age
HAVING COUNT(*) > 1;
#26. Find diseases shared by multiple patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
HAVING COUNT(*) > 1;
#27. Find patients whose disease contains 'Heart'
SELECT *
FROM patients
WHERE disease LIKE '%Heart%';
#28. Find patients whose disease contains 'Allergy'
SELECT *
FROM patients
WHERE disease LIKE '%Allergy%';
#29. Find diseases starting with 'A'
SELECT DISTINCT disease
FROM patients
WHERE disease LIKE 'A%';
#30. Find diseases ending with 's'
SELECT DISTINCT disease
FROM patients
WHERE disease LIKE '%s';
#31. Find diseases having exactly two patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
HAVING COUNT(*) = 2;
#32. Find diseases having more male patients than female patients
SELECT disease
FROM patients
GROUP BY disease
HAVING SUM(gender='Male') >
       SUM(gender='Female');
#33. Find diseases having more female patients than male patients
SELECT disease
FROM patients
GROUP BY disease
HAVING SUM(gender='Female') >
       SUM(gender='Male');
#34. Find diseases where male patient count equals female count
SELECT disease
FROM patients
GROUP BY disease
HAVING SUM(gender='Male') =
       SUM(gender='Female');
#35. Find diseases where average patient age exceeds 35
SELECT disease,
       AVG(age) AS avg_age
FROM patients
GROUP BY disease
HAVING AVG(age) > 35;
#36. Rank diseases based on patient count
SELECT disease,
       COUNT(*) AS patient_count,
       RANK() OVER(ORDER BY COUNT(*) DESC) AS disease_rank
FROM patients
GROUP BY disease;
#37. Find top 3 diseases with most patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
ORDER BY patient_count DESC
LIMIT 3;
#38. Find bottom 3 diseases with least patients
SELECT disease,
       COUNT(*) AS patient_count
FROM patients
GROUP BY disease
ORDER BY patient_count ASC
LIMIT 3;
#39. Find diseases with duplicate entries
SELECT disease,
       COUNT(*) AS count
FROM patients
GROUP BY disease
HAVING COUNT(*) > 1;
#40. Find distinct diseases
SELECT DISTINCT disease
FROM patients;
#41. Find patient names with longest length
SELECT patient_name
FROM patients
WHERE LENGTH(patient_name) =
(
    SELECT MAX(LENGTH(patient_name))
    FROM patients
);
#42. Find patient names with shortest length
SELECT patient_name
FROM patients
WHERE LENGTH(patient_name) =
(
    SELECT MIN(LENGTH(patient_name))
    FROM patients
);
#43. Find patients admitted on the same date
SELECT admission_date,
       COUNT(*) AS patient_count
FROM patients
GROUP BY admission_date
HAVING COUNT(*) > 1;
#44. Find diseases appearing only once
SELECT disease
FROM patients
GROUP BY disease
HAVING COUNT(*) = 1;
#45. Find diseases appearing more than once
SELECT disease
FROM patients
GROUP BY disease
HAVING COUNT(*) > 1;
SELECT *
FROM patients
WHERE age =
(
    SELECT MAX(age)
    FROM patients
);
#47. Find patients whose age equals minimum age
SELECT *
FROM patients
WHERE age =
(
    SELECT MIN(age)
    FROM patients
);
#48. Find patients whose admission date equals earliest date
SELECT *
FROM patients
WHERE admission_date =
(
    SELECT MIN(admission_date)
    FROM patients
);
#49. Find patients whose admission date equals latest date
SELECT *
FROM patients
WHERE admission_date =
(
    SELECT MAX(admission_date)
    FROM patients
);
#50. Rank patients based on age
SELECT patient_name,
       age,
       RANK() OVER(ORDER BY age DESC) AS age_rank
FROM patients;
#51. Find top 5 oldest patients
SELECT *
FROM patients
ORDER BY age DESC
LIMIT 5;
#52. Find top 5 youngest patients
SELECT *
FROM patients
ORDER BY age ASC
LIMIT 5;
#53. Calculate running count of patients by admission date
SELECT admission_date,
       COUNT(*) AS daily_count,
       SUM(COUNT(*)) OVER (ORDER BY admission_date) AS running_count
FROM patients
GROUP BY admission_date;
#54. Calculate cumulative patient count
SELECT patient_id,
       patient_name,
       admission_date,
       COUNT(*) OVER (ORDER BY admission_date) AS cumulative_count
FROM patients;
#55. Find age difference from average age
SELECT patient_name,
       age,
       age - (SELECT AVG(age) FROM patients) AS age_difference
FROM patients;
#56. Calculate percentage of patients per disease
SELECT disease,
       COUNT(*) AS patient_count,
       ROUND(COUNT(*) * 100.0 /
       (SELECT COUNT(*) FROM patients), 2) AS percentage
FROM patients
GROUP BY disease;
#57. Rank patients within each disease by age
SELECT patient_name,
       disease,
       age,
       RANK() OVER(PARTITION BY disease ORDER BY age DESC) AS rank_in_disease
FROM patients;
#58. Find first patient admitted for each disease
SELECT *
FROM (
    SELECT patient_name,
           disease,
           admission_date,
           ROW_NUMBER() OVER(PARTITION BY disease ORDER BY admission_date) AS rn
    FROM patients
) t
WHERE rn = 1;
#59. Find last patient admitted for each disease
SELECT *
FROM (
    SELECT patient_name,
           disease,
           admission_date,
           ROW_NUMBER() OVER(PARTITION BY disease ORDER BY admission_date DESC) AS rn
    FROM patients
) t
WHERE rn = 1;
#60. Find disease with highest average age
SELECT disease,
       AVG(age) AS avg_age
FROM patients
GROUP BY disease
ORDER BY avg_age DESC
LIMIT 1;

#Doctor Schedules Table
CREATE TABLE doctor_schedules (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100),
    specialization VARCHAR(100),
    available_day VARCHAR(20),
    available_time VARCHAR(50)
);

INSERT INTO doctor_schedules VALUES
(1,'Dr. Rajesh','Cardiologist','Monday','10AM-2PM'),
(2,'Dr. Anita','Dermatologist','Tuesday','11AM-3PM'),
(3,'Dr. Kumar','General Physician','Wednesday','9AM-1PM'),
(4,'Dr. Sneha','Neurologist','Thursday','10AM-2PM'),
(5,'Dr. Vikram','Orthopedic','Friday','12PM-4PM'),
(6,'Dr. Meera','Gynecologist','Saturday','9AM-1PM'),
(7,'Dr. Arjun','ENT','Monday','2PM-6PM'),
(8,'Dr. Pooja','Pediatrician','Tuesday','10AM-2PM'),
(9,'Dr. Ravi','Cardiologist','Wednesday','11AM-3PM'),
(10,'Dr. Nisha','Dentist','Thursday','9AM-12PM'),
(11,'Dr. Sanjay','Orthopedic','Friday','1PM-5PM'),
(12,'Dr. Deepa','Neurologist','Saturday','10AM-2PM'),
(13,'Dr. Manoj','General Physician','Monday','8AM-12PM'),
(14,'Dr. Kavita','Dermatologist','Tuesday','1PM-4PM'),
(15,'Dr. Suresh','ENT','Wednesday','2PM-6PM');

#Billing Table

CREATE TABLE billing (
    bill_id INT PRIMARY KEY,
    patient_id INT,
    treatment VARCHAR(100),
    doctor_fee DECIMAL(10,2),
    medicine_cost DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (patient_id) REFERENCES patients(patient_id)
);


INSERT INTO billing VALUES
(1,1,'General Checkup',500,300,800,'Paid'),
(2,2,'Diabetes Test',700,400,1100,'Paid'),
(3,3,'Heart Scan',2000,800,2800,'Pending'),
(4,4,'Migraine Treatment',600,200,800,'Paid'),
(5,5,'BP Check',500,150,650,'Paid'),
(6,6,'Fever Treatment',400,200,600,'Paid'),
(7,7,'Asthma Treatment',900,350,1250,'Pending'),
(8,8,'Allergy Test',800,300,1100,'Paid'),
(9,9,'Diabetes Check',700,300,1000,'Pending'),
(10,10,'Cold Treatment',300,150,450,'Paid'),
(11,11,'Fever Check',400,200,600,'Paid'),
(12,12,'Skin Treatment',800,250,1050,'Pending'),
(13,13,'Heart Consultation',1500,500,2000,'Paid'),
(14,14,'BP Treatment',600,200,800,'Paid'),
(15,15,'Diabetes Treatment',900,300,1200,'Pending');

#61. Find total hospital revenue
SELECT SUM(total_amount) AS total_revenue
FROM billing;
#62. Find average billing amount
SELECT AVG(total_amount) AS average_bill
FROM billing;
#63. Find highest billing amount
SELECT MAX(total_amount) AS highest_bill
FROM billing;
#64. Find lowest billing amount
SELECT MIN(total_amount) AS lowest_bill
FROM billing;
#65. Count billing records
SELECT COUNT(*) AS total_bills
FROM billing;
#66. Find treatments generating total revenue
SELECT treatment,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY treatment;
#67. Find treatments generating highest revenue
SELECT treatment,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY treatment
ORDER BY revenue DESC
LIMIT 1;
#68. Find treatments generating lowest revenue
SELECT treatment,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY treatment
ORDER BY revenue ASC
LIMIT 1;
#69. Find treatments performed most frequently
SELECT treatment,
       COUNT(*) AS frequency
FROM billing
GROUP BY treatment
ORDER BY frequency DESC
LIMIT 1;
#70. Find treatments performed least frequently
SELECT treatment,
       COUNT(*) AS frequency
FROM billing
GROUP BY treatment
ORDER BY frequency ASC
LIMIT 1;
#71. Find treatments where average bill exceeds 1000
SELECT treatment,
       AVG(total_amount) AS average_bill
FROM billing
GROUP BY treatment
HAVING AVG(total_amount) > 1000;
#72. Find treatments where total revenue exceeds 2000
SELECT treatment,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY treatment
HAVING SUM(total_amount) > 2000;
#73. Find treatments where billing count exceeds 2
SELECT treatment,
       COUNT(*) AS bill_count
FROM billing
GROUP BY treatment
HAVING COUNT(*) > 2;
#74. Find treatments where minimum bill is below 600
SELECT treatment,
       MIN(total_amount) AS minimum_bill
FROM billing
GROUP BY treatment
HAVING MIN(total_amount) < 600;
#75. Find treatments where maximum bill exceeds 1500
SELECT treatment,
       MAX(total_amount) AS maximum_bill
FROM billing
GROUP BY treatment
HAVING MAX(total_amount) > 1500;
#76. Find patients with billing above average
SELECT *
FROM billing
WHERE total_amount >
(
    SELECT AVG(total_amount)
    FROM billing
);
#77. Find patients with billing below average
SELECT *
FROM billing
WHERE total_amount <
(
    SELECT AVG(total_amount)
    FROM billing
);
#78. Find bills equal to average billing
SELECT *
FROM billing
WHERE total_amount =
(
    SELECT AVG(total_amount)
    FROM billing
);
#79. Find bills above maximum medicine cost
SELECT *
FROM billing
WHERE total_amount >
(
    SELECT MAX(medicine_cost)
    FROM billing
);
#80. Find bills where medicine cost exceeds doctor fee
SELECT *
FROM billing
WHERE medicine_cost > doctor_fee;
#81. Find bills where doctor fee exceeds medicine cost
SELECT *
FROM billing
WHERE doctor_fee > medicine_cost;
#82. Find pending payment bills
SELECT *
FROM billing
WHERE payment_status = 'Pending';
#83. Count pending payment bills
SELECT COUNT(*) AS pending_bill_count
FROM billing
WHERE payment_status = 'Pending';
#84. Count paid bills
SELECT COUNT(*) AS paid_bill_count
FROM billing
WHERE payment_status = 'Paid';
#85. Find treatments with pending payments
SELECT DISTINCT treatment
FROM billing
WHERE payment_status = 'Pending';
#86. Find treatments with paid payments
SELECT DISTINCT treatment
FROM billing
WHERE payment_status = 'Paid';
#87. Find average medicine cost per treatment
SELECT treatment,
       AVG(medicine_cost) AS avg_medicine_cost
FROM billing
GROUP BY treatment;
#88. Find maximum medicine cost per treatment
SELECT treatment,
       MAX(medicine_cost) AS max_medicine_cost
FROM billing
GROUP BY treatment;
#89. Find minimum medicine cost per treatment
SELECT treatment,
       MIN(medicine_cost) AS min_medicine_cost
FROM billing
GROUP BY treatment;
#90. Find treatments with medicine cost above average
SELECT treatment,
       AVG(medicine_cost) AS avg_medicine_cost
FROM billing
GROUP BY treatment
HAVING AVG(medicine_cost) >
(
    SELECT AVG(medicine_cost)
    FROM billing
);
#91. Find treatments with medicine cost below average
SELECT treatment,
       AVG(medicine_cost) AS avg_medicine_cost
FROM billing
GROUP BY treatment
HAVING AVG(medicine_cost) <
(
    SELECT AVG(medicine_cost)
    FROM billing
);
#92. Find second highest bill
SELECT DISTINCT total_amount
FROM billing
ORDER BY total_amount DESC
LIMIT 1,1;
#93. Find third highest bill
SELECT DISTINCT total_amount
FROM billing
ORDER BY total_amount DESC
LIMIT 2,1;
#94. Find top 3 billing amounts
SELECT total_amount
FROM billing
ORDER BY total_amount DESC
LIMIT 3;
#95. Find top 5 medicine costs
SELECT medicine_cost
FROM billing
ORDER BY medicine_cost DESC
LIMIT 5;
#96. Find billing grouped by treatment
SELECT treatment,
       COUNT(*) AS bill_count
FROM billing
GROUP BY treatment;
#97. Find revenue per treatment
SELECT treatment,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY treatment;
#98. Find average billing per treatment
SELECT treatment,
       AVG(total_amount) AS average_bill
FROM billing
GROUP BY treatment;
SELECT treatment,
       SUM(doctor_fee) AS total_doctor_fee
FROM billing
GROUP BY treatment;
#100. Find total medicine cost per treatment
SELECT treatment,
       SUM(medicine_cost) AS total_medicine_cost
FROM billing
GROUP BY treatment;
#101. Find treatments with highest doctor fee total
SELECT treatment,
       SUM(doctor_fee) AS total_doctor_fee
FROM billing
GROUP BY treatment
ORDER BY total_doctor_fee DESC
LIMIT 1;
#102. Find treatments with highest medicine cost total
SELECT treatment,
       SUM(medicine_cost) AS total_medicine_cost
FROM billing
GROUP BY treatment
ORDER BY total_medicine_cost DESC
LIMIT 1;
#103. Find billing percentage contribution per treatment
SELECT treatment,
       ROUND(
           SUM(total_amount)*100/
           (SELECT SUM(total_amount) FROM billing),
           2
       ) AS percentage_contribution
FROM billing
GROUP BY treatment;
#104. Calculate running revenue total
SELECT bill_id,
       total_amount,
       SUM(total_amount)
       OVER(ORDER BY bill_id)
       AS running_revenue
FROM billing;
#105. Calculate cumulative billing
SELECT bill_id,
       total_amount,
       SUM(total_amount)
       OVER(ORDER BY bill_id)
       AS cumulative_billing
FROM billing;
#106. Rank bills based on total amount
SELECT bill_id,
       total_amount,
       RANK() OVER(ORDER BY total_amount DESC) AS bill_rank
FROM billing;
#107. Find top 5 highest bills
SELECT *
FROM billing
ORDER BY total_amount DESC
LIMIT 5;
#108. Find bottom 5 lowest bills
SELECT *
FROM billing
ORDER BY total_amount
LIMIT 5;
#109. Find bills whose amount equals maximum amount
SELECT *
FROM billing
WHERE total_amount =
(
    SELECT MAX(total_amount)
    FROM billing
);
#110. Find bills whose amount equals minimum amount
SELECT *
FROM billing
WHERE total_amount =
(
    SELECT MIN(total_amount)
    FROM billing
);
#111. Find bill amount difference from average bill
SELECT bill_id,
       total_amount,
       total_amount -
       (
           SELECT AVG(total_amount)
           FROM billing
       ) AS difference_from_average
FROM billing;
#112. Find treatment having highest average bill
SELECT treatment,
       AVG(total_amount) AS avg_bill
FROM billing
GROUP BY treatment
ORDER BY avg_bill DESC
LIMIT 1;
#113. Find treatment having lowest average bill
SELECT treatment,
       AVG(total_amount) AS avg_bill
FROM billing
GROUP BY treatment
ORDER BY avg_bill
LIMIT 1;
#114. Find percentage of doctor fee in total bill
SELECT bill_id,
       ROUND((doctor_fee/total_amount)*100,2)
       AS doctor_fee_percentage
FROM billing;
#115. Find percentage of medicine cost in total bill
SELECT bill_id,
       ROUND((medicine_cost/total_amount)*100,2)
       AS medicine_percentage
FROM billing;
#116. Rank treatments by revenue
SELECT treatment,
       SUM(total_amount) AS revenue,
       RANK() OVER
       (
           ORDER BY SUM(total_amount) DESC
       ) AS revenue_rank
FROM billing
GROUP BY treatment;
#117. Find first bill for each treatment
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY treatment
               ORDER BY bill_id
           ) AS rn
    FROM billing
) t
WHERE rn = 1;
#118. Find last bill for each treatment
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY treatment
               ORDER BY bill_id DESC
           ) AS rn
    FROM billing
) t
WHERE rn = 1;
#119. Find number of paid and pending bills
SELECT payment_status,
       COUNT(*) AS total_count
FROM billing
GROUP BY payment_status;
#120. Find payment status contributing highest revenue
SELECT payment_status,
       SUM(total_amount) AS revenue
FROM billing
GROUP BY payment_status
ORDER BY revenue DESC
LIMIT 1;
#121. Find total number of doctors
SELECT COUNT(*) AS total_doctors
FROM doctor_schedules;
#122. Find number of doctors in each specialization
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization;
#123. Find specializations having more than one doctor
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) > 1;
#124. Find specialization with maximum doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
ORDER BY doctor_count DESC
LIMIT 1;
#125. Find specialization with minimum doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
ORDER BY doctor_count
LIMIT 1;
#126. Find doctors available on Monday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Monday';
#127. Find doctors available on Tuesday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Tuesday';
#128. Find doctors available on Wednesday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Wednesday';
#129. Find doctors available on Thursday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Thursday';
#130. Find doctors available on Friday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Friday';
#131. Find doctors available on Saturday
SELECT *
FROM doctor_schedules
WHERE available_day = 'Saturday';
#132. Find number of doctors available each day
SELECT available_day,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_day;
#133. Find day having maximum doctors
SELECT available_day,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_day
ORDER BY doctor_count DESC
LIMIT 1;
#134. Find day having minimum doctors
SELECT available_day,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_day
ORDER BY doctor_count
LIMIT 1;
#135. Find distinct specializations
SELECT DISTINCT specialization
FROM doctor_schedules;
#136. Find specializations appearing more than once
SELECT specialization,
       COUNT(*) AS total_doctors
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) > 1;
#137. Find specializations appearing exactly once
SELECT specialization,
       COUNT(*) AS total_doctors
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) = 1;
#138. Find doctors whose names start with 'Dr. R'
SELECT *
FROM doctor_schedules
WHERE doctor_name LIKE 'Dr. R%';
#139. Find doctors whose names contain 'a'
SELECT *
FROM doctor_schedules
WHERE doctor_name LIKE '%a%';
#140. Find doctors whose names end with 'a'
SELECT *
FROM doctor_schedules
WHERE doctor_name LIKE '%a';
#141. Find doctor names with longest length
SELECT doctor_name
FROM doctor_schedules
WHERE LENGTH(doctor_name)=
(
SELECT MAX(LENGTH(doctor_name))
FROM doctor_schedules
);
#142. Find doctor names with shortest length
SELECT doctor_name
FROM doctor_schedules
WHERE LENGTH(doctor_name)=
(
SELECT MIN(LENGTH(doctor_name))
FROM doctor_schedules
);
#143. Rank doctors by doctor_id
SELECT doctor_id,
       doctor_name,
       RANK() OVER(ORDER BY doctor_id) AS doctor_rank
FROM doctor_schedules;
#144. Find top 5 doctors by doctor_id
SELECT *
FROM doctor_schedules
ORDER BY doctor_id
LIMIT 5;
#145. Find bottom 5 doctors by doctor_id
SELECT *
FROM doctor_schedules
ORDER BY doctor_id DESC
LIMIT 5;
#146. Rank specializations based on number of doctors
SELECT specialization,
       COUNT(*) AS doctor_count,
       RANK() OVER(ORDER BY COUNT(*) DESC) AS specialization_rank
FROM doctor_schedules
GROUP BY specialization;
#147. Find first doctor for each specialization
SELECT *
FROM
(
SELECT *,
       ROW_NUMBER() OVER
       (
       PARTITION BY specialization
       ORDER BY doctor_id
       ) AS rn
FROM doctor_schedules
) t
WHERE rn=1;
#148. Find last doctor for each specialization
SELECT *
FROM
(
SELECT *,
       ROW_NUMBER() OVER
       (
       PARTITION BY specialization
       ORDER BY doctor_id DESC
       ) AS rn
FROM doctor_schedules
) t
WHERE rn=1;
#149. Find number of doctors available in each time slot
SELECT available_time,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_time;
#150. Find time slot having maximum doctors
SELECT available_time,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_time
ORDER BY doctor_count DESC
LIMIT 1;
#151. Find time slot having minimum doctors
SELECT available_time,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_time
ORDER BY doctor_count
LIMIT 1;
#152. Find specializations containing 'Card'
SELECT *
FROM doctor_schedules
WHERE specialization LIKE '%Card%';
#153. Find specializations starting with 'D'
SELECT DISTINCT specialization
FROM doctor_schedules
WHERE specialization LIKE 'D%';
#154. Find specializations ending with 't'
SELECT DISTINCT specialization
FROM doctor_schedules
WHERE specialization LIKE '%t';
#155. Find doctors available before noon
SELECT *
FROM doctor_schedules
WHERE available_time LIKE '%AM%';
#156. Find doctors available in the afternoon
SELECT *
FROM doctor_schedules
WHERE available_time LIKE '%PM%';
#157. Calculate running count of doctors
SELECT doctor_id,
       doctor_name,
       COUNT(*) OVER(ORDER BY doctor_id) AS running_count
FROM doctor_schedules;
#158. Calculate cumulative doctor count
SELECT doctor_id,
       doctor_name,
       SUM(1) OVER(ORDER BY doctor_id) AS cumulative_count
FROM doctor_schedules;
#159. Find percentage contribution of each specialization
SELECT specialization,
       ROUND(
           COUNT(*)*100.0/
           (SELECT COUNT(*) FROM doctor_schedules),
           2
       ) AS percentage
FROM doctor_schedules
GROUP BY specialization;
#160. Find specialization having highest percentage contribution
SELECT specialization,
       ROUND(
           COUNT(*)*100.0/
           (SELECT COUNT(*) FROM doctor_schedules),
           2
       ) AS percentage
FROM doctor_schedules
GROUP BY specialization
ORDER BY percentage DESC
LIMIT 1;
#161. Find specialization having lowest percentage contribution
SELECT specialization,
       ROUND(
           COUNT(*)*100.0/
           (SELECT COUNT(*) FROM doctor_schedules),
           2
       ) AS percentage
FROM doctor_schedules
GROUP BY specialization
ORDER BY percentage
LIMIT 1;
#162. Find specializations with exactly two doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) = 2;
#163. Find specializations with more than two doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) > 2;
#164. Find doctors sharing the same available day
SELECT available_day,
       COUNT(*) AS total_doctors
FROM doctor_schedules
GROUP BY available_day
HAVING COUNT(*) > 1;
#165. Rank doctors within each specialization
SELECT doctor_name,
       specialization,
       doctor_id,
       RANK() OVER(
           PARTITION BY specialization
           ORDER BY doctor_id
       ) AS doctor_rank
FROM doctor_schedules;
#166. Find doctors whose names contain 'Dr.'
SELECT *
FROM doctor_schedules
WHERE doctor_name LIKE 'Dr.%';
#167. Find doctors with duplicate specializations
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
HAVING COUNT(*) > 1;
#168. Find doctors available on the same day and time
SELECT available_day,
       available_time,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_day, available_time
HAVING COUNT(*) > 1;
#169. Find doctors whose specialization contains 'ology'
SELECT *
FROM doctor_schedules
WHERE specialization LIKE '%ology%';
#170. Find top 3 specializations with most doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
ORDER BY doctor_count DESC
LIMIT 3;
#171. Find bottom 3 specializations with least doctors
SELECT specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY specialization
ORDER BY doctor_count
LIMIT 3;
#172. Find doctors with maximum doctor_id
SELECT *
FROM doctor_schedules
WHERE doctor_id =
(
    SELECT MAX(doctor_id)
    FROM doctor_schedules
);
#173. Find doctors with minimum doctor_id
SELECT *
FROM doctor_schedules
WHERE doctor_id =
(
    SELECT MIN(doctor_id)
    FROM doctor_schedules
);
#174. Find difference between doctor_id and average doctor_id
SELECT doctor_id,
       doctor_name,
       doctor_id -
       (
           SELECT AVG(doctor_id)
           FROM doctor_schedules
       ) AS difference_from_average
FROM doctor_schedules;
#175. Calculate cumulative count within each specialization
SELECT doctor_name,
       specialization,
       COUNT(*) OVER(
           PARTITION BY specialization
           ORDER BY doctor_id
       ) AS cumulative_count
FROM doctor_schedules;
#176. Find first available doctor on each day
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY available_day
               ORDER BY doctor_id
           ) AS rn
    FROM doctor_schedules
) t
WHERE rn = 1;
#177. Find last available doctor on each day
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY available_day
               ORDER BY doctor_id DESC
           ) AS rn
    FROM doctor_schedules
) t
WHERE rn = 1;
#178. Find number of doctors per day and specialization
SELECT available_day,
       specialization,
       COUNT(*) AS doctor_count
FROM doctor_schedules
GROUP BY available_day, specialization;
#179. Find specialization with highest average doctor_id
SELECT specialization,
       AVG(doctor_id) AS avg_doctor_id
FROM doctor_schedules
GROUP BY specialization
ORDER BY avg_doctor_id DESC
LIMIT 1;
#180. Find specialization with lowest average doctor_id
SELECT specialization,
       AVG(doctor_id) AS avg_doctor_id
FROM doctor_schedules
GROUP BY specialization
ORDER BY avg_doctor_id
LIMIT 1;

CREATE TABLE appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time VARCHAR(20),
    status VARCHAR(20)
);
INSERT INTO appointments VALUES
(1,1,1,'2025-01-10','10:00 AM','Completed'),
(2,2,2,'2025-01-11','11:00 AM','Pending'),
(3,3,3,'2025-01-12','09:00 AM','Completed'),
(4,4,4,'2025-01-13','10:30 AM','Cancelled'),
(5,5,5,'2025-01-14','12:00 PM','Completed'),
(6,6,6,'2025-01-15','09:30 AM','Pending'),
(7,7,7,'2025-01-16','02:00 PM','Completed'),
(8,8,8,'2025-01-17','10:00 AM','Pending'),
(9,9,9,'2025-01-18','11:30 AM','Completed'),
(10,10,10,'2025-01-19','09:00 AM','Cancelled'),
(11,11,11,'2025-01-20','01:00 PM','Completed'),
(12,12,12,'2025-01-21','10:00 AM','Pending'),
(13,13,13,'2025-01-22','08:00 AM','Completed'),
(14,14,14,'2025-01-23','01:30 PM','Completed'),
(15,15,15,'2025-01-24','02:00 PM','Pending');
#181. Find total number of appointments
SELECT COUNT(*) AS total_appointments
FROM appointments;
#182. Find number of appointments by status
SELECT status,
       COUNT(*) AS appointment_count
FROM appointments
GROUP BY status;
#183. Find completed appointments
SELECT *
FROM appointments
WHERE status='Completed';
#184. Find pending appointments
SELECT *
FROM appointments
WHERE status='Pending';
#185. Find cancelled appointments
SELECT *
FROM appointments
WHERE status='Cancelled';
#186. Find status having maximum appointments
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count DESC
LIMIT 1;
#187. Find status having minimum appointments
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count
LIMIT 1;
#188. Find appointments on the same date
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
HAVING COUNT(*) > 1;
#189. Find earliest appointment date
SELECT MIN(appointment_date)
AS earliest_date
FROM appointments;
#190. Find latest appointment date
SELECT MAX(appointment_date)
AS latest_date
FROM appointments;
#191. Find appointments before January 20, 2025
SELECT *
FROM appointments
WHERE appointment_date < '2025-01-20';
#192. Find appointments after January 15, 2025
SELECT *
FROM appointments
WHERE appointment_date > '2025-01-15';
#193. Find appointments between two dates
SELECT *
FROM appointments
WHERE appointment_date
BETWEEN '2025-01-15' AND '2025-01-22';
#194. Find number of appointments each day
SELECT appointment_date,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY appointment_date;
#195. Find number of appointments each month
SELECT MONTH(appointment_date) AS month,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY MONTH(appointment_date);
#196. Find appointment status with more than 3 appointments
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) > 3;
#197. Find appointment status with exactly 2 appointments
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) = 2;
#198. Find top 3 appointment statuses
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count DESC
LIMIT 3;
#199. Find bottom 3 appointment statuses
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count
LIMIT 3;
#200. Find distinct appointment statuses
SELECT DISTINCT status
FROM appointments;
#201. Find appointments whose status contains 'Pend'
SELECT *
FROM appointments
WHERE status LIKE '%Pend%';
#202. Find appointments whose status starts with 'C'
SELECT *
FROM appointments
WHERE status LIKE 'C%';
#203. Find appointments whose status ends with 'd'
SELECT *
FROM appointments
WHERE status LIKE '%d';
#204. Find patient IDs having multiple appointments
SELECT patient_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
HAVING COUNT(*) > 1;
#205. Find doctor IDs having multiple appointments
SELECT doctor_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id
HAVING COUNT(*) > 1;
#206. Find appointment date with maximum appointments
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
ORDER BY total_count DESC
LIMIT 1;
#207. Find appointment date with minimum appointments
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
ORDER BY total_count
LIMIT 1;
#208. Rank appointment statuses based on count
SELECT status,
       COUNT(*) AS total_count,
       RANK() OVER(ORDER BY COUNT(*) DESC) AS status_rank
FROM appointments
GROUP BY status;
#209. Find first appointment for each status
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY status
               ORDER BY appointment_date
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#210. Find last appointment for each status
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY status
               ORDER BY appointment_date DESC
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#211. Find appointment status appearing only once
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) = 1;
#212. Find appointment status appearing more than once
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) > 1;
#213. Find top 5 earliest appointments
SELECT *
FROM appointments
ORDER BY appointment_date
LIMIT 5;
#214. Find top 5 latest appointments
SELECT *
FROM appointments
ORDER BY appointment_date DESC
LIMIT 5;
#215. Find appointment dates with more than one appointment
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
HAVING COUNT(*) > 1;
#216. Calculate running count of appointments
SELECT appointment_id,
       appointment_date,
       COUNT(*) OVER
       (
           ORDER BY appointment_date
       ) AS running_count
FROM appointments;
#217. Calculate cumulative appointment count
SELECT appointment_id,
       appointment_date,
       SUM(1) OVER
       (
           ORDER BY appointment_date
       ) AS cumulative_count
FROM appointments;
#218. Find percentage contribution of each appointment status
SELECT status,
       ROUND(
           COUNT(*) * 100.0 /
           (SELECT COUNT(*) FROM appointments),
           2
       ) AS percentage
FROM appointments
GROUP BY status;
#219. Find status contributing highest percentage
SELECT status,
       ROUND(
           COUNT(*) * 100.0 /
           (SELECT COUNT(*) FROM appointments),
           2
       ) AS percentage
FROM appointments
GROUP BY status
ORDER BY percentage DESC
LIMIT 1;
#220. Find status contributing lowest percentage
SELECT status,
       ROUND(
           COUNT(*) * 100.0 /
           (SELECT COUNT(*) FROM appointments),
           2
       ) AS percentage
FROM appointments
GROUP BY status
ORDER BY percentage
LIMIT 1;
#221. Find rank of appointments by appointment date
SELECT appointment_id,
       appointment_date,
       RANK() OVER
       (
           ORDER BY appointment_date
       ) AS appointment_rank
FROM appointments;
#222. Rank appointments within each status
SELECT appointment_id,
       status,
       appointment_date,
       RANK() OVER
       (
           PARTITION BY status
           ORDER BY appointment_date
       ) AS status_rank
FROM appointments;
#223. Find first appointment for each doctor
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY doctor_id
               ORDER BY appointment_date
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#224. Find last appointment for each doctor
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER
           (
               PARTITION BY doctor_id
               ORDER BY appointment_date DESC
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#225. Find doctor with maximum appointments
SELECT doctor_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id
ORDER BY total_appointments DESC
LIMIT 1;
#226. Find patient with maximum appointments
SELECT patient_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
ORDER BY total_appointments DESC
LIMIT 1;
#227. Find patient with minimum appointments
SELECT patient_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
ORDER BY total_appointments
LIMIT 1;
#228. Find appointments whose date equals earliest appointment date
SELECT *
FROM appointments
WHERE appointment_date =
(
    SELECT MIN(appointment_date)
    FROM appointments
);
#229. Find appointments whose date equals latest appointment date
SELECT *
FROM appointments
WHERE appointment_date =
(
    SELECT MAX(appointment_date)
    FROM appointments
);
#230. Find appointments scheduled at '10:00 AM'
SELECT *
FROM appointments
WHERE appointment_time='10:00 AM';
#231. Find appointments scheduled after '12:00 PM'
SELECT *
FROM appointments
WHERE appointment_time > '12:00 PM';
#232. Find appointments scheduled before '10:00 AM'
SELECT *
FROM appointments
WHERE appointment_time < '10:00 AM';
#233. Find distinct appointment times
SELECT DISTINCT appointment_time
FROM appointments;
#234. Find appointment time with maximum appointments
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count DESC
LIMIT 1;
#235. Find appointment time with minimum appointments
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count
LIMIT 1;
#236. Find appointment times having more than one appointment
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
HAVING COUNT(*) > 1;
#237. Find appointment times having exactly one appointment
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
HAVING COUNT(*) = 1;
#238. Find appointment times starting with '1'
SELECT *
FROM appointments
WHERE appointment_time LIKE '1%';
#239. Find appointment times ending with 'PM'
SELECT *
FROM appointments
WHERE appointment_time LIKE '%PM';
#240. Rank appointment times based on number of appointments
SELECT appointment_time,
       COUNT(*) AS total_count,
       RANK() OVER(
           ORDER BY COUNT(*) DESC
       ) AS time_rank
FROM appointments
GROUP BY appointment_time;
#241. Find first appointment for each appointment time
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY appointment_time
               ORDER BY appointment_date
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#242. Find last appointment for each appointment time
SELECT *
FROM
(
    SELECT *,
           ROW_NUMBER() OVER(
               PARTITION BY appointment_time
               ORDER BY appointment_date DESC
           ) AS rn
    FROM appointments
) t
WHERE rn = 1;
#243. Find top 5 appointment times by count
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count DESC
LIMIT 5;
#244. Find bottom 5 appointment times by count
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count
LIMIT 5;
#245. Find appointments whose status equals the maximum occurring status
SELECT *
FROM appointments
WHERE status =
(
    SELECT status
    FROM appointments
    GROUP BY status
    ORDER BY COUNT(*) DESC
    LIMIT 1
);
#246. Find appointments whose status equals the minimum occurring status
SELECT *
FROM appointments
WHERE status =
(
    SELECT status
    FROM appointments
    GROUP BY status
    ORDER BY COUNT(*)
    LIMIT 1
);
#247. Find difference between appointment_id and average appointment_id
SELECT appointment_id,
       appointment_id -
       (
           SELECT AVG(appointment_id)
           FROM appointments
       ) AS difference_from_average
FROM appointments;
#248. Calculate percentage contribution of each appointment time
SELECT appointment_time,
       ROUND(
           COUNT(*) * 100.0 /
           (SELECT COUNT(*) FROM appointments),
           2
       ) AS percentage
FROM appointments
GROUP BY appointment_time;
#249. Find appointment time contributing highest percentage
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count DESC
LIMIT 1;
#250. Find appointment time contributing lowest percentage
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
ORDER BY total_count
LIMIT 1;
#251. Rank doctors based on number of appointments
SELECT doctor_id,
       COUNT(*) AS total_appointments,
       RANK() OVER(
           ORDER BY COUNT(*) DESC
       ) AS doctor_rank
FROM appointments
GROUP BY doctor_id;
#252. Rank patients based on number of appointments
SELECT patient_id,
       COUNT(*) AS total_appointments,
       RANK() OVER(
           ORDER BY COUNT(*) DESC
       ) AS patient_rank
FROM appointments
GROUP BY patient_id;
#253. Find doctor IDs whose appointments are all completed
SELECT doctor_id
FROM appointments
GROUP BY doctor_id
HAVING SUM(status <> 'Completed') = 0;
#254. Find doctor IDs having at least one pending appointment
SELECT DISTINCT doctor_id
FROM appointments
WHERE status = 'Pending';
#255. Find patient IDs having at least one cancelled appointment
SELECT DISTINCT patient_id
FROM appointments
WHERE status = 'Cancelled';
#256. Find patient IDs whose appointments are all completed
SELECT patient_id
FROM appointments
GROUP BY patient_id
HAVING SUM(status <> 'Completed') = 0;
#257. Find doctor IDs having only pending appointments
SELECT doctor_id
FROM appointments
GROUP BY doctor_id
HAVING COUNT(*) =
       SUM(status = 'Pending');
#258. Find patient IDs having only completed appointments
SELECT patient_id
FROM appointments
GROUP BY patient_id
HAVING COUNT(*) =
       SUM(status = 'Completed');
#259. Find appointment status with highest percentage contribution
SELECT status,
       ROUND(COUNT(*)*100.0/
       (SELECT COUNT(*) FROM appointments),2) AS percentage
FROM appointments
GROUP BY status
ORDER BY percentage DESC
LIMIT 1;
#260. Find appointment status with lowest percentage contribution
SELECT status,
       ROUND(COUNT(*)*100.0/
       (SELECT COUNT(*) FROM appointments),2) AS percentage
FROM appointments
GROUP BY status
ORDER BY percentage
LIMIT 1;
#261. Find appointment time having highest percentage contribution
SELECT appointment_time,
       ROUND(COUNT(*)*100.0/
       (SELECT COUNT(*) FROM appointments),2) AS percentage
FROM appointments
GROUP BY appointment_time
ORDER BY percentage DESC
LIMIT 1;
#262. Find appointment time having lowest percentage contribution
SELECT appointment_time,
       ROUND(COUNT(*)*100.0/
       (SELECT COUNT(*) FROM appointments),2) AS percentage
FROM appointments
GROUP BY appointment_time
ORDER BY percentage
LIMIT 1;
#263. Find second highest appointment count by doctor
SELECT COUNT(*) AS appointment_count
FROM appointments
GROUP BY doctor_id
ORDER BY appointment_count DESC
LIMIT 1,1;
#264. Find third highest appointment count by doctor
SELECT COUNT(*) AS appointment_count
FROM appointments
GROUP BY doctor_id
ORDER BY appointment_count DESC
LIMIT 2,1;
#265. Find doctor IDs with appointment count above average
SELECT doctor_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id
HAVING COUNT(*) >
(
SELECT AVG(cnt)
FROM
(
SELECT COUNT(*) AS cnt
FROM appointments
GROUP BY doctor_id
) t
);
#266. Find patient IDs with appointment count above average
SELECT patient_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id
HAVING COUNT(*) >
(
SELECT AVG(cnt)
FROM
(
SELECT COUNT(*) AS cnt
FROM appointments
GROUP BY patient_id
) t
);
#267. Find appointment dates contributing highest appointments
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
ORDER BY total_count DESC
LIMIT 1;
#268. Find appointment dates contributing lowest appointments
SELECT appointment_date,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_date
ORDER BY total_count
LIMIT 1;
#269. Find appointments where appointment_id is above average
SELECT *
FROM appointments
WHERE appointment_id >
(
SELECT AVG(appointment_id)
FROM appointments
);
#270. Find appointments where appointment_id is below average
SELECT *
FROM appointments
WHERE appointment_id <
(
SELECT AVG(appointment_id)
FROM appointments
);
#271. Find appointments whose appointment_id equals maximum appointment_id
SELECT *
FROM appointments
WHERE appointment_id =
(
SELECT MAX(appointment_id)
FROM appointments
);
#272. Find appointments whose appointment_id equals minimum appointment_id
SELECT *
FROM appointments
WHERE appointment_id =
(
SELECT MIN(appointment_id)
FROM appointments
);
#273. Find second highest appointment_id
SELECT appointment_id
FROM appointments
ORDER BY appointment_id DESC
LIMIT 1,1;
#274. Find third highest appointment_id
SELECT appointment_id
FROM appointments
ORDER BY appointment_id DESC
LIMIT 2,1;
#275. Find top 5 highest appointment_ids
SELECT *
FROM appointments
ORDER BY appointment_id DESC
LIMIT 5;
#276. Find top 5 lowest appointment_ids
SELECT *
FROM appointments
ORDER BY appointment_id
LIMIT 5;
#277. Find appointment statuses with count above average
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) >
(
SELECT AVG(cnt)
FROM
(
SELECT COUNT(*) AS cnt
FROM appointments
GROUP BY status
) t
);
#278. Find appointment statuses with count below average
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) <
(
SELECT AVG(cnt)
FROM
(
SELECT COUNT(*) AS cnt
FROM appointments
GROUP BY status
) t
);
#279. Find appointments scheduled in AM
SELECT *
FROM appointments
WHERE appointment_time LIKE '%AM';
#280. Find appointments scheduled in PM
SELECT *
FROM appointments
WHERE appointment_time LIKE '%PM';
#281. Count AM appointments
SELECT COUNT(*) AS am_appointments
FROM appointments
WHERE appointment_time LIKE '%AM';
#282. Count PM appointments
SELECT COUNT(*) AS pm_appointments
FROM appointments
WHERE appointment_time LIKE '%PM';
#283. Find percentage of AM appointments
SELECT ROUND(
COUNT(*) * 100.0 /
(SELECT COUNT(*) FROM appointments),
2) AS am_percentage
FROM appointments
WHERE appointment_time LIKE '%AM';
#284. Find percentage of PM appointments
SELECT ROUND(
COUNT(*) * 100.0 /
(SELECT COUNT(*) FROM appointments),
2) AS pm_percentage
FROM appointments
WHERE appointment_time LIKE '%PM';
#285. Find appointment time with highest percentage contribution
SELECT appointment_time,
       ROUND(
       COUNT(*) * 100.0 /
       (SELECT COUNT(*) FROM appointments),
       2
       ) AS percentage
FROM appointments
GROUP BY appointment_time
ORDER BY percentage DESC
LIMIT 1;
#286. Find appointment time with lowest percentage contribution
SELECT appointment_time,
       ROUND(
       COUNT(*) * 100.0 /
       (SELECT COUNT(*) FROM appointments),
       2
       ) AS percentage
FROM appointments
GROUP BY appointment_time
ORDER BY percentage
LIMIT 1;
#287. Find appointment status with highest count
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count DESC
LIMIT 1;
#288. Find appointment status with lowest count
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
ORDER BY total_count
LIMIT 1;
#289. Find appointments having same appointment time
SELECT appointment_time,
       COUNT(*) AS total_count
FROM appointments
GROUP BY appointment_time
HAVING COUNT(*) > 1;
#290. Find appointments having same status
SELECT status,
       COUNT(*) AS total_count
FROM appointments
GROUP BY status
HAVING COUNT(*) > 1;
#291. Find appointments where status is Completed or Pending
SELECT *
FROM appointments
WHERE status IN ('Completed','Pending');
#292. Find appointments where status is not Cancelled
SELECT *
FROM appointments
WHERE status <> 'Cancelled';
#293. Find total appointments for each doctor
SELECT doctor_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY doctor_id;
#294. Find total appointments for each patient
SELECT patient_id,
       COUNT(*) AS total_appointments
FROM appointments
GROUP BY patient_id;
#295. Find doctor IDs with completed appointments
SELECT DISTINCT doctor_id
FROM appointments
WHERE status = 'Completed';
#296. Find doctor IDs with cancelled appointments
SELECT DISTINCT doctor_id
FROM appointments
WHERE status = 'Cancelled';
#297. Find patient IDs with pending appointments
SELECT DISTINCT patient_id
FROM appointments
WHERE status = 'Pending';
#298. Find average appointment_id
SELECT AVG(appointment_id) AS average_appointment_id
FROM appointments;
#299. Find maximum appointment_id
SELECT MAX(appointment_id) AS maximum_appointment_id
FROM appointments;
#300. Find minimum appointment_id
SELECT MIN(appointment_id) AS minimum_appointment_id
FROM appointments;