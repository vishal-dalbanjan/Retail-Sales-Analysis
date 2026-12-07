SHOW TABLES FROM retail_sales_analysis;alter

SELECT * FROM `supermarket analysis`
LIMIT 10; 
SELECT COUNT(*) FROM `supermarket analysis`;
SELECT SUM(Sales) AS Total_Revenue
FROM `supermarket analysis`;
SELECT Branch, SUM(Sales) AS
Total_Revenue
FROM `supermarket analysis`
GROUP BY Branch
ORDER BY Total_Revenue DESC ;
SELECT `Product Line`, SUM(Sales) AS 
Total_Revenue
FROM `Supermarket Analysis`
GroUp By `Product Line`
ORDER BY Total_Revenue DESC;
SELECT `Customer Type`, SUM(Sales) AS Total_Revenue
FROM `Supermarket Analysis` 
GROUP BY `Customer Type`
ORDER BY Total_revenue DESC ;
SELECT Payment, COUNT(*) AS Transaction_Count
FROM `Supermarket Analysis`
GROUP BY Payment
ORDER BY Transaction_Count DESC;
SELECT `Product Line`, AVG(Rating) AS Average_Rating
FROM `Supermarket Analysis`
GROUP BY `Product Line`
ORDER BY Average_Rating DESC;
SELECT MONTH (`DATE`) AS Month_Number ,
SUM(Sales) AS Total_Revenue
FROM `Supermarket Analysis` 
GROUP BY MONTH(`DATE`)
ORDER BY Month_Number ;
SELECT MONTH(STR_TO_DATE(`Date`,'%c/%e/%Y')) AS Month_Number ,
SUM(Sales) AS Total_Revenue
FROM `Supermarket Analysis` 
GROUP BY MONTH (STR_TO_DATE(`Date`,'%c/%e/%Y'))
ORDER BY Month_Number;
SELECT STR_TO_DATE(`Date`, `%c/%e/%Y`)
FROM `supermarket analysis`
LIMIT 5;

SELECT Branch, City,SUM(Sales) AS Total_Revenue 
FROM `supermarket analysis` 
GROUP BY Branch, City 
ORDER BY Total_Revenue DESC;
USE retail_sales_analysis;
Select * 
FROM `supermarket analysis`
Where Sales > 1000;
Select * from `supermarket analysis` 
Where Sales > 1000
AND Quantity >= 5 ;
select * 
from `supermarket analysis` 
where Sales BETWEEn 500 and 1000 ;
select * from `supermarket analysis` 
order by Sales desc
limit 5;
select `Product Line`,SUM(Sales) AS Total_Revenue
from `supermarket analysis`
group by `Product Line`
having sum(Sales) > 50000
order by Total_Revenue DESC ;
select distinct Payment
from `supermarket analysis`;
select Branch,COUNT(*) AS Transaction_Count 
from `supermarket analysis`
group by Branch
order by Transaction_Count DESC
SELECT Branch, AVG(Sales) AS Average_Transaction_Value
from `supermarket analysis`
group by Branch
order by Average_Transaction_Value DESc;
select Branch, `Product Line`,Sum(Sales) AS Total_Revenue
FROM `supermarket analysis`
group by Branch,`Product Line`
order by Branch, Total_Revenue Desc ;
select DAYNAME(STR_TO_DATE(`Date`,'%c/%e/%Y')) AS Day_Name,
sum(Sales) AS Total_Revenue,Count(*) AS Transaction_Count FROM 
`supermarket analysis`
group by DAYNAME(STR_TO_DATE(`Date`,'%c/%e/%Y'))
Order by Total_Revenue desc;
select Branch,SUM(`Gross Income`) AS Total_Gross_Income
FROM `supermarket analysis`
group by Branch 
Order by Total_Gross_Income DESC;
select `Product Line`, sum(`Gross Income`) AS
Total_Gross_Income from `supermarket analysis`
group by `Product Line`
order by Total_Gross_Income desc;
select `Customer Type`, sum(`Gross Income`) AS Total_Gross_Income
from `supermarket analysis` 
group by `Customer Type`
order by Total_Gross_Income Desc ;

select `Product Line`, Sum(Quantity) As Total_Quantity_Sold 
From `supermarket analysis`
group by `Product Line`
Order BY Total_Quantity_Sold DESC;


select Branch, Payment,
count(*) AS Transaction_Count
from `supermarket analysis`
group by Branch,Payment
order by Branch, Transaction_Count desc ;
select Branch, Payment , sum(sales) AS Total_Revenue
from `supermarket analysis`
group by Branch,Payment
order by Branch, Total_Revenue DESC ;
select Branch, `Product Line`, sum(Quantity) as Total_Quantity_Sold
from `supermarket analysis`
group by Branch,`Product Line`
order by Branch,Total_Quantity_Sold
DESC ;
 select Branch, MAX(Sales) AS Highest_Transaction
 From `supermarket analysis`
 group by Branch
 Order by Highest_Transaction desc;
 select DAYNAME(STR_TO_DATE(`Date`, '%c/%e/%Y')) as Day_Name,Sum(Sales) AS Total_Revenue,
 Count(*) AS Transaction_Count
 from `supermarket analysis`
 group by DAYNAME(STR_TO_DATE(`Date`, '%c/%e/%Y'))
 order by Total_Revenue desc ;
 use retail_sales_analysis;
 select Branch, sum(`Gross income`) as Total_Gross_Income
 from `supermarket analysis` group by Branch
 order by Total_Gross_Income desc ;