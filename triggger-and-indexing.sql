



create table employee_logs (
  id serial primary key,
  emp_name varchar(50),
  action varchar(25),
  action_time timestamp default now()
)


  

create function emp_deletion_logs()
returns trigger
language plpgsql
as 
$$
  begin
    insert into employee_logs (emp_name, action) values (old.name, 'delete');
    return old;
  end;
$$;


create trigger save_deleted_emp_logs
after delete
on employees
for each row
execute function emp_deletion_logs()


select delete_emp_id(4)




-- --------------- Indexing --------------