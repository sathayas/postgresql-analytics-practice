-- Delete the existing records for spa & squash courst 2 if exist
DELETE FROM cd.facilities
    WHERE facid IN (9, 10);
-- Inserting without ID
INSERT INTO cd.facilities (facid, name, membercost, guestcost, initialoutlay, monthlymaintenance)
VALUES (
        (SELECT MAX(facid)+1 FROM cd.facilities),
        'Spa', 20, 30, 100000, 800);
SELECT * FROM cd.facilities;

