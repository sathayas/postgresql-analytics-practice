-- Delete the existing record for spa, if exists
DELETE FROM cd.facilities
    WHERE facid=9;
-- Query to add multiple records
INSERT INTO cd.facilities (facid, name, membercost, guestcost, initialoutlay, monthlymaintenance)
VALUES
    (9, 'Spa', 20, 30, 100000, 800),
    (10, 'Squash Court 2', 3.5, 17.5, 5000, 80);
SELECT * FROM cd.facilities;
