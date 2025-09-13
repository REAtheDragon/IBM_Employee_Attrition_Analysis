SELECT *  
FROM attrition.ibm;

--- creating a temp table to work with ---

CREATE TABLE ibm_temp
LIKE attrition.ibm;

INSERT INTO ibm_temp
SELECT * 
FROM attrition.ibm;

SELECT *
FROM ibm_temp;

--- Checking for duplicates---
SELECT *, ROW_NUMBER() OVER(PARTITION BY age,attrition,department,education,monthlyincome,worklifebalance,yearsatcompany) As row_num
FROM ibm_temp;

WITH dupli AS
(SELECT *, ROW_NUMBER() OVER(PARTITION BY age,attrition,department,education,monthlyincome,worklifebalance,yearsatcompany) As row_num
FROM ibm_temp)
SELECT row_num
FROM dupli
WHERE row_num > 1;
--- no duplicates ---

--- updating the education, environmentsatisfaction, jobsatisfaction, worklifebalance to a more understandable format which was provided with the dataset ----
 
 SELECT education, environmentsatisfaction, jobsatisfaction, worklifebalance, 
 CASE
   WHEN education = 1 THEN 'Below College'
   WHEN education = 2 THEN 'College'
   WHEN education = 3 THEN 'Bachelor'
   WHEN education = 4 THEN 'Master'
   WHEN education = 5 THEN 'Doctor'
   ELSE education
   END AS edu, 
   CASE
   WHEN environmentsatisfaction = 1 THEN 'Low'
   WHEN environmentsatisfaction = 2 THEN 'Medium'
   WHEN environmentsatisfaction = 3 THEN 'High'
   WHEN environmentsatisfaction = 4 THEN 'Very High'
   ELSE environmentsatisfaction
   END AS ES,
   CASE
   WHEN jobsatisfaction = 1 THEN 'Low'
   WHEN jobsatisfaction = 2 THEN 'Medium'
   WHEN jobsatisfaction = 3 THEN 'High'
   WHEN jobsatisfaction = 4 THEN 'Very High'
   ELSE jobsatisfaction
   END AS JS,
   CASE
  WHEN worklifebalance = 1 THEN 'Bad'
   WHEN worklifebalance = 2 THEN 'Good'
   WHEN worklifebalance = 3 THEN 'Better'
   WHEN worklifebalance = 4 THEN 'Best'
   ELSE worklifebalance
   END AS wb
 FROM ibm_temp;
 
 -- changing the column type to from int to VARCHAR(255) to update the column with text data ---
 
 ALTER TABLE ibm_temp
 MODIFY education VARCHAR(255),
 MODIFY environmentsatisfaction VARCHAR(255),  
 MODIFY jobsatisfaction VARCHAR(255),  
 MODIFY  worklifebalance  VARCHAR(255);
 
 -- checking if the modification worked ---
 DESCRIBE ibm_temp ;
 
 -- Udating the columns ---
 UPDATE ibm_temp
 SET education =  CASE
   WHEN education = 1 THEN 'Below College'
   WHEN education = 2 THEN 'College'
   WHEN education = 3 THEN 'Bachelor'
   WHEN education = 4 THEN 'Master'
   WHEN education = 5 THEN 'Doctor'
   ELSE education
   END;
   
UPDATE ibm_temp
SET environmentsatisfaction = CASE
   WHEN environmentsatisfaction = 1 THEN 'Low'
   WHEN environmentsatisfaction = 2 THEN 'Medium'
   WHEN environmentsatisfaction = 3 THEN 'High'
   WHEN environmentsatisfaction = 4 THEN 'Very High'
   ELSE environmentsatisfaction
   END, 
   jobsatisfaction = CASE
   WHEN jobsatisfaction = 1 THEN 'Low'
   WHEN jobsatisfaction = 2 THEN 'Medium'
   WHEN jobsatisfaction = 3 THEN 'High'
   WHEN jobsatisfaction = 4 THEN 'Very High'
   ELSE jobsatisfaction
   END, 
   worklifebalance =   CASE
  WHEN worklifebalance = 1 THEN 'Bad'
   WHEN worklifebalance = 2 THEN 'Good'
   WHEN worklifebalance = 3 THEN 'Better'
   WHEN worklifebalance = 4 THEN 'Best'
   ELSE worklifebalance
   END;
  
--- checking for nulls ---
SELECT *
FROM ibm_temp
WHERE age IS NULL OR Attrition IS NULL OR Department IS NULL OR MaritalStatus IS NULL OR YearsAtCompany IS NULL OR DistanceFromHome IS NULL OR EducationField IS NULL;
-- No Nulls---

--- EDA----
-- The percentage of employees that left compared to those that stayed --

SELECT attrition, ROUND((COUNT(attrition) / SUM(COUNT(attrition)) OVER() ) * 100, 0) AS percentage
FROM ibm_temp
GROUP BY attrition;
 
 --- attrition rate by education ----
 
SELECT education, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  education
ORDER BY Rate DESC;

 --- attrition rate by department ----
 
SELECT department, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY department
ORDER BY Rate DESC;

 --- attrition rate by education field  ----
 
SELECT educationfield, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  educationfield
ORDER BY Rate DESC;

 --- attrition rate by marital status ----
 
SELECT maritalstatus, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  maritalstatus
ORDER BY Rate DESC;

 --- attrition rate by environment satisfaction ----
 
SELECT environmentsatisfaction, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  environmentsatisfaction
ORDER BY Rate DESC;

 --- attrition rate by job satisfaction ----
 
SELECT jobsatisfaction, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  jobsatisfaction
ORDER BY Rate DESC;

 --- attrition rate by work life balance ----
 
SELECT worklifebalance, ROUND(SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END)/ COUNT(*) * 100, 2) AS Rate
FROM ibm_temp
GROUP BY  worklifebalance
ORDER BY Rate DESC;


--- Exporting table as a csv file for visualization on power bi ---

SELECT *
FROM ibm_temp

