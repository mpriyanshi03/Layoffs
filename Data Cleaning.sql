-- DATA CLEANING

SELECT * 
FROM layoffs;

-- 1. REMOVE DUPLICATES
-- 2. TO STANDARDIZE THE DATA
-- 3. NULL/BLANK VALUE
-- 4. REMOVE ANY COLUMNS 

CREATE TABLE layoffs_staging 
LIKE layoffs;

SELECT * 
FROM layoffs_staging ;

INSERT layoffs_staging 
SELECT * 
FROM layoffs;

WITH duplicates_cte AS
(
SELECT * , 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 
`date`,stage, funds_raised, country) AS row_num
FROM layoffs_staging
)
SELECT * FROM duplicates_cte
WHERE row_num>1;

SELECT * 
FROM layoffs_staging 
WHERE company='Beyond Meat';

WITH duplicates_cte AS
(
SELECT * , 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 
`date`,stage, funds_raised, country) AS row_num
FROM layoffs_staging
)
DELETE 
FROM duplicates_cte
WHERE row_num>1;


CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `total_laid_off` text,
  `date` text,
  `percentage_laid_off` text,
  `industry` text,
  `source` text,
  `stage` text,
  `funds_raised` text,
  `country` text,
  `date_added` text,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;



SELECT * 
FROM layoffs_staging2;

INSERT INTO layoffs_staging2
SELECT * , 
ROW_NUMBER() OVER(
PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, 
`date`,stage, funds_raised, country) AS row_num
FROM layoffs_staging;

SELECT * 
FROM layoffs_staging2
WHERE row_num>1;

DELETE 
FROM layoffs_staging2
WHERE row_num>1;

SELECT * 
FROM layoffs_staging2;


-- STEP 2
SELECT company, TRIM(company)
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET company=TRIM(company);

SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY 1
;

SELECT DISTINCT location
FROM layoffs_staging2;

SELECT `date`,
str_to_date(`date`, '%m/%d/%Y')
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

SELECT * 
FROM layoffs_staging2;


-- STEP 3
SELECT * 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
OR total_laid_off=''
;

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL
OR industry='';

DELETE
FROM layoffs_staging2
WHERE (total_laid_off IS NULL OR total_laid_off='')
AND (percentage_laid_off IS NULL  OR percentage_laid_off='');


ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

SELECT date_added,
str_to_date(date_added, '%m/%d/%Y')
FROM layoffs_staging2;

UPDATE layoffs_staging2
SET date_added = str_to_date(date_added, '%m/%d/%Y');

SELECT * 
FROM layoffs_staging2;