SELECT starttime
    FROM cd.bookings
    WHERE memid = (SELECT memid
                        FROM cd.members
                        WHERE CONCAT_WS(' ', firstname, surname) = 'David Farrell')
;
