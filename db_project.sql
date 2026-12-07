CREATE DATABASE IF NOT EXISTS db_project CHARSET=utf8mb4;
USE db_project;

CREATE TABLE IF NOT EXISTS inventory (
	id_inventory INT PRIMARY KEY AUTO_INCREMENT,
    name_inventory VARCHAR(100) NOT NULL,
    description_inventory TEXT
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS request (
	id_request INT PRIMARY KEY AUTO_INCREMENT,
    date_request DATETIME NOT NULL,
    validity_date_request DATETIME NOT NULL,
    status_request BOOLEAN NOT NULL,
    id_user INT NOT NULL,
    id_company INT NOT NULL
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS company (
	id_company INT PRIMARY KEY AUTO_INCREMENT,
    name_company VARCHAR(100) NOT NULL,
    address_company VARCHAR(255) NOT NULL,
    description_company TEXT,
    id_user INT NOT NULL
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS `quote` (
	id_quote INT PRIMARY KEY AUTO_INCREMENT,
    file_quote VARCHAR(100) NOT NULL UNIQUE,
    date_quote DATETIME NOT NULL,
    validity_date_quote DATETIME NOT NULL,
    status_quote VARCHAR(50) NOT NULL,
    id_request INT NOT NULL
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS city (
	id_city INT PRIMARY KEY AUTO_INCREMENT,
    zip_code_city INT NOT NULL UNIQUE,
    name_city VARCHAR(60) NOT NULL,
    id_country INT NOT NULL
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS country (
	id_country INT PRIMARY KEY AUTO_INCREMENT,
    name_country VARCHAR(60) NOT NULL UNIQUE
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS `user` (
	id_user INT PRIMARY KEY AUTO_INCREMENT,
    login_user VARCHAR(50) NOT NULL UNIQUE,
    password_user VARCHAR(100) NOT NULL,
    lastname_user VARCHAR(50) NOT NULL,
    firstname_user VARCHAR(50) NOT NULL,
    address_user VARCHAR(100) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_city INT NOT NULL,
    id_role INT NOT NULL
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS `role` (
	id_role INT PRIMARY KEY AUTO_INCREMENT,
    name_role VARCHAR(50) NOT NULL UNIQUE
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS request_inventory (
	id_inventory INT NOT NULL,
    id_request INT NOT NULL,
    quantity_request INT NOT NULL,
    PRIMARY KEY(id_inventory, id_request)
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS quote_inventory (
	id_inventory INT NOT NULL,
    id_quote INT NOT NULL,
    quantity_quote INT NOT NULL,
    price_quote DECIMAL(10,2) NOT NULL,
    PRIMARY KEY(id_inventory, id_quote)
)ENGINE=innodb;

CREATE TABLE IF NOT EXISTS company_inventory (
	id_inventory INT NOT NULL,
    id_company INT NOT NULL,
    price_offer DECIMAL(10,2) NOT NULL,
    stock_offer INT NOT NULL,
    PRIMARY KEY(id_inventory, id_company)
)ENGINE=innodb;

ALTER TABLE request_inventory
	ADD CONSTRAINT fk_request_inventory_inventory FOREIGN KEY(id_inventory) REFERENCES inventory(id_inventory) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_request_inventory_request FOREIGN KEY(id_request) REFERENCES request(id_request) ON DELETE CASCADE;

ALTER TABLE quote_inventory
	ADD CONSTRAINT fk_quote_inventory_quote FOREIGN KEY(id_quote) REFERENCES `quote`(id_quote) ON DELETE CASCADE,
    ADD CONSTRAINT fk_quote_inventory_inventory FOREIGN KEY(id_inventory) REFERENCES inventory(id_inventory) ON DELETE RESTRICT;

ALTER TABLE request
	ADD CONSTRAINT fk_request_user FOREIGN KEY(id_user) REFERENCES `user`(id_user) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_request_company FOREIGN KEY(id_company) REFERENCES company(id_company) ON DELETE RESTRICT;

ALTER TABLE company_inventory
	ADD CONSTRAINT fk_company_inventory_company FOREIGN KEY(id_company) REFERENCES company(id_company),
    ADD CONSTRAINT fk_company_inventory_inventory FOREIGN KEY(id_inventory) REFERENCES inventory(id_inventory);

ALTER TABLE company
	ADD CONSTRAINT fk_company_user FOREIGN KEY(id_user) REFERENCES `user`(id_user) ON DELETE RESTRICT;

ALTER TABLE `quote`
    ADD CONSTRAINT fk_quote_request FOREIGN KEY(id_request) REFERENCES request(id_request) ON DELETE RESTRICT;

ALTER TABLE city
	ADD CONSTRAINT fk_city_country FOREIGN KEY(id_country) REFERENCES country(id_country) ON DELETE RESTRICT;

ALTER TABLE `user`
	ADD CONSTRAINT fk_user_role FOREIGN KEY(id_role) REFERENCES `role`(id_role) ON DELETE RESTRICT,
    ADD CONSTRAINT fk_user_city FOREIGN KEY(id_city) REFERENCES city(id_city) ON DELETE RESTRICT;

INSERT INTO country(name_country)
	VALUES('France'),
    ('Belgique'),
    ('Espagne'),
    ('Portugal'),
    ('Allemagne'),
    ('Suisse'),
    ('Italie'),
    ('Pays-bas'),
    ('Grande Bretagne'),
    ('Luxembourg'),
    ('Autriche'),
    ('Andorre'),
    ('Monaco');

INSERT INTO `role`(name_role)
	VALUES('Administrator'),
    ('Moderator'),
    ('Customer'),
    ('Supplier');