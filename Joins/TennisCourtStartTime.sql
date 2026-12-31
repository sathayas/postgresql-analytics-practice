SELECT bkg.starttime AS start, fac.name AS name
    FROM cd.bookings bkg
    INNER JOIN cd.facilities fac ON fac.facid = bkg.facid
    WHERE fac.name LIKE 'Tennis Court%' AND bkg.starttime::date = '2012-09-21'
    ORDER BY bkg.starttime;
