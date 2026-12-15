
insert into departments (department_name) values 
('HR'),
('Marketing'),
('Finance'),
('IT'),
('Salse'),
('Engineering'),
('Customar Support'),
('Administration'),
('Research'), 
('Quality Assurance');



insert into employees (employee_name, department_id, salary, hire_date)
  values 
   ('Rahim Uddin', 1, 35000, '2022-01-15'),
('Karim Ahmed', 2, 42000, '2021-03-20'),
('Sakib Hasan', 3, 50000, '2020-06-10'),
('Nusrat Jahan', 4, 55000, '2019-08-25'),
('Tanvir Hossain', 5, 30000, '2023-02-12'),
('Mehedi Hasan', 6, 60000, '2018-11-05'),
('Sumaiya Akter', 7, 32000, '2022-07-18'),
('Fahim Rahman', 8, 45000, '2020-09-14'),
('Jannatul Ferdous', 9, 48000, '2021-12-01'),
('Arif Hossain', 10, 52000, '2019-04-22'),
('Imran Khan', 1, 38000, '2023-05-10'),
('Sadia Islam', 2, 40000, '2022-08-16'),
('Rakibul Hasan', 3, 47000, '2021-01-25'),
('Mim Akter', 4, 65000, '2017-10-12'),
('Shakil Ahmed', 5, 33000, '2023-09-05'),
('Rifat Hossain', 6, 58000, '2020-02-19'),
('Tanjila Rahman', 7, 31000, '2022-11-30'),
('Asif Mahmud', 8, 46000, '2021-06-08'),
('Farzana Yasmin', 9, 49000, '2020-12-15'),
('Hasan Mahmud', 10, 54000, '2018-05-27'),
('Abdullah Al Mamun', 1, 36000, '2024-01-10'),
('Nabila Sultana', 2, 43000, '2023-04-17'),
('Shuvo Das', 3, 51000, '2019-07-21'),
('Anika Islam', 4, 70000, '2016-03-14'),
('Mahmudul Hasan', 5, 34000, '2024-02-05'),
('Sabbir Ahmed', 6, 62000, '2018-09-11'),
('Rumana Akter', 7, 35000, '2023-06-22'),
('Jubayer Hossain', 8, 48000, '2020-10-03'),
('Priya Das', 9, 53000, '2019-12-19'),
('Aminul Islam', 10, 56000, '2017-04-08');
    


-- 1. inner join to retrieve employee and department information
select * from employees 
inner join departments using(department_id)


-- 2. show department name with avg salary
select department_name, round(avg(salary)) as avg_salary from employees 
inner join departments using(department_id)
group by department_name


-- 3. count employees in each department
select department_name, count(*) as total_employee from employees 
inner join departments using(department_id)
group by department_name


-- 4. find the department name with the highest avg salary
select department_name, round(avg(salary)) as avg_salary from employees 
inner join departments using(department_id)
group by department_name 
order by avg_salary desc limit 1


-- 5. count employees hired each year
select extract(year from hire_date) as year, count(*) as total_hired from employees 
inner join departments using(department_id)
group by extract(year from hire_date)


-- 6. find the highest salary
select max(salary) from employees


-- 7. find which employee gets the highest salary
select * from employees
where salary = (
  select max(salary) from employees
)


-- 8. find employees who earn more than the avg salary
select * from employees 
where salary > (
  select avg(salary) from employees
)


-- 9. name of the employee who gets the highest salary in HR department
select * from employees
where salary = (
  select max(salary) from employees
  where department = 'HR'
)

