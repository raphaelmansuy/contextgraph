MATCH (c:Customer)-[:HAS_RENEWAL]->(r:Renewal {id: 'R-42'})
MATCH (r)-[:USES_POLICY]->(p:Policy)
RETURN c.name AS customer, r.requestedPct AS asked,
       p.limitPct AS standard,
       r.requestedPct - p.limitPct AS gap;
