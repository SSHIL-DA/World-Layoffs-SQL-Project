-- Data cleaning

SELECT * 
FROM layoffs;


-- 1. remove duplicates
-- 2. standadize the data 
-- 3. null values 
-- 4. remove any coloumns which is not rellevent 


create table layoffs_staging
like layoffs;

SELECT *
FROM layoffs_staging;

INSERT layoffs_staging
SELECT *
FROM layoffs;

select *,
row_number() over(
 PARTITION BY company,industry,total_laid_off, percentage_laid_off,`date`
 ) AS ROW_NUM
from layoffs_staging;

with duplicate_cte as 
(
select *,
row_number() over(
 PARTITION BY company,location,
 industry,total_laid_off, percentage_laid_off,`date`,stage,country,funds_raised_millions) AS ROW_NUM
from layoffs_staging
)
select *
from duplicate_cte
where row_num > 1;


select *
from layoffs_staging
where company ='Casper'; 

with duplicate_cte as 
(
select *,
row_number() over(
 PARTITION BY company,location,
 industry,total_laid_off, percentage_laid_off,`date`,stage,country,funds_raised_millions) AS ROW_NUM
from layoffs_staging
)
delete
from duplicate_cte
where row_num > 1;

select *
from duplicate_cte;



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


select *
from layoffs_staging2
WHERE row_num > 1;

INSERT INTO layoffs_staging2
SELECT *,
row_number() over(
 PARTITION BY company,location,
 industry,total_laid_off, percentage_laid_off,`date`,stage,country,funds_raised_millions) AS ROW_NUM
from layoffs_staging;


DELETE 
from layoffs_staging2
WHERE row_num > 1;

select *
from layoffs_staging2; 


-- Sandardizing data 

select  company ,trim(company)
from layoffs_staging2;

update layoffs_staging2
set company = trim(company);

select  *
from layoffs_staging2
where industry like 'Crypto%';

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';


select distinct country , trim(trailing '.' from country)
from layoffs_staging2
order by 1;

update layoffs_staging2 
set country = trim(trailing '.' from country)
where country like 'United States%' ;


select`date`
from layoffs_staging2 ;


alter table layoffs_staging2 
modify column `date` date ;

select *
from layoffs_staging2;


-- null 

select *
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;


select *
from layoffs_staging2
where industry is null 
or  industry ='';

select *
from layoffs_staging2
where company like 'Bally%';


update layoffs_staging2
set industry = null 
where industry='';


select *
from layoffs_staging2 t1
join layoffs_staging2 t2
    on t1.company= t2.company
    and  t1.location = t2 .location 
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;


update  layoffs_staging2 t1
join layoffs_staging2 t2
   on t1.company = t2 .company
set t1.industry = t2.industry
where (t1.industry is null )
and t2.industry is not null;


select *
from layoffs_staging2;


select *
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

delete
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select *
from layoffs_staging2;

alter table layoffs_staging2
drop column row_num;

