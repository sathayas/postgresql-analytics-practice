SELECT DISTINCT CONCAT_WS(' ', mem.firstname, mem.surname) AS member, fac.name as facility
    FROM cd.members mem
        INNER JOIN cd.bookings bkg ON mem.memid=bkg.memid
        INNER JOIN cd.facilities fac ON bkg.facid=fac.facid
    WHERE fac.name LIKE 'Tennis Court%'
    ORDER BY member, facility;
