SELECT surname
    FROM (
        SELECT surname FROM cd.members
        UNION
        SELECT name FROM cd.facilities
    ) ;
    