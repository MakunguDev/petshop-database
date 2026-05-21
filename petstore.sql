-- Create Species table
CREATE TABLE Species (
speciesID INT NOT NULL AUTO_INCREMENT,
scientificName VARCHAR(80) NOT NULL,
animalType ENUM('reptile', 'mammal', 'bird', 'fish') NOT NULL,
dietaryRequirements ENUM('carnivore', 'omnivore', 'herbivore') NOT NULL,
PRIMARY KEY (speciesID)
);
-- Insert data into Species table
INSERT INTO Species (scientificName, animalType, dietaryRequirements)
VALUES
('Felis domesticus','mammal','carnivore'),
('Canis familiaris','mammal','carnivore'),
('Pseudorabdion mcnamarae','reptile','carnivore'),
('Psittacara holochlorus','bird','herbivore'),
('Pygocentrus nattereri','fish','carnivore');
-- Create Animals table
CREATE TABLE Animals (
animalID INT NOT NULL AUTO_INCREMENT,
speciesID INT NOT NULL,
animalName VARCHAR(80) NOT NULL,
adoptionStatus ENUM('available', 'adopted') NOT NULL,
PRIMARY KEY (animalID),
FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
);
-- Insert data into Animals table
INSERT INTO Animals (speciesID, animalName, adoptionStatus)
VALUES
(1, 'Roberto', 'adopted'),
(2, 'Sir Steaksalot', 'adopted'),
(3, 'Seatbelt', 'available'),
(4, 'Chirpsy', 'available'),
(5, 'Fluffy', 'available');
-- Create Customers table
CREATE TABLE Customers (
customerID INT NOT NULL AUTO_INCREMENT,
customerName VARCHAR(80) NOT NULL,
phoneNumber VARCHAR(12) NOT NULL,
PRIMARY KEY (customerID)
);
-- Insert data into Customers table
INSERT INTO Customers (customerName, phoneNumber)
VALUES
('Mia Gerber', '0982327466'),
('Libby Glen', '0956764433'),
('Costa Harwick', '0278986522');
-- Create Products table
CREATE TABLE Products (
productID INT NOT NULL AUTO_INCREMENT,
productType ENUM('food', 'accessories', 'medicine') NOT NULL,
productDescription VARCHAR(120) NOT NULL,
price DECIMAL(10, 2) NOT NULL,
PRIMARY KEY (productID)
);
-- Insert data into Products table
INSERT INTO Products (productType, productDescription, price)
VALUES
('accessories', 'fluffy ball', 12.94),
('food', 'Kitty Kibble', 90.00),
('food', 'Fish Flakes', 30.00),
('medicine', 'Sniffle Eliminator', 120.00),
('accessories', 'fake plants', 23.34);
-- Create Transactions table
CREATE TABLE Transactions (
transactionID INT NOT NULL AUTO_INCREMENT,
customerID INT NOT NULL,
animalID INT DEFAULT NULL,
productID INT DEFAULT NULL,
purchaseDate DATETIME NOT NULL,
PRIMARY KEY (transactionID),
FOREIGN KEY (customerID) REFERENCES Customers(customerID),
FOREIGN KEY (animalID) REFERENCES Animals(animalID),
FOREIGN KEY (productID) REFERENCES Products(productID)
);
-- Insert data into Transactions table
INSERT INTO Transactions (customerID, productID, purchaseDate)
VALUES
(1, 1, '2023-12-12'),
(1, 2, '2024-12-12'),
(2, 3, '2023-12-12'),
(3, 4, '2023-06-06'),
(3, 2, '2024-01-01'),
(3, 1, '2024-02-02');
-- Insert data into Transactions table with animals
INSERT INTO Transactions (customerID, animalID, purchaseDate)
VALUES
(2, 1, '2022-11-11'),
(3, 2, '2023-01-01');

-- An incorrect JOIN order was used in the original code snippet. 
SELECT c.customerName, a.animalName 
FROM Customers c
INNER JOIN Transactions  t
ON t.customerID = c.customerID 
INNER JOIN Animals a 
ON a.animalID = t.animalID;

-- An incorrect INNER JOIN was used. The COUNT(p.price) was incorrectly used for calculating the total amount in the original code snippet. 
SELECT p.productType, SUM(p.price) AS totalAmountPurchased 
FROM Products  p 
INNER JOIN Transactions t
ON t.productID = p.productID 
GROUP BY p.productType;

-- In the original code, speciesID was classified in the INSERT statement for the Species table and it should not be manually provided since it is an AUTO_INCREMENT. The second INSERT code for Animals uses default for speciesID.
INSERT INTO Species (scientificName, animalType, dietaryRequirements) 
VALUES ('Carassius auratus', 'fish', 'omnivore'); 

INSERT INTO Animals (speciesID, animalName, adoptionStatus) 
VALUES (LAST_INSERT_ID(), 'Goldie', 'available');

-- In the original code, there are two errors. The first one is that the delete syntax'DELETE FROM Customers AND Transactions" is invalid and the "WHERE 'Mia' IN CustomerName is an incorrect syntax.
DELETE FROM Transactions 
WHERE customerID IN (
  SELECT customerID 
  FROM Customers 
  WHERE customerName LIKE '%Mia%'
);

DELETE FROM Customers 
WHERE customerName LIKE '%Mia%';
