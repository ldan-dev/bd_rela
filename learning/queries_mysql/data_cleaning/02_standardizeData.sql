# 2. standardize the data: trim, Mayus,

UPDATE layoffs_staging2
SET company = TRIM(company);

SELECT *
FROM layoffs_staging2;


# we see there's a 'NULL' value and also a real null
# crypto, cryptoCurrency and cryptoCurrency can be combined
SELECT DISTINCT industry
FROM layoffs_staging2
ORDER BY 1;

SELECT *
FROM layoffs_staging2
WHERE industry LIKE 'crypto%';

UPDATE
layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'crypto%';

# we see someone put a '.' at the end of US
# TRIM(TRAILING '.' FROM country): we're searching for '.', not ' ' (like the default trim)
SELECT DISTINCT country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;

SELECT *
FROM layoffs_staging2
WHERE country = 'United States.';

#
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country = 'United States.';

# STR_TO_DATE(col, format_from)
# format_from: the format of the original column
SELECT `date`, STR_TO_DATE(`date`, '%m/%d/%Y') AS date2
       FROM layoffs_staging2;


# change 'NULL' to null (text null to a real null value)
UPDATE layoffs_staging2
SET `date` = null
WHERE date = 'NULL';

SELECT `date`, STR_TO_DATE(`date`, '%m/%d/%Y') AS date2
       FROM layoffs_staging2
       HAVING date2 IS NULL;

# --------------
# now the column is in date format (it's still a text column)
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y') ;

# now we change the table structure for having the column like a date TYPE
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

SELECT * FROM layoffs_staging2

