-- write your queries here--
--1 Join the two tables so that every column and record appears, regardless of if there is not an owner_id. Your output should look like this:
SELECT * 
FROM owners o
FULL OUTER JOIN vehicles v
ON o.id = v.owner_id;

--2 Count the numbers of cars for each owner. Display the owners first_name, last_name, and count of vehicles. The first_name
-- should be ordered in ascending order. Your output should look like this:

SELECT first_name, last_name, COUNT(v.id) AS vehicles_count
FROM owners o
FULL OUTER JOIN vehicles v
ON o.id = v.owner_id
GROUP BY o.id, o.first_name, o.last_name
ORDER BY o.first_name ASC;

--3 Count the number of cars for each owner and display the average price for each of the cars as integers. Display the owners
-- first_name, last_name, average price and count of vehicles. The first_name should be ordered in descending order. Only display result
-- display result with more than one vehicle and an average price greater than 10000.

SELECT first_name, last_name, ROUND(AVG(price)) AS average_price, COUNT(vehicles.id) AS count
FROM owners
JOIN vehicles
ON owners.id = vehicles.owner_id
GROUP BY owners.id, owners.first_name, owners.last_name
HAVING COUNT(vehicles.id) > 1 AND ROUND(AVG(vehicles.price)) > 10000
ORDER BY owners.first_name DESC;