
--Question 1:
--How can we create a dedicated database?
---------------------------------Create DATABASE--------------------------
create database ExpensesDB

--Question 2:
--How can we select and use the database for analysis?
---------------------------------Use DATABASE-----------------------------
use ExpensesDB

--Question 3:
--How can we create a table to store and manage expense transactions?
---------------------------------Create 1st Table--------------------------
create table Expenses
(Expense_ID int primary key identity(1,1),
 Expense_Date Date,
 Category varchar(50),
 Description varchar(100),
 Amount Decimal(10,2),
 Payment_Mode varchar(30)
)

--Question 4:
--How can we Insert expense transactions in the Expenses table?
--------------------------------Insert data in 1st table-------------------
Insert into Expenses(Expense_Date,category,Description,Amount,Payment_Mode)
values('2026-11-01','Food','Dinner',450,'Upi'),
('2026-11-02','Travel','Cab',300,'Cash'),
('2026-11-03','Shopping','Shirt',1200,'Card'),
('2026-11-04','Food','Lunch',250,'Upi'),
('2026-11-05','Bills','Electricity',1800,'Upi'),
('2026-11-06','Travel','Metro',100,'Cash'),
('2026-11-07','Food','Breakfast',150,'Cash'),
('2026-11-08','Shopping','Shoes',2000,'Cash'),
('2026-11-09', 'Food', 'Pizza', 650, 'UPI'),
('2026-11-10', 'Travel', 'Petrol', 2500, 'Card'),
('2026-11-11', 'Shopping', 'Jeans', 1800, 'UPI'),
('2026-11-12', 'Bills', 'Mobile Recharge', 599, 'UPI'),
('2026-11-13', 'Entertainment', 'Movie Tickets', 800, 'Card'),
('2026-11-14', 'Food', 'Groceries', 2200, 'Cash'),
('2026-11-15', 'Health', 'Medicines', 450, 'UPI'),
('2026-11-16', 'Travel', 'Auto', 180, 'Cash'),
('2026-11-17', 'Education', 'Books', 1200, 'Card'),
('2026-11-18', 'Food', 'Restaurant', 950, 'Card'),
('2026-11-19', 'Shopping', 'Watch', 3500, 'Card'),
('2026-11-20', 'Bills', 'Internet Bill', 999, 'UPI'),
('2026-11-21', 'Entertainment', 'OTT Subscription', 499, 'UPI'),
('2026-11-22', 'Health', 'Doctor Consultation', 700, 'Cash'),
('2026-11-23', 'Education', 'Online Course', 2500, 'Card'),
('2026-11-24', 'Travel', 'Train Ticket', 1500, 'UPI'),
('2026-11-25', 'Food', 'Snacks', 300, 'Cash')

--Question 5:
--How can we create a table to allocated monthly budgets?
--------------------------------------Create 2nd table---------------------------
Create table Categories
(
 Category_ID int primary key identity(1,1),
 Category_Name varchar(50),
 Monthly_Budget decimal(10,2)
)

--Question 6:
--How can we Insert values in categories table?
--------------------------------------Insert data in 2nd table--------------------
insert into categories(Category_Name,Monthly_Budget)
values('Food',8000),
('Travel',5000),
('Shopping',6000),
('Bills',4000),
('Entertainment',3000),
('Health',5000),
('Education',4000),
('Rent',12000),
('Fitness',2000),
('Personal Care',2500)

--Question 7:
--How can we retrieve and review all expense and categories in a table form?
Select*from Expenses
select*from categories

--Question 8:
--How can we identify high-value and low-value expense transactions?
-------------------------Where and Relational operators(>, <, >=, <=, ==)
Select*from Expenses
where Amount>500

select * from Expenses
where Amount<=300

--Question 9:
--What is the overall financial summary of recorded expenses?
--------------------------Aggregate functions
--Sum(),Max(),Min(),Avg(),Count()
Select sum(Amount) as Total_expenses,
Max(Amount) as Max_expense,
Min(Amount) as Min_expense,
Avg(Amount) as Avg_expense,
Count(Amount) Total_Count
from Expenses

--Question 10:
--What are the key spending patterns across expense
--categories, transaction amounts and payment modes?
---------------------------------Order by (Amount)
Select top 2*
from Expenses
order by Amount desc

Select top 2*
from Expenses
order by Amount asc

---------------------------------Group by and Order by
Select Category,
Sum(Amount) as Total_Expense
from Expenses
group by Category
order by Total_Expense desc

Select Category,
Sum(Amount) as Total_Expense
from Expenses
group by Category
order by Total_Expense asc

---------------------------------Group by and Having
select Payment_mode,
Sum (Amount) as Total_amount
from Expenses
group by Payment_Mode

select payment_mode,
sum (amount) as total_amount
from expenses
group by payment_mode
having sum(amount)>=2500

select Category,
sum (amount) as total_amount
from expenses
group by Category
having sum(amount)>=1000

---------------------------------Group by, Having and Order by
Select Category,
Sum(Amount) as Total_Expense
from Expenses
group by Category
having sum(amount) >=2500
order by Total_Expense asc

--Question 11:
--How are expense records and category-wise monthly
--budgets related across different join operations?
------------------------------JOINS
-------------------------1. INNER JOINS

select e.description,c.monthly_budget
from expenses e
inner join categories c
on e.category=c.category_name

-------------------------2. RIGHT OUTER JOINS
select e.description,c.monthly_budget
from expenses e
right outer join categories c
on e.category=c.category_name

-------------------------3.FULL OUTER JOINS

select e.description,c.monthly_budget
from expenses e
full outer join categories c
on e.category=c.category_name

-------------------------4. CROSS JOINS

select e.description,c.monthly_budget
from expenses e
cross join categories c

--Question 12:
--How can we create and alter a simplified expense
--report with selected columns?
------------------------------VIEW
-----------------------1. CREATE VIEW
Go
create view SQL_View
as
select expense_Id,Description,Amount
from expenses
Go

select*from SQL_View

-----------------------2. ALTER VIEW
Go
alter view SQL_View
as
select expense_Id,Description,Amount,Payment_Mode
from expenses
Go

select*from SQL_View

--Question 13:
--How can we automatically generate a confirmation
--message when new expense records are INSERT, UPDATE and DELETE operations using Triggers?
-------------------------------TRIGGER
------------------------------- 1. INSERT
Go
create trigger tri_Insert_Expense
on Expenses
after insert
as
begin
	Print 'New Expense Inserted Successfully!'
end
Go

Insert into Expenses(Expense_Date,category,Description,Amount,Payment_Mode)
values('2026-11-26','Food','Coffee',200,'Upi'),
('2026-11-27','Travel','Bus ticket',150,'Cash')

------------------------------- 2. UPDATE
Go
create trigger tri_Update_Expense
on Expenses
after update
as
begin
	Print 'Update Successfully!'
end
Go

update Expenses set Description='Cold Coffee'
where Expense_ID=27


------------------------------- 2. DELETE
Go
create trigger tri_Delete_Expense
on Expenses
after delete
as
begin
	Print 'Expense Deleted Successfully!'
end
Go

Delete from Expenses
where Expense_ID IN (26, 27)

select*from Expenses
select*from categories

--Question 14:
--How can we rank expense categories based on their
--monthly budgets using different window functions?
------------------------------- WINDOW FUNCTIONS
------------------------------- 1. ROWNUMBER()
select Category_name, Monthly_Budget,
ROW_NUMBER() over 
(
 order by Monthly_Budget desc
)
as 'Row Number'
from Categories

------------------------------- 2. RANK()
select Category_name, Monthly_Budget,
RANK() over 
(
 order by Monthly_Budget desc
)
as 'Rank'
from Categories

------------------------------- 3. DENSE_RANK()
select Category_name, Monthly_Budget,
Dense_Rank() over 
(
 order by Monthly_Budget desc
)
as 'Dense_Rank'
from Categories



select*from Expenses
select*from categories