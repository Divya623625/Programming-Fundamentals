USE COMPANY;

CREATE TABLE customers(
customer_id INT primary key,
name VARCHAR(50),
city VARCHAR(50)
);

INSERT into customers VALUES
(1, 'Alice', 'Mumbai'),
(2, 'Bob', 'Delhi'),
(3, 'Charlie', 'Bangalore'),
(4, 'David', 'Mumbai');

CREATE TABLE orders (
order_id INT primary key,
customer_id INT,
amount int
);

INSERT INTO orders VALUES
(101, 1, 500),
(102, 1, 900),
(103, 2, 300),
(104, 5, 700);

select * from customers;
select * from orders;

-- inner join
select c.customer_id, o.order_id, c.name
from customers c
INNER JOIN orders o
on c.customer_id = o.customer_id;

-- left join
select *
from customers c
LEFT JOIN orders o
on c.customer_id = o.customer_id;

-- right join
select *
from customers c
RIGHT JOIN orders o
on c.customer_id = o.customer_id;

-- outer join
select *
from customers c
LEFT JOIN orders o
on c.customer_id = o.customer_id
UNION
select *
from customers c
RIGHT JOIN orders o
on c.customer_id = o.customer_id;

-- Cross join
SELECT * 
FROM customers
CROSS JOIN orders;

-- self join
SELECT * 
from customers as A
join customers as B
ON A.customer_id = B.customer_id;

-- left exclusive join
SELECT *
FROM customers as A
LEFT JOIN orders as B
ON A.customer_id = B.customer_id
WHERE B.customer_id IS NULL;

-- right exclusive join
SELECT *
FROM customers as A
RIGHT JOIN orders as B
ON A.customer_id = B.customer_id
WHERE A.customer_id IS NULL;

-- sub queries
select * 
from orders
where amount > (
	select avg(amount)
    from orders
);

select name, 
( select count(*)
from orders o
where o.customer_id = c.customer_id
) as order_count
from customers c;

select 
	summary.customer_id,
	summary.avg_amount
from
( 
	select
		customer_id, 
        avg(amount) as avg_amount
	from orders
	group by customer_id
) as summary;

-- view
create view view1 as
select customer_id, name FROM customers;

select * from view1 where name = "Alice";

CREATE VIEW view2 as
select c.customer_id, c.name, o.order_id
from customers c
inner join orders o
on c.customer_id = o.customer_id;
select * from view2;

drop view view1;

use prime;
create table account (
	account_id INT primary key,
    name varchar(50),
    balance decimal(10, 2),
    branch varchar(50)
);

insert into account values
(1, "Adam", 500.00, "Mumbai"),
(2, "Bob", 300.00, "Delhi"),
(3, "Charlie", 700.00, "Bangalore"),
(4, "David", 1000.00, "Noida");

select * from account;

create index idx_branch ON account(branch);

show index from account;

select * 
from account
where branch = "Mumbai";

create index idx2 on account(branch, balance);

drop index idx2 on account;

DROP PROCEDURE IF EXISTS
check_balance;

DELIMITER $$
create procedure check_balance(IN p_acc_id INT)
BEGIN
	SELECT balance
    FROM account
    WHERE account_id = p_acc_id;
END $$
DELIMITER ;

DESC account;

CALL check_balance(1);
CALL check_balance(2);

delimiter $$

DROP PROCEDURE IF EXISTS
check_balance;

DELIMITER $$
create procedure check_balance(IN p_acc_id INT, OUT bal DECIMAL(10, 2))
BEGIN
	SELECT balance INTO bal
    FROM account
    WHERE account_id = p_acc_id;
END $$
DELIMITER ;

CALL check_balance(1, @balance);
SELECT @balance
