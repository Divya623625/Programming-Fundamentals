CREATE DATABASE IF NOT EXISTS instagram;
DROP DATABASE IF EXISTS college;
SHOW DATABASES;
USE instagram;
SHOW TABLES;

CREATE TABLE user(
	id int UNIQUE,
    age INT,
    name varchar(10) NOT null,
    email varchar(30) UNIQUE,
    followers INT DEFAULT 0,
    following INT,
    CONSTRAINT age_check CHECK(age >= 13),
    PRIMARY KEY (id)
);

SELECT id, name, age FROM user;

CREATE TABLE post(
	id INT PRIMARY KEY,
    content VARCHAR(100),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user(id)
);

INSERT INTO user
(id, age, name, email, followers, following)
VALUES
(1, 20, "adam", "adam@gmail.com", 123, 145),
(2,	30, "bob", "bob123@gmail.com", 200, 200),
(3, 15, "casey", "casey@gmail.com", 300, 306),
(4, 25, "donald", "donald1@gmail.com", 200, 105);

SELECT * FROM user;
SELECT DISTINCT age FROM user;

INSERT INTO post
(id, content, user_id)
VALUES
(101, "Hello World", 3),
(102, "Bye Bye", 1),
(103, "Hello Delta", 3);

INSERT INTO user
(id, age, name, email, followers, following)
VALUES
(5, 14, "eve", "eve@yahoo.in", 123, 145),
(6, 16, "farah", "farah@gmail.com", 10000, 200);

select id, user_id FROM post WHERE user_id > 1;
select name, age FROM user where age + 5 = 20;
SELECT name, age FROM user WHERE age > 14 AND followers > 200;
SELECT name, age FROM user WHERE age > 14 or followers > 200;
SELECT name, age, followers FROM user WHERE age BETWEEN 15 AND 17;
SELECT name, age, email
FROM user
WHERE age IN(14, 16);

SELECT name, age, email
FROM user
WHERE age NOT IN(14, 16);

SELECT name, age, followers
FROM user
WHERE email in("donald@gmail.com", "bob123@gmail.com", "adam@gmail.com");

SELECT name, age, email
FROM user
WHERE age > 14
Limit 2;

SELECT name, age, followers
FROM user
ORDER BY followers ASC;

SELECT name, age, followers
FROM user
ORDER BY followers DESC;

SELECT max(followers)
FROM user;

SELECT min(followers)
FROM user;

SELECT avg(followers)
FROM user;

SELECT sum(followers)
FROM user;

SELECT count(age)
FROM user
WHERE age = 14;

SELECT age, max(followers)
FROM user
GROUP BY age
HAVING max(followers) > 200
ORDER BY age DESC;

UPDATE user
SET followers = 600
WHERE age = 16;

select * from instauser;
SElect * FROM user;

SET SQL_SAFE_UPDATES = 0;

DELETE FROM user
WHERE age = 14;

ALTER TABLE user
ADD column city VARCHAR(25) DEFAULT "Delhi";

ALTER TABLE user
DROP column city;

TRUNCATE TABLE post;
SELECT * FROM post;
alter TABLE instauser
RENAME to user;

alter table user
change column followers subs int default 0;

alter table user
modify subs INT DEFAULT 5;
    
INSERT INTO user
(id, name, email, following)
values
(7, "gemini", "gemini@yahoo.in", 12);



