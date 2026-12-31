SELECT DISTINCT mem1.firstname as firstname, mem1.surname as surname
    FROM cd.members mem1
    INNER JOIN cd.members mem2 ON mem1.memid = mem2.recommendedby
    ORDER BY mem1.surname;
    