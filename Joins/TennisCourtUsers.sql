SELECT DISTINCT CONCAT_WS(' ', mem.firstname, mem.surname) AS member, bf.facility AS facility
    FROM cd.members mem
    INNER JOIN (SELECT bkg.memid as memid, fac.name as facility
                    FROM cd.bookings bkg
                    INNER JOIN cd.facilities fac ON bkg.facid = fac.facid
                    WHERE fac.name LIKE 'Tennis Court%') bf 
            ON mem.memid = bf.memid
    ORDER BY member, facility;
