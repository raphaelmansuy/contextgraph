MATCH (r:Renewal {id: 'R-42'})-[:USES_POLICY]->(p:Policy {id: 'P-3'})
MERGE (m:Employee {id: 'E-2'})
SET m.name = 'Maya Chen'
MERGE (i:Incident {id: 'INC-7'})
SET i.summary = 'Service outage'
MERGE (d:Decision {id: 'D-8'})
SET d.status = 'approved', d.pct = 15,
    d.validFrom = date('2026-06-10'),
    d.validThrough = date('2026-06-30')
MERGE (m)-[:MADE]->(d)
MERGE (d)-[:FOR]->(r)
MERGE (d)-[:UNDER]->(p)
MERGE (d)-[:BECAUSE_OF]->(i)
RETURN m, d, r, p, i;
