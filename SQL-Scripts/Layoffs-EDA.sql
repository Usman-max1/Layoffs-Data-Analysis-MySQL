-- Exploratory Data Analysis

-- Here we are jsut going to explore the data and find trends or patterns or anything interesting
-- normally when you start the EDA process you have some idea of what you're looking for

SELECT * FROM world_layoffs.layoffs_staging2;

-- Looking at total_laid_off
SELECT MAX(total_laid_off),MIN(total_laid_off) FROM layoffs_staging2;

-- Looking at Percentage_laid_off to see how big these layoffs were
Select MAX(percentage_laid_off),  MIN(percentage_laid_off)
FROM layoffs_staging2
WHERE  percentage_laid_off IS NOT NULL;

-- Which companies had 1 which is basically 100 percent of they company laid off
SELECT *
FROM layoffs_staging2
WHERE  percentage_laid_off = 1;

SELECT *
FROM layoffs_staging2
WHERE  percentage_laid_off = 1 
order by total_laid_off desc;

-- if we order by funcs_raised_millions we can see how big some of these companies were
SELECT * FROM layoffs_staging2
WHERE  percentage_laid_off = 1
ORDER BY funds_raised_millions DESC;

-- check min and max date

Select min(`date`),max(`date`) from layoffs_staging2;

-- Companies with the most Total Layoffs

Select company , sum(total_laid_off) as lay_offs 
from layoffs_staging2 group by company order by lay_offs desc; -- Amazon 18150, Google 12000, Meta 11000

-- by industry

Select industry , sum(total_laid_off) as lay_offs 
from layoffs_staging2 group by industry order by lay_offs desc; -- Consumer	45182,Retail 43613

-- by Country

Select country , sum(total_laid_off) as lay_offs 
from layoffs_staging2 group by country order by lay_offs desc; -- United States	256559,India 35993

-- by year

Select year(`date`) as year , sum(total_laid_off) as lay_offs 
from layoffs_staging2 group by year(`date`) order by year desc;
 -- 2023 125677,2022 160661,2021 15823,2020	80998
 
 -- total_laid_off by month and year
 Select date_format(`date`,'%Y-%m') as Y_M ,
 sum(total_laid_off) as laid_off  from layoffs_staging2 where date_format(`date`,'%Y-%m') is not null
 group by Y_M order by Y_M  asc;
 
 -- Rolling Total of Layoffs Per Month
 
Select SUBSTRING(date,1,7) as dates, SUM(total_laid_off) as total_laid_off
from layoffs_staging2
where SUBSTRING(date,1,7) is not null
GROUP BY dates
ORDER BY dates ASC;

-- now use it in a CTE so we can query off of it

WITH DATE_CTE AS 
(
Select SUBSTRING(date,1,7) as dates, SUM(total_laid_off) as total_laid_off
from layoffs_staging2
where SUBSTRING(date,1,7) is not null
GROUP BY dates
ORDER BY dates ASC
)
SELECT dates,total_laid_off, SUM(total_laid_off) OVER (ORDER BY dates ASC) as rolling_total_layoffs
FROM DATE_CTE
ORDER BY dates ASC;

-- Earlier we looked at Companies with the most Layoffs. Now let's look at that per year.  

WITH Company_Year AS 
(
  SELECT company, YEAR(date) AS years, SUM(total_laid_off) AS total_laid_off
  FROM layoffs_staging2 WHERE YEAR(date) IS NOT NULL
  GROUP BY company, YEAR(date)
)
, Company_Year_Rank AS (
  SELECT company, years, total_laid_off, DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
  FROM Company_Year
)
SELECT company, years, total_laid_off, ranking
FROM Company_Year_Rank
WHERE ranking <= 5;









