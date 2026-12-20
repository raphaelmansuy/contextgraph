MERGE (c:Customer {id: 'C-7'})
SET c.name = 'Northstar'
MERGE (r:Renewal {id: 'R-42'})
SET r.requestedPct = 15
MERGE (p:Policy {id: 'P-3'})
SET p.limitPct = 10
MERGE (c)-[:HAS_RENEWAL]->(r)
MERGE (r)-[:USES_POLICY]->(p)
RETURN c, r, p;
