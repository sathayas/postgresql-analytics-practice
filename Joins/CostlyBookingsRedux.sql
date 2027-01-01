SELECT member, facility, cost
    FROM (SELECT CONCAT_WS(' ', mem.firstname, mem.surname) AS member, 
                    fac.name AS facility,
                CASE
                    WHEN mem.memid = 0 THEN fac.guestcost*bkg.slots
                    ELSE fac.membercost*bkg.slots
                END AS cost
            FROM cd.members mem
            INNER JOIN cd.bookings bkg ON mem.memid = bkg.memid
            INNER JOIN cd.facilities fac ON bkg.facid = fac.facid
            WHERE bkg.starttime::DATE = '2012-09-14'
            )
    WHERE cost>30
    ORDER BY cost DESC;
