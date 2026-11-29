CREATE DATABASE student_task_manager;

USE student_task_manager;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    gender VARCHAR(20),
    mobile_number VARCHAR(50),
    email VARCHAR(50),
    course_name VARCHAR(100),
    admission_date DATE
);

INSERT INTO students (
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES (
    'Rahul',
    'Patil',
    'Male',
    '9877775645',
    'rahul@test.com',
    'Python',
    CURDATE()
);
INSERT INTO students (
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES (
    'Aviraj',
    'mane',
    'Male',
    '9977775645',
    'aviraj@test.com',
    'Python',
    CURDATE()
);
INSERT INTO students (
    first_name,
    last_name,
    gender,
    mobile_number,
    email,
    course_name,
    admission_date
)
VALUES (
    'Vaishnavi',
    'sahol',
    'Female',
    '8877775645',
    'vai@test.com',
    'java',
    CURDATE()
);


SELECT * FROM students;

USE student_task_manager;
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    attendance_date DATE,
    attendance_status VARCHAR(20),
    remarks TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
);
show tables;
SELECT * FROM attendance;
USE student_task_manager;
create table tasks
(
	task_id int auto_increment primary key,
    task_name varchar(100) not null,
    due_date date,
    maximum_marks int not null default 100,
    task_description text
);

show tables;

describe tasks;

USE student_task_manager;

CREATE TABLE student_tasks
(
    student_task_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    task_id INT,
    marks_obtained INT,
    submission_date DATE,
    submission_status VARCHAR(50),
    remarks TEXT,
    FOREIGN KEY (student_id)
    REFERENCES students(student_id),
    FOREIGN KEY (task_id)
    REFERENCES tasks(task_id)
);

describe student_tasks;



USE student_task_manager;
create table users
(
	user_id INT PRIMARY KEY auto_increment,
    username VARCHAR(100),
    password VARCHAR(100),
    full_name VARCHAR(200)
);

INSERT INTO users (
    username,
    password,
    full_name
)
VALUES (
    'user',
    'user123',
    'user'
);

show tables;

select * from users;
