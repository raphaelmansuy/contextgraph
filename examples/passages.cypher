MATCH (p:Policy {id: 'P-3'})
MERGE (doc:Document {id: 'Pricing-v3'})
MERGE (a:Passage {id: 'Pricing-v3-4a'})
SET a.text = 'Sales can offer up to 10% on a renewal.'
MERGE (b:Passage {id: 'Pricing-v3-4b'})
SET b.text = 'Above 10%, record a manager exception.'
MERGE (doc)-[:HAS_PASSAGE]->(a)
MERGE (doc)-[:HAS_PASSAGE]->(b)
MERGE (a)-[:NEXT]->(b)
MERGE (a)-[:EXPLAINS]->(p)
MERGE (b)-[:EXPLAINS]->(p)
RETURN doc.id AS source, a.id AS first, b.id AS nextId;
