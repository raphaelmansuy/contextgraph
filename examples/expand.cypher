WITH 'Pricing-v3-4a' AS hit, date('2026-06-20') AS day
MATCH (doc:Document)-[:HAS_PASSAGE]->(a:Passage {id: hit})
MATCH (a)-[:NEXT]->(b:Passage)<-[:HAS_PASSAGE]-(doc)
MATCH (a)-[:EXPLAINS]->(p:Policy)<-[:EXPLAINS]-(b)
MATCH (:Customer {id: 'C-7'})-[:HAS_RENEWAL]->(r:Renewal {id: 'R-42'})
MATCH (r)-[:USES_POLICY]->(p)
OPTIONAL MATCH (d:Decision)-[:FOR]->(r), (d)-[:UNDER]->(p)
WHERE d.status = 'approved' AND d.pct = r.requestedPct
  AND d.validFrom <= day AND day <= d.validThrough
RETURN doc.id AS source, [a.id, b.id] AS citations,
       [a.text, b.text] AS wording, r.id AS renewal,
       p.id AS policy, collect(DISTINCT d.id) AS candidates;
