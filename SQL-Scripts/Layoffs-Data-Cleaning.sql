-- https://www.kaggle.com/datasets/swaptr/layoffs-2022

-- Data Cleaning
-- 1. check for duplicates and remove any
-- 2. standardize data and fix errors
-- 3. Look at null or blank values 
-- 4. remove any columns and rows that are not necessary

SELECT * FROM world_layoffs.layoffs;

/* first thing we want to do is create a staging table. 
This is the one we will work in and clean the data. We want a table with the raw data in case something happens */

Create table layoffs_staging
like layoffs;

Select * from layoffs_staging;

Insert layoffs_staging
Select * from layoffs;

-- 1. Remove Duplicates
# First check for duplicates

SELECT * FROM world_layoffs.layoffs_staging;

SELECT *,
		ROW_NUMBER() OVER (
			PARTITION BY company, industry, total_laid_off,`date`) AS row_num
	FROM world_layoffs.layoffs_staging;
    
WITH Duplicate_cte As(
SELECT *,
		ROW_NUMBER() OVER (
			PARTITION BY company,location, industry, total_laid_off,percentage_laid_off,
            `date`,stage,country,funds_raised_millions) AS row_num
	FROM world_layoffs.layoffs_staging
    )
    select * from Duplicate_cte where row_num >1;
    
-- let's just look at Hibob to confirm

SELECT *
FROM world_layoffs.layoffs_staging
WHERE company = 'Hibob';
    
/* MySQL, a CTE  is treated as a read-only virtual result set, not an actual table—so running 
UPDATE my_cte ... or DELETE FROM my_cte ... directly throws a syntax or "relation does not exist" error.
so we can't delete duplicate records from it.
--one solution, which I think is a good one. Is to create a new column and add those row numbers in. 
Then delete where row numbers are over 2, then delete that column
so let's do it!! */

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

Insert Into layoffs_staging2
SELECT *,
		ROW_NUMBER() OVER (
			PARTITION BY company,location, industry, total_laid_off,percentage_laid_off,
            `date`,stage,country,funds_raised_millions) AS row_num
	FROM world_layoffs.layoffs_staging;
    
SELECT * FROM world_layoffs.layoffs_staging2;

-- Now we want to delete where the row number is > 1

 Delete from layoffs_staging2 where row_num > 1;
 SELECT * FROM layoffs_staging2 where row_num > 1; -- now no duplicates
 
 -- 2. Standardizing Data
 
 -- remove extra space trim company column
 
 Select company,trim(company) from 
 layoffs_staging2;
 
 -- Now update
 
 Update layoffs_staging2
 Set company = trim(company);
 
 SELECT * FROM layoffs_staging2;
 
 -- Now we check Industry
 
 Select distinct industry from layoffs_staging2 order by industry;
 
 -- we findout Crypto,Crypto Currency,cryptoCurrency are all same. so we make it to single industry
 
 Select * from layoffs_staging2 where industry like 'Crypto%';
 
 Update layoffs_staging2 
 Set industry = 'Crypto'
 where industry like 'Crypto%';
 
 -- Now we check other columns
-- everything looks good except Country we have some "United States" and some "United States." with a period at the end. Let's standardize this.
 
 Select distinct country from layoffs_staging2;
 
 Select * from layoffs_staging2 
 where country like 'United States%';
 
 Select distinct country, trim(Trailing '.' from country) from layoffs_staging2;
 
Update layoffs_staging2
Set country = trim(Trailing '.' from country) 
where country like 'United States%';
 
 -- now if we run this again it is fixed
SELECT DISTINCT country
FROM layoffs_staging2
ORDER BY country;

-- Let's fix the date columns we have date in Text:
-- we can use str to date to update this field
Select `date` ,STR_TO_DATE(`date`, '%m/%d/%Y') from layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

-- Now change datatype to date

Alter table layoffs_staging2
modify column `date` Date;

-- 3. Look at null or blank Values

Select * from layoffs_staging2 ;

-- if we look at industry it looks like we have some null and empty rows

Select * from layoffs_staging2 
where industry is null or industry ='';

-- let's take a look at these
SELECT *
FROM world_layoffs.layoffs_staging2
WHERE company LIKE 'Bally%';

SELECT *
FROM world_layoffs.layoffs_staging2
WHERE company LIKE 'airbnb%';

-- it looks like airbnb is a travel, but this one just isn't populated.
-- I'm sure it's the same for the others. What we can do is
-- write a query that if there is another row with the same company name, it will update it to the non-null industry values.
-- if there were thousands we wouldn't have to manually check them all

-- we should set the blanks to nulls, typically easier to work with
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

 -- we use self join 
Select * from layoffs_staging2 t1
join layoffs_staging2 t2 on t1.company =t2.company
where t1.industry is null
AND t2.industry is not null;

-- now we need to populate those nulls 

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;

-- now we check again its work or not 
SELECT *
FROM world_layoffs.layoffs_staging2
WHERE company LIKE 'airbnb%';

/* the null values in total_laid_off, percentage_laid_off, and funds_raised_millions all look normal. 
   I don't think I want to change that */

Select * from layoffs_staging2 where 
total_laid_off is null AND
percentage_laid_off is null;  -- Delete if you 100% sure because 100 of rows where total_laid_off AND percentage_laid_off is Null.
 
 -- Now delete row_num column we dont need 
 
Alter Table layoffs_staging2 
Drop column row_num;

Select * from layoffs_staging2; -- This our clean data table



 
 
 




