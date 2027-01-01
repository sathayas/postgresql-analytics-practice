-- Delete the existing record for spa, if exists
DELETE FROM cd.facilities
    WHERE facid=9;
-- Updating a cell
UPDATE  cd.facilities
    SET initialoutlay=10000
    WHERE facid=1;
SELECT * FROM cd.facilities ORDER BY facid;

