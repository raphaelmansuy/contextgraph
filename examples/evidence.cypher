WITH date('2026-06-20') AS day
MATCH (c:Customer {id: 'C-7'})-[:HAS_RENEWAL]->(r:Renewal {id: 'R-42'})
MATCH (r)-[:USES_POLICY]->(p:Policy)
OPTIONAL MATCH (m:Employee)-[:MADE]->(d:Decision)-[:FOR]->(r),
               (d)-[:UNDER]->(p), (d)-[:BECAUSE_OF]->(i:Incident)
WHERE d.status = 'approved' AND d.pct = r.requestedPct
  AND d.validFrom <= day AND day <= d.validThrough
RETURN toString(day) AS asOf, c.name AS customer,
       r.id AS renewal, r.requestedPct AS asked,
       p.id AS policy, p.limitPct AS standard, d.id AS approval,
       m.name AS approver, i.id AS incident, i.summary AS reason,
       toString(d.validThrough) AS expires;
