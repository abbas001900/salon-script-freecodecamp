SET client_encoding = 'UTF8';
SET timezone = 'UTC';

DROP DATABASE IF EXISTS salon;
CREATE DATABASE salon OWNER freecodecamp;
\c salon

-- Creation de la table customers
CREATE TABLE customers(
  customer_id SERIAL PRIMARY KEY,
  phone VARCHAR(50) UNIQUE NOT NULL,
  name VARCHAR(50) NOT NULL
);

-- Creation de la table appointments
CREATE TABLE appointments(
  appointment_id SERIAL PRIMARY KEY,
  service_id INT NOT NULL,
  customer_id INT NOT NULL,
  time VARCHAR(50) NOT NULL
);

-- Creation de la table services
CREATE TABLE services(
  service_id SERIAL PRIMARY KEY,
  name VARCHAR(50) NOT NULL
);

-- Ajout des 2 cles etrangeres service_id et customer_id dans appointments
ALTER TABLE appointments ADD CONSTRAINT appointments_services_fk FOREIGN KEY (service_id) REFERENCES services(service_id);
ALTER TABLE appointments ADD CONSTRAINT appointments_customers_fk FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

-- Ajout des services disponibles minimum 3
INSERT INTO services (name) VALUES ('manicure'),('pedicure'),('soin du visage'),('coiffure');