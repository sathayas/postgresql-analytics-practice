SELECT DISTINCT CONCAT_WS(' ', mem.firstname, mem.surname) AS member,
        (SELECT DISTINCT CONCAT_WS(' ', rec.firstname, rec.surname) AS recommender
                    FROM cd.members rec
                    WHERE rec.memid=mem.recommendedby)
    FROM cd.members mem
    ORDER BY member;
    