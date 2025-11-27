/*Foundational Questions*/

#1.What is the average salary across all employees?
	select format(round(avg(salary_usd),2),2) as Avg_Salary
    from employee_salary.employeesalaries;
    
#2.Count employees by education level and gender
	select education, gender, count(*) as Employee_ID
    from employee_salary.employeesalaries
    group by education, gender
    order by education, gender;

#3.	What is the minimum and maximum salary in the dataset?
		select format(round(min(salary_usd),2),2) as Minimum_Salary, format(round(max(salary_usd),2),2) as Maximum_Salary
		from employee_salary.employeesalaries;

#4.	How many employees are in each department?
		select department, count(*) as No_Employees
		from employee_salary.employeesalaries
        group by department
        order by No_Employees ASC;
        
#5.	What is the distribution of contract types (Full-Time, Part-Time, Contract)?
		select contract_type, count(*) as No_Employees
		from employee_salary.employeesalaries
        group by contract_type
        order by No_Employees ASC;
        
#6.	How many employees joined in each year?
		select joining_year, count(*) as No_Employees
        from employee_salary.employeesalaries
        group by joining_year 
        order by joining_year ASC;
	
#7.	Find the total salary expenditure by country
	select country, format(sum(salary_usd),2) as Total_Expenditure
    from employee_salary.employeesalaries
    group by country
    order by Total_Expenditure DESC;

#8.	What is the average age of employees in each city?
		select city, format(round(avg(age),2),2) as AVG_Employee_Age
        from employee_salary.employeesalaries
        group by city
        order by AVG_Employee_Age;
        
 /*Compensation Analysis*/
#1.	What is the average salary by department?
		select department, format(round(avg(salary_usd),2),2) as Avg_Salary
        from employee_salary.employeesalaries
        group by department
        order by Avg_Salary;

#2.	Which job title has the highest average salary?
		select Job_Title, format(round(AVG(Salary_USD),2),2) AS Avg_Salary
		from employee_salary.employeesalaries
		group by Job_Title
		order by Avg_Salary DESC
		LIMIT 1;

#3.	What is the average bonus percentage (Bonus ÷ Salary) per department?
		select department, format(round(avg(bonus_usd/salary_usd*100),2),2) as Avg_Bonus_Percentage
		from employee_salary.employeesalaries
        group by department
        order by  Avg_Bonus_Percentage;
	
#4.	Which country has the highest-paid employees on average?
        select country, format(round(Avg(salary_usd),2),2) as Highest_Paid_Employees
        from employee_salary.employeesalaries
        group by country
        order by Highest_Paid_Employees desc
        Limit 1;
        
#5.	Who are the top 10 highest earners?
		select employee_id, job_title, country, department,format(round(salary_usd,2),2) as Salary
        from employee_salary.employeesalaries
		order by salary_usd DESC
        limit 10;

/* Workforce Demographics*/
#1.	What is the average age of employees by department?
		select department, format(round(Avg(age),2),2) as Avg_Ageof_Employees
		from employee_salary.employeesalaries
		group by department
		order by Avg_Ageof_Employees ASC;

#2.	How many employees are male vs female in each department?
		select Department,
		SUM(case when Gender = 'Male' THEN 1 ELSE 0 END) AS Male_Count,
		SUM(case when Gender = 'Female' THEN 1 ELSE 0 END) AS Female_Count
		from employee_salary.employeesalaries
		group by Department
		order by Department;

#3.	What is the distribution of education levels across departments?
		select department,
        sum(case when Education ='High School' THEN 1 ELSE 0 END) AS High_School,
		sum(case when Education='Bachelor' THEN 1 ELSE 0 END) AS Bachelor,
        sum(case when Education ='Master' THEN 1 ELSE 0 END) AS Master,
        sum(case when Education ='PHD' THEN 1 ELSE 0 END) AS PHD
        from employee_salary.employeesalaries
		group by Department
		order by Department;
        
#4.	Which city has the most employees?
		select city, count(name) as No_of_Employees
        from employee_salary.employeesalaries
        group by city
        limit 1;
	
#5.	What’s the average years of experience by job title?
	select job_title, format(round(avg(experience_years),2),2) as Avg_Years_of_Experience
    from employee_salary.employeesalaries
    group by job_title
    order by Avg_Years_of_Experience;
    
/*Performance & Productivity*/
#1.	What is the average performance score by department?  
		select department, format(round(avg(performance_score),2),2) as Avg_PerformanceScore
        from employee_salary.employeesalaries
        group by department
        order by Avg_PerformanceScore;
        
#2.	Do employees with remote work = Yes have higher average performance scores?
        select department, remote_work, format(round(avg(performance_score),2),2) as Avg_PerformanceScore
		from employee_salary.employeesalaries
        group by department, remote_work
        order by Avg_PerformanceScore ;
        
#3.	What is the average work hours per week by contract type?
		select contract_type, format(round(avg(Work_Hours_Per_Week),2),2) as Avg_Work_Hours_Per_Week
        from employee_salary.employeesalaries
        group by contract_type
        order by Avg_Work_Hours_Per_Week ;
        
#4.	Is there a correlation between experience years and performance score?
		select
    (AVG(Experience_Years * Performance_Score) 
     - AVG(Experience_Years) * AVG(Performance_Score))
    /
    (STDDEV(Experience_Years) * STDDEV(Performance_Score)) AS Correlation
from employee_salary.employeesalaries;

#5.	Which employees have high performance but low salary (potential underpaid group)?
		select employee_id, name, department, job_title,salary_usd,performance_score
        from employee_salary.employeesalaries
        where performance_score >=9
        and salary_usd <=40000
        order by performance_score DESC, salary_usd ASC;

/*Advanced Analytical Questions*/
#1.	Which department has the highest salary-to-bonus ratio?
		select department, format(round(sum(salary_usd) / sum(bonus_usd),2),2) as Salary_Bonus_Ratio
		from employee_salary.employeesalaries
        group by department
        order by Salary_Bonus_Ratio DESC;
        
#2.	What is the average salary growth trend by joining year?
		select joining_year, format(round(avg(salary_usd),2),2) as Avg_Salary_Growth
        from employee_salary.employeesalaries
        group by joining_year
        order by joining_year ASC;
        
#3.	Which employees have above-average salary but below-average performance scores?
/*with stats as---calculates overall averages for salary &performance,cross join stats s ---makes those averages available for comparison*/
		with stats as (
        Select avg(salary_usd) as avg_salary, avg(performance_score) as Avg_PerformanceScore
        from employee_salary.employeesalaries)
			select e.employee_id, e.name,e.department,e.salary_usd,e.performance_score
            from employee_salary.employeesalaries e
			join stats s
            where e.salary_usd>s.avg_salary
            and e.performance_score<s. Avg_PerformanceScore
            order by e.salary_usd asc;
            
#4.What is the average salary by education level (High School, Bachelor, Master, PhD)?
		select education, format(round(avg(salary_usd),2),2) as Avg_Salary
        from employee_salary.employeesalaries
        group by education
        order by avg_salary asc;
        
#5.	Which country-city combinations show the highest concentration of employees?
		select Country, City, count(*) as No_of_Employees
        from employee_salary.employeesalaries
        group by Country, City
        order by Country desc;
        
#6.	What percentage of employees are remote vs non-remote, and how does salary differ?
		with stats AS (
        select count(*) as Total_Employees,
        sum(case when remote_work ='Yes' then 1 else 0 end) as Remote_Count,
        sum(case when remote_work ='No' then 1 else 0 end) as Non_Remote_Count,
		avg(case when remote_work ='Yes' then salary_usd end) as Avg_Remote_Salary,
        avg(case when remote_work ='No' then salary_usd end) as Avg_Non_Remote_Salary
        from employee_salary.employeesalaries )
			select format(round(remote_count *100.0/total_employees,2),2) as Remote_Percentage,
				   format(round(non_remote_count*100.0/total_employees,2),2) as NonRemote_Percentage,
                   format(round(avg_remote_salary,2),2) as Avg_Remote_Salary,
                  format(round(avg_non_remote_salary,2),2) as Avg_Non_Remote_Salary
                   from stats;
        
/*Career & Risk Insights*/
#1.	Which employees have high experience but low salaries (possible retention risk)?
 select employee_id, name, department,experience_years, salary_usd
    from employee_salary.employeesalaries
    where experience_years >=15 and salary_usd <=50000
    ORDER BY experience_years DESC, salary_usd ASC;
    
    /*one can also use the below formula*/
      WITH stats AS (
    SELECT 
        AVG(Experience_Years) AS avg_experience,
        AVG(Salary_USD) AS avg_salary
    FROM employee_salary.employeesalaries
)
SELECT e.Employee_ID,
       e.Name,
       e.Department,
       e.Experience_Years,
       e.Salary_USD
FROM employee_salary.employeesalaries e
CROSS JOIN stats s
WHERE e.Experience_Years > s.avg_experience
  AND e.Salary_USD < s.avg_salary
ORDER BY e.Experience_Years DESC, e.Salary_USD ASC;

#2.	What is the average salary difference between genders in the same department?
	select gender, department, format(round(avg(salary_usd),2),2) as Avg_Salary
    from employee_salary.employeesalaries
    group by gender, department
    order by gender, department;
  
  /*one can also use the below formula*/
WITH dept_gender_avg AS (
    SELECT 
        Department,
        Gender,
        AVG(Salary_USD) AS avg_salary
    FROM employee_salary.employeesalaries
    GROUP BY Department, Gender
)
SELECT d1.Department,
       d1.avg_salary AS avg_salary_female,
       d2.avg_salary AS avg_salary_male,
       (d2.avg_salary - d1.avg_salary) AS salary_diff
FROM dept_gender_avg d1
JOIN dept_gender_avg d2
  ON d1.Department = d2.Department
WHERE d1.Gender = 'Female'
  AND d2.Gender = 'Male'
ORDER BY salary_diff DESC;


#3.	Which departments rely most on part-time contracts?
		select Department,
    COUNT(CASE WHEN Contract_Type = 'Part-Time' THEN 1 END) AS part_time_count,
    COUNT(*) AS total_in_department,
    ROUND(100.0 * COUNT(CASE WHEN Contract_Type = 'Part-Time' THEN 1 END) 
        / COUNT(*), 2) AS part_time_percentage
FROM employee_salary.employeesalaries
GROUP BY Department
ORDER BY part_time_percentage DESC;

#4.	Who are the employees with over 20 years of experience but still on contract type = Part-Time?
		select name, department,experience_years, contract_type
        from employee_salary.employeesalaries
        where experience_years >20 and contract_type = 'Part-Time'
        order by experience_years asc;

#5.	Which employees joined after 2020 and already earn above the dataset’s average salary?
	select name, department,joining_year,salary_usd
    from employee_salary.employeesalaries
    where joining_year >2020 and salary_usd > (select round(avg(salary_usd),2) from employee_salary.employeesalaries)
    order by salary_usd asc;
   
			/*Other Questions*/
# 1.Filtering Aggregated Data (HAVING) 
# a.Which departments have an average salary above $90,000?
		select department, format(round(avg(salary_usd),2),2) as Avg_Salary
        from employee_salary.employeesalaries
        group by department
        Having avg(salary_usd) > 90000
        order by Avg_Salary DESC;
        
#b.	Find countries with more than 150 employees
		select country, count(*) as No_of_Employees
        from employee_salary.employeesalaries
        group by country
        Having Count(*) > 150
        order by No_of_Employees DESC;
#c.	Show cities where the average bonus exceeds $12,000
		select city, format(round(avg(bonus_usd),2),2) as Avg_Bonus
        from employee_salary.employeesalaries
        group by city
        Having Avg(bonus_usd) >9500
        order by Avg_Bonus;
#d.	Which job titles have more than 50 employees?
		select job_title, count(*) as No_of_Employees
        from employee_salary.employeesalaries
        group by job_title
        Having Count(*) > 50
        order by No_of_Employees DESC;
        
# 2.Multiple Conditions & Logic 
#a. Find employees who earn above-average salary and work remotely
		select name, department, remote_work,salary_usd
        from employee_salary.employeesalaries
        where salary_usd > (select avg(salary_usd) from employee_salary.employeesalaries ) and Remote_Work ='Yes'
        order by salary_usd desc;
    
#b.	List employees with 10+ years experience but salary below $70,000
		select employee_id, experience_years,salary_usd
        from employee_salary.employeesalaries
        where experience_years >10 and salary_usd<70000
        order by experience_years DESC, salary_usd ASC;
#c.	Show employees aged 30-40 with a Master's degree working in Finance
		select employee_id, education, department, age
        from employee_salary.employeesalaries
        where age between '30' and '40' and education ='master' and department='finance'
        order by age desc;
#d.	Find part-time employees with performance scores of 8 or higher
        SELECT Employee_ID,Department,Contract_Type,Performance_Score
		FROM EmployeeSalaries
		WHERE Contract_Type = 'Part-Time' AND Performance_Score >= 8
		ORDER BY Performance_Score DESC;
        
#3.	Date/Year Calculations 
#a.	How many employees joined each year?
		select joining_year, count(*) as Total_employees
        from employee_salary.employeesalaries
        group by joining_year
        order by joining_year asc;
#b.	Find employees who have been with the company for more than 15 years (2025 - Joining_Year > 15)
		select name,employee_id,joining_year,(2025-joining_year) as Years_Working
        from employee_salary.employeesalaries
		 where (2025-joining_year) >15
        order by Years_Working asc;
#c.	Show the distribution of employees by joining year and contract type
		select joining_year,
        sum(case when contract_type ='Part-Time' THEN 1 ELSE 0 END) AS Part_Time,
		sum(case when contract_type='Contract' THEN 1 ELSE 0 END) AS Contract,
        sum(case when contract_type ='Full-Time' THEN 1 ELSE 0 END) AS Full_Time
        from employee_salary.employeesalaries
		group by joining_year
		order by joining_year;

#4.	Subqueries 
#a.	Find employees earning more than the average salary of their department
		select employee_id, name,department,salary_usd
        from employee_salary.employeesalaries e
        where salary_usd > 
			(select avg(salary_usd) from employee_salary.employeesalaries
            where department = e.department)
            order by department, salary_usd desc;
        
#b.	List all employees whose salary is in the top 10% company-wide
		select Employee_ID,Name,  Salary_USD
		from (
		select Employee_ID,Name,Salary_USD,
           PERCENT_RANK() OVER (ORDER BY Salary_USD DESC) AS salary_percentile
		from EmployeeSalaries
) ranked
where salary_percentile <= 0.10
order by Salary_USD DESC;
     
#c.	Show employees with performance scores higher than the average of their city
		select e.employee_id, e.name,e.city,e.performance_score
        from employee_salary.employeesalaries e
         where e.performance_score > (
			select avg(e2.performance_score)
            from employee_salary.employeesalaries e2
            where e2.city = e.city )
            order by city, performance_score asc;
	
#5.	Window Functions 
#a.	Rank employees by salary within each department
		select employee_id, name, department, salary_usd,
			RANK() Over(Partition by department
				order by salary_usd desc
                ) as salary_rank
                from employee_salary.employeesalaries;
#c.	Find the salary percentile for each employee within their country
		select employee_id, name, country, salary_usd,
       round( percent_rank() over (
			partition by country 
            order by salary_usd ) ,3) as Salary_Percentile
        from employee_salary.employeesalaries;
        
#d.	Show the difference between each employee's salary and their department average
		select employee_id, name, department, salary_usd, format(round(salary_usd-avg(salary_usd) over ( partition by department),2),2)
        As Salary_Diff_From_Dept_Avg
        from employee_salary.employeesalaries;
        
#6.	Complex Joins & Analysis 
#a.	Compare average salaries between remote and non-remote workers by department
		select department, remote_work, format(round(avg(salary_usd),2),2) as Avg_Salary
        from employeesalaries
        group by department, remote_work
        order by department, remote_work;
#b.	Find the gender pay gap (average salary difference) in each department
		select department,
			format(round(avg(case when Gender = 'Male' THEN salary_usd END),2),2) AS Avg_Male_Salary,
            format(round(avg(case when Gender = 'Female' THEN salary_usd END),2),2) AS Avg_Female_Salary,
            format (
				round (
                        avg(case when Gender = 'Male' THEN salary_usd END) -  
                        avg(case when Gender = 'Female' THEN salary_usd END),2),2) as Gender_Pay_Gap
			from employeesalaries
            group by department
            order by department;
            
#c.	Show correlation between education level and average salary by job title
		select Job_Title, Education, format(round(avg(salary_usd),2),2) AS Avg_Salary
        from employee_salary.employeesalaries
        group by Job_Title, Education
        order by Job_Title, Education;
#d.	Calculate salary-to-bonus ratio by performance score
		select performance_score, 
				format(round(avg(salary_usd/bonus_usd),2),2) AS Avg_Salary_Bonus_Ratio
		from employeesalaries
        group by performance_score
        order by Performance_Score;
        
#7.	Advanced Aggregations 
#a.	Find the department with the highest salary variance
		select department,format(round(variance(salary_usd),2),2) as Salary_Variance
        from employeesalaries
        group by department
        order by Salary_Variance
        limit 1;
        
#b.	Calculate the median salary for each job title
		select job_title, format(round(avg(salary_usd),2),2) as Median_Salary
			from 
				(select job_title, salary_usd, 
					row_number () over (Partition By Job_Title order by salary_usd) as rn,
					count(*) over (partition by job_title) as cnt
				from employeesalaries ) t
        where rn IN (FLOOR((cnt +1)/2), ceil((cnt+1)/2))
        group by job_title
        order by Median_Salary DESC;
#c.	Show the distribution of work hours across different contract types
		select Contract_Type,
        min(work_hours_per_week) as Min_Hours,
		max(work_hours_per_week) as Max_Hours,
		format(round(Avg(work_hours_per_week),2),2) as Avg_Hours,
		format(round(stddev(work_hours_per_week),2),2) as Stddev_Hours,
        count(*) as Total_Employees
        from employeesalaries
        group by Contract_Type
        order by Avg_Hours Desc;
#d.	Identify departments with the most balanced gender representation
		select department,
			sum(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male_Count,
			sum(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female_Count,
				abs(sum(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) -
				sum(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END)) as Gender_Difference
			from employeesalaries
            group by department
            order by Gender_Difference Asc;
            
#8.	Complex Business Questions 
#a.	Which combination of education + experience yields the highest average salary?
		select education, experience_years, format(round(avg(salary_usd),2),2) as Highest_Salary
        from employeesalaries
        group by education, experience_years
        order by  education desc,experience_years desc,Highest_Salary desc;
#b.	Find employees who are outliers (salary significantly different from peers with similar profiles)
		select e.Employee_ID, e.Name, e.Job_Title, e.Education, e.Experience_Years, e.Salary_USD, stats.Avg_Salary,stats.StdDev_Salary,
			CASE 
         WHEN e.Salary_USD > stats.Avg_Salary + 2 * stats.StdDev_Salary THEN 'High Outlier'
         WHEN e.Salary_USD < stats.Avg_Salary - 2 * stats.StdDev_Salary THEN 'Low Outlier'
         ELSE 'Normal'
		END AS Outlier_Flag
	from EmployeeSalaries e
     join (
    select Job_Title,Education,round(avg(Salary_USD),2) AS Avg_Salary,round(STDDEV(Salary_USD),2) AS StdDev_Salary
    from EmployeeSalaries
    group by Job_Title,education
) stats
ON e.Job_Title = stats.Job_Title
AND e.Education = stats.Education
WHERE e.Salary_USD > stats.Avg_Salary + 1 * stats.StdDev_Salary
   OR e.Salary_USD < stats.Avg_Salary - 1 * stats.StdDev_Salary
ORDER BY e.Job_Title, e.Education, e.Salary_USD;

#c.	Calculate the ROI of experience (salary increase per year of experience) by department
		select department, round(sum(salary_usd)/sum(experience_years),2) as ROI_Per_Year
        from employeesalaries
        group by department
        order by ROI_Per_Year;
#d.	Identify which factors (age, education, experience, city) correlate most with high performance scores
	-- Correlation of Age with Performance Score
SELECT 'Age' AS Factor,
       (AVG(Age * Performance_Score) - AVG(Age) * AVG(Performance_Score)) /
       (STDDEV(Age) * STDDEV(Performance_Score)) AS Correlation_Value
FROM EmployeeSalaries
UNION ALL

-- Correlation of Experience Years with Performance Score
SELECT 'Experience_Years',
       (AVG(Experience_Years * Performance_Score) - AVG(Experience_Years) * AVG(Performance_Score)) /
       (STDDEV(Experience_Years) * STDDEV(Performance_Score))
FROM EmployeeSalaries
UNION ALL

-- Correlation of Education Level with Performance Score
-- Encode education levels numerically
SELECT 'Education',
       (AVG(
            CASE Education
                WHEN 'High School' THEN 1
                WHEN 'Bachelor'    THEN 2
                WHEN 'Master'      THEN 3
                WHEN 'PhD'         THEN 4
            END * Performance_Score
        ) - 
        AVG(
            CASE Education
                WHEN 'High School' THEN 1
                WHEN 'Bachelor'    THEN 2
                WHEN 'Master'      THEN 3
                WHEN 'PhD'         THEN 4
            END
        ) * AVG(Performance_Score)) /
       (STDDEV(
            CASE Education
                WHEN 'High School' THEN 1
                WHEN 'Bachelor'    THEN 2
                WHEN 'Master'      THEN 3
                WHEN 'PhD'         THEN 4
            END
        ) * STDDEV(Performance_Score))
FROM EmployeeSalaries
UNION ALL

-- Correlation of City with Performance Score
-- Encode cities numerically
SELECT 'City',
       (AVG(
            CASE City
                WHEN 'NY'      THEN 1
                WHEN 'London'  THEN 2
                WHEN 'Karachi' THEN 3
                WHEN 'Delhi'   THEN 4
                WHEN 'Toronto' THEN 5
                WHEN 'LA'      THEN 6
            END * Performance_Score
        ) - 
        AVG(
            CASE City
                WHEN 'NY'      THEN 1
                WHEN 'London'  THEN 2
                WHEN 'Karachi' THEN 3
                WHEN 'Delhi'   THEN 4
                WHEN 'Toronto' THEN 5
                WHEN 'LA'      THEN 6
            END
        ) * AVG(Performance_Score)) /
       (STDDEV(
            CASE City
                WHEN 'NY'      THEN 1
                WHEN 'London'  THEN 2
                WHEN 'Karachi' THEN 3
                WHEN 'Delhi'   THEN 4
                WHEN 'Toronto' THEN 5
                WHEN 'LA'      THEN 6
            END
        ) * STDDEV(Performance_Score))
FROM EmployeeSalaries;

#9.	Data Quality & Analysis 
#a.	Find any potential data anomalies (e.g., 0 experience years with Manager title)
	select Employee_ID,Name,  Job_Title, Experience_Years, Education, Salary_USD, Department
	from EmployeeSalaries
	where
      (Job_Title LIKE '%Manager%' AND Experience_Years = 0)
			OR (Experience_Years < 0) -- Negative or unrealistic experience
			OR (Experience_Years > 50)-- Extremely high experience (e.g., > 50 years)
			OR   (Salary_USD <= 0)-- Salary anomalies (negative or zero)
			OR (Education IS NULL OR Department IS NULL);-- Missing critical fields
      
#b.	Identify employees with unusual work hours (outside normal ranges)
		select Employee_ID, Name,Department,Contract_Type,Work_Hours_Per_Week
		from EmployeeSalaries
		where Work_Hours_Per_Week < 40   
		OR Work_Hours_Per_Week > 50   
		order by Work_Hours_Per_Week;

#c.	Check for salary consistency within job titles and experience levels
	select Job_Title,Experience_Years,
       format(round(MIN(Salary_USD),2),2)  AS Min_Salary,
       format(round(MAX(Salary_USD),2),2)   AS Max_Salary,
       format(round(AVG(Salary_USD),2),2) AS Avg_Salary,
		format(round(STDDEV(Salary_USD),2),2) AS Salary_StdDev,
       COUNT(*)          AS Employee_Count,
       format(round((MAX(Salary_USD) - MIN(Salary_USD)),2),2) AS Salary_Range
		from EmployeeSalaries
		group by Job_Title, Experience_Years
		having COUNT(*) > 1  
        order by Job_Title desc, Experience_Years desc, Salary_Range DESC;

#d.	Find employees with mismatched profiles (young age but high experience)
	select Employee_ID, Name,  Age,Experience_Years, Job_Title, Department,Salary_USD
	from EmployeeSalaries
	where Age < 25 AND Experience_Years > 10   -- young but unusually high experience
   OR Age < Experience_Years               -- impossible case: more experience than age
	order by Age, Experience_Years DESC;

#10.Pivoting & Reporting 
#a.	Create a pivot showing average salary by department and education level
		select Department,
      format(round(AVG(CASE WHEN Education = 'High School' THEN Salary_USD END),2),2) AS Avg_HighSchool,
       format(round(AVG(CASE WHEN Education = 'Bachelor'    THEN Salary_USD END),2),2) AS Avg_Bachelor,
       format(round(AVG(CASE WHEN Education = 'Master'      THEN Salary_USD END),2),2) AS Avg_Master,
       format(round(AVG(CASE WHEN Education = 'PhD'         THEN Salary_USD END),2),2) AS Avg_PhD
	from EmployeeSalaries
	group by Department
	order by Department;

#b.	Generate a report of employee count by country, city, and department
	select country, city, department, count(*) as Total_Employees
    from employeesalaries
    group by country, city, department
    order by country, city, department;
#c.	Show salary quartiles for each job title
		select Job_Title,Quartile,
       MIN(Salary_USD) AS Min_Salary,
       MAX(Salary_USD) AS Max_Salary
		from (
		select Job_Title,Salary_USD,
           NTILE(4) OVER (PARTITION BY Job_Title ORDER BY Salary_USD) AS Quartile
    FROM EmployeeSalaries
) q
	group by Job_Title, Quartile
	order by Job_Title, Quartile;

#d.	Create a gender distribution matrix across departments and job titles
		select Department, Job_Title,
			SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male_Count,
			SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female_Count,
			COUNT(*) AS Total_Employees
		from EmployeeSalaries
        group by Department, Job_Title
		order by Department, Job_Title;
        
#11.	Complex Analytics 
#a.	Perform cohort analysis: average salary progression by joining year cohorts
		select joining_year, 
        format(round(avg(salary_usd),2),2) as Avg_Salary, format(round(avg(bonus_usd),2),2) as Avg_Bonus, count(*) as Total_Employees
        from employeesalaries
        group by joining_year
        order by joining_year;
#b.	Calculate employee retention metrics (assuming current year is 2025)
		select Joining_Year,COUNT(*) AS Cohort_Size,
		SUM(CASE WHEN (2025 - Joining_Year) <= Experience_Years THEN 1 ELSE 0 END) AS Retained_Employees,
		ROUND(SUM(CASE WHEN (2025 - Joining_Year) <= Experience_Years THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS Retention_Rate_Percent
		from  EmployeeSalaries
		group by Joining_Year
		order by Joining_Year;

#c.	Create a comprehensive compensation analysis including salary, bonus, and total compensation percentiles
#12.	Optimization & Performance 
#a.	Write a query to find the most "valuable" employees (high performance, reasonable salary)
	select Employee_ID, Name,  Department, Job_Title, Performance_Score,Salary_USD,Bonus_USD,
    (Salary_USD + Bonus_USD) AS Total_Comp
	from EmployeeSalaries
	where Performance_Score >= 8   -- high performance threshold
    AND Salary_USD < (
        select avg(Salary_USD) 
        from EmployeeSalaries e2
        where e2.Department = EmployeeSalaries.Department
          AND e2.Job_Title = EmployeeSalaries.Job_Title
    )  -- earning below average for same role
	order by Performance_Score DESC, Salary_USD ASC;

#b.	Identify departments that are over/under-budget if average target salary is $89,000
		select department, format(round(avg(salary_usd),2),2) as Avg_Salary,
         case
         when avg(salary_usd)>89000 then 'Over_Budget'
         when avg(salary_usd)<89000 then 'Under_Budget'
         else 'On_Target'
         end as Budget_Status
         from employeesalaries
         group by department
         order by Avg_Salary Desc;
#c.	Find optimal team compositions based on skill diversity (using education + job title as proxy)
	select Department, Education, Job_Title,COUNT(*) AS Employee_Count
    from EmployeeSalaries
	group by Department, Education, Job_Title
	order by Department, Education, Job_Title;
	


