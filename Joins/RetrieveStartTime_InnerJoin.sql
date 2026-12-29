SELECT bks.starttime
    FROM cd.bookings bks
    INNER JOIN cd.members mem
        ON bks.memid = mem.memid
    WHERE mem.firstname = 'David' AND mem.surname = 'Farrell'
;
