


create table employees (
  employee_id serial primary key,
  employee_name varchar(50),
  department_id int references departments (department_id),
  salary decimal(10,2),
  hire_date date
)

create table departments (
  department_id serial primary key,
  department_name varchar(50)
)


create table employees (
  id serial primary key,
  name varchar(50),
  department varchar(50),
  salary int
)


insert into employees (name, department, salary)
values 
  ('Rahim', 'IT', 50000),
  ('Karim', 'HR', 40000),
  ('Selim', 'IT', 60000),
  ('Jamal', 'Finance', 45000),
  ('Kamal', 'HR', 35000);






