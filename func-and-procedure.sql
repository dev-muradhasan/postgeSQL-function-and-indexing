
create function emp_count()
returns int
language sql
as 
$$
  select count(*) from employees
$$

select emp_count()


  
-- delete 
create function delete_emp_id(emp_id int)
returns void
language sql
as 
$$
  delete from employees where id = emp_id
$$

select delete_emp_id(5)



-- procedure
create procedure delete_emp_by_id(emp_id int)
language plpgsql
as
$$
  begin
   delete from employees where id = emp_id;
  end;
$$

call delete_emp_by_id(4)


-- increase salary of those employees who gets less then their department's average salary
create procedure increase_salary(department_name varchar(50))
language plpgsql
as 
$$
  declare
  avg_salary int;
  begin
    select avg(salary) into avg_salary from employees
    where department = department_name;

    update employees set salary = salary * 1.1
    where department = department_name and salary < avg_salary;
  end;
$$

call increase_salary('IT')

