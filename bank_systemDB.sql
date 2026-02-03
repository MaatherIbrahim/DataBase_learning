CREATE DATABASE bank_system;
CREATE TABLE customers (
    customer_id  SERIAL PRIMARY KEY,
    full_name    VARCHAR(100) NOT NULL,
    birth_date  DATE CHECK (birth_date <= CURRENT_DATE),
    address      TEXT NOT NULL,
    phone_no     VARCHAR(20)
);
CREATE TABLE accounts (
     account_num SERIAL PRIMARY KEY,
     customer_id INT NOT NULL REFERENCES customers(customer_id),
     balance NUMERIC(12,2),
     account_type VARCHAR(30),
     creation_date DATE DEFAULT CURRENT_DATE
 );
 
 CREATE TABLE branches (
      branch_id SERIAL PRIMARY KEY,
      address TEXT NOT NULL,
      phoneNO VARCHAR(20)
);


CREATE TABLE employees (
      employee_id SERIAL PRIMARY KEY,
      branch_id INT NOT NULL REFERENCES branches(branch_id),
      employee_name VARCHAR(50),
      employee_position VARCHAR(20)
);

 
CREATE TABLE loans (
     loan_id SERIAL PRIMARY KEY,
     customer_id INT NOT NULL REFERENCES customers(customer_id),
     issue_date DATE DEFAULT CURRENT_DATE,
     amount NUMERIC(12,2) CHECK (amount >= 1),
     loan_type VARCHAR(30),
     employee_id INT NOT NULL REFERENCES employees(employee_id) 
);

CREATE TABLE transactions (
      transaction_id  SERIAL PRIMARY KEY,
      transaction_date DATE DEFAULT CURRENT_DATE,
      transaction_amount NUMERIC(12,2) CHECK (transaction_amount >= 1),
      transaction_type VARCHAR(30),
      account_num INT NOT NULL REFERENCES accounts(account_num)
      
);

CREATE TABLE assists (
       employee_id int not null,
       customer_id int not null,
       action_type varchar(50),
       primary key (employee_id,customer_id),
       foreign key (employee_id)
       references employees(employee_id),
       foreign key (customer_id)
       references customers(customer_id)
);

INSERT INTO branches (address, phoneNO) VALUES
('Main Street Branch', '96891234567'),
('Seeb Branch', '96892345678'),
('Muscat Central Branch', '96893456789');


INSERT INTO customers (full_name, birth_date, address, phone_no) VALUES
('Ali Hassan', '1995-04-12', 'Seeb, Muscat', '96890000001'),
('Sara Ahmed', '1998-09-25', 'Bawshar, Muscat', '96890000002'),
('Mohammed Salim', '1988-01-15', 'Al Khoud, Muscat', '96890000003');

INSERT INTO employees (branch_id, employee_name, employee_position) VALUES
(1, 'Khalid Al Rashdi', 'Manager'),
(2, 'Aisha Al Balushi', 'Loan Officer'),
(3, 'Hamad Al Harthy', 'Teller');

INSERT INTO accounts (customer_id, balance, account_type) VALUES
(1, 5000.00, 'Savings'),
(2, 1200.50, 'Checking'),
(3, 25000.00, 'Savings');

INSERT INTO loans (customer_id, employee_id, issue_date, amount, loan_type) VALUES
(1, 2, '2024-06-01', 10000.00, 'Personal'),
(2, 1, '2024-07-15', 50000.00, 'Home'),
(3, 2, '2024-08-10', 15000.00, 'Car');

INSERT INTO transactions (account_num, transaction_date, transaction_amount, transaction_type) VALUES
(1, CURRENT_DATE, 500.00, 'Deposit'),
(1, CURRENT_DATE, 200.00, 'Withdrawal'),
(2, CURRENT_DATE, 1000.00, 'Deposit'),
(3, CURRENT_DATE, 5000.00, 'Deposit');

INSERT INTO assists (employee_id, customer_id, action_type) VALUES
(1, 1, 'Account Opening'),
(2, 2, 'Loan Processing'),
(3, 3, 'Customer Support'),
(2, 1, 'Loan Inquiry');

ALTER TABLE transactions
ADD CONSTRAINT unique_tx
UNIQUE (account_num, transaction_date, transaction_amount, transaction_type);

ALTER TABLE customers
ADD CONSTRAINT unique_customer_identity UNIQUE (full_name, birth_date);

ALTER TABLE branches
ADD CONSTRAINT unique_branch_address UNIQUE (address);

ALTER TABLE employees
ADD CONSTRAINT unique_employee UNIQUE (branch_id, employee_name);

select employees.employee_name , accounts.account_type from employees , accounts

select * from transactions join assists on transactions.account_num = assists.customer_id



create database company;
