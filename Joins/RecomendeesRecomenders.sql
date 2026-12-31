SELECT mem.firstname AS memfname, mem.surname AS memsname,
       COALESCE(rec.firstname, '') AS recfname, 
       COALESCE(rec.surname, '') AS recsname
    FROM cd.members mem
    LEFT JOIN cd.members rec ON mem.recommendedby = rec.memid
    ORDER BY memsname, memfname;
