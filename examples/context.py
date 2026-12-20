import json
import os
from pathlib import Path
from neo4j import GraphDatabase

query = Path("evidence.cypher").read_text(encoding="utf-8")
auth = (os.environ["NEO4J_USER"], os.environ["NEO4J_PASSWORD"])
with GraphDatabase.driver(os.environ["NEO4J_URI"], auth=auth) as db:
    rows, _, _ = db.execute_query(query, database_="neo4j", routing_="r")

if len(rows) != 1 or any(v is None for v in rows[0].values()):
    print("Ask a reviewer. No single complete approval matches.")
else:
    facts = rows[0].data()
    print(json.dumps({
        "task": "Explain the exception. Cite policy, decision and incident IDs.",
        "question": "Can Northstar get 15% on R-42?",
        "evidence": facts
    }, indent=2))
