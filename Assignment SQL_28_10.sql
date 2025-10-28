use cohort130;
select * from tips_dataset;
#### Assignemnet  - 

-- Retrieve all records where the day is Sunday and the customer is a smoker.
select * from tips_dataset where day = 'Sun' and smoker = 'Yes';

-- Display the records where the tip is greater than 5 and the total bill is less than 25.
Select * from tips_dataset where tip > 5 and total_bill < 25;
---Get all records where the customer is female and visited during Dinner time.
select * from tips_dataset where sex = 'Female' and time = 'Dinner';

---- Show all entries where the size of the group is greater than or equal to 4 and day = 'Sat'.
select * from tips_dataset where size >= 4 and day ='Sat';

--- Retrieve the top 10 highest total bills using the ORDER BY and LIMIT clauses.
select * from tips_dataset order by total_bill Desc limit 10;

---- Display the 5 lowest tips given on Fridays using ORDER BY and LIMIT.
select * from tips_dataset order by tip asc limit 5;

#### Fetch all rows where the tip is between 3 and 6 and the customer is not a smoker
select * from tips_dataset where tip between 3 and 6 and smoker = 'No';

#### List the first 10 rows, then use OFFSET to display the next 10 rows (rows 11â€“20).
select * from tips_dataset limit 10 offset 10;

#### Retrieve all records where the total bill exceeds 40, order them by tip in descending order, and show only the top 5 results.
select * from tips_dataset where total_bill > 40 order by tip desc limit 5;

#### Get all records where the time is Lunch and the tip is greater than 20% of the total bill (use a calculated condition in the WHERE clause
select * from tips_dataset where time = 'Lunch' and tip > (total_bill *(20/100));

#### Find the total number of records in the tips table.
select count(*) from tips_dataset;


#### Calculate the total sum of tips given by all customers.
select sum(tip)from tips_dataset;

#### Find the average total bill amount.
select avg(total_bill)from tips_dataset;

#### Determine the maximum tip and minimum tip from the dataset.
select max(tip)from tips_dataset;
select min(tip)from tips_dataset;


#### Calculate the average tip given by male and female customers separately.
SELECT SEX, AVG (TIP) FROM tips_dataset group by sex;

#### Find the total number of smokers and non-smokers.
select smoker, count(smoker) from tips_dataset group by smoker;

Compute the average total bill per day (group by day).
SELECT day, AVG(total_bill) FROM tips_dataset group by day;

#### Find the total tip amount per day and sort the result in descending order of total tips.
SELECT day, sum(tip) FROM tips_dataset group by day order by sum(tip) desc;

#### Determine the average tip percentage (tip / total\_bill \* 100) for each day.
SELECT day, AVG(tip/total_bill*100) FROM tips_dataset group by day;

#### Calculate the average party size for each day and time combination.
SELECT day,time, AVG(size) FROM tips_dataset group by day,time;