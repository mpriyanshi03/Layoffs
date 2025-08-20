SELECT * 
FROM layoffs_staging2;

SELECT MAX(CAST(total_laid_off AS DOUBLE)) AS MAX_TOTAL, 
MAX(CAST(percentage_laid_off AS DECIMAL(5, 2)))
FROM layoffs_staging2;

SELECT * 
FROM layoffs_staging2
WHERE percentage_laid_off>90
ORDER BY CAST(funds_raised AS DOUBLE) DESC;

SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC;

SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 2 DESC;

SELECT substr(`date`, 6, 2) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY substr(`date`, 6, 2)
ORDER BY 1;



SELECT company,  YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,  YEAR(`date`)
ORDER BY 3 DESC;

WITH Company_Year (company,  years, total_laid_off) AS (
SELECT company,  YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company,  YEAR(`date`)
ORDER BY 3 DESC
), Company_Year_Rank AS
(SELECT *, DENSE_RANK() OVER(PARTITION BY years ORDER BY total_laid_off DESC)
AS Ranking
FROM Company_Year
)
SELECT*
FROM Company_Year_Rank
WHERE Ranking<=5;
