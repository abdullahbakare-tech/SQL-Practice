-- write your queries here--
--1 Join the two tables so that every column and record appears, regardless of if there is not an owner_id. Your output should look like this:
SELECT * 
FROM owners o
FULL OUTER JOIN vehicles v
ON o.id = v.owner_id;