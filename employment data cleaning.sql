USE employment;

CREATE TABLE employment_staging
LIKE employment_dataset_messy;

SELECT *
FROM employment_staging;

INSERT INTO employment_staging
SELECT *
FROM employment_dataset_messy;

SELECT *,
ROW_NUMBER() OVER(PARTITION BY emp_id, first_name, gender, hire_date) AS row_num
FROM employment_staging;

WITH duplicate_cte AS 
(
SELECT *,
ROW_NUMBER() OVER(PARTITION BY emp_id, first_name, last_name, gender, department, 
hire_date, salary, company_id, status) AS row_num
FROM employment_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

SELECT *
FROM employment_staging
WHERE department = 'Sales';

CREATE TABLE `employment_staging2` (
  `emp_id` int DEFAULT NULL,
  `first_name` text,
  `last_name` text,
  `gender` text,
  `department` text,
  `hire_date` text,
  `salary` double DEFAULT NULL,
  `company_id` int DEFAULT NULL,
  `status` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT *
FROM employment_staging2;

INSERT INTO employment_staging2
SELECT *,
ROW_NUMBER() OVER(PARTITION BY emp_id, first_name, last_name, gender, department, 
hire_date, salary, company_id, status) AS row_num
FROM employment_staging;

SELECT *
FROM employment_staging2
WHERE row_num = 1;

DELETE
FROM employment_staging2
WHERE row_num > 1;