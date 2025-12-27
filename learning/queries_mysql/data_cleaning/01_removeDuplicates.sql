# STEPS:
# 1. remove duplicates
# 2. standardize the data: trim, Mayus,
# 3. null variables or blank values
# 4. remove any columns



SELECT *
FROM layoffs;


# copy the database to avoid modifying the original dataset
CREATE TABLE layoffs_staging
LIKE layoffs; # copy just the columns

SELECT *
FROM layoffs_staging;

# insert all the data
INSERT layoffs_staging
SELECT *
FROM layoffs;


# 1. remove duplicates
SELECT *,
       ROW_NUMBER() over (
           PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,
                       `date`, stage, country, funds_raised_millions) row_num
FROM layoffs_staging;


WITH duplicates_cte AS (
    SELECT *,
       ROW_NUMBER() over (
           PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,
                       `date`, stage, country, funds_raised_millions) row_num
FROM layoffs_staging
)
SELECT *
FROM duplicates_cte
WHERE row_num > 1;


# WITH duplicates_cte AS (
#     SELECT *,
#        ROW_NUMBER() over (
#            PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,
#                        `date`, stage, country, funds_raised_millions) row_num
# FROM layoffs_staging
# )
# DELETE
# FROM duplicates_cte
# WHERE row_num > 1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` float DEFAULT NULL,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging2
    SELECT *,
           ROW_NUMBER() over (
               PARTITION BY company, location, industry, total_laid_off, percentage_laid_off,
                           `date`, stage, country, funds_raised_millions) row_num
    FROM layoffs_staging;

SELECT *
FROM layoffs_staging2;

SELECT *
FROM layoffs_staging2
WHERE row_num > 1;


DELETE
FROM layoffs_staging2
WHERE row_num > 1;

