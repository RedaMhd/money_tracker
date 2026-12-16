-- show DATABASES;
drop DATABASE if EXISTS money_tracker;

CREATE DATABASE IF NOT EXISTS money_tracker;

USE money_tracker;

CREATE table if not EXISTS categories(
    id int PRIMARY key auto_increment,
    nom CHAR(255) UNIQUE NOT NULL,
    description varchar(200)
);

CREATE table if not EXISTS transactions(
    id int PRIMARY key auto_increment,
    amount int not null,
    description varchar(200),
    type enum('income', 'expense') NOT NULL,
    transaction_date timestamp not null DEFAULT CURRENT_TIMESTAMP,
    category_id INT NOT NULL ,
    CONSTRAINT fk_category_id 
    FOREIGN KEY (category_id)
    REFERENCES categories(id)
);
