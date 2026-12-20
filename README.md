# Knowledge graphs for enterprise AI

**[Read the interactive guide](https://raphaelmansuy.github.io/contextgraph/)** · [Download the companion PowerPoint](https://raphaelmansuy.github.io/contextgraph/Knowledge-Graphs-for-Enterprise-AI.pptx) (23 slides) · [Browse the code](examples/)

**Can a sales rep offer 15% off when the policy says 10%?** A search finds the policy. To answer for this customer, an AI assistant also needs to find the approval, check which renewal it covers and confirm that it still applies.

[![Open the guide. A customer connects to a renewal, a policy, a decision and the employee who made it.](assets/guide.png)](https://raphaelmansuy.github.io/contextgraph/)

Follow one fictional customer, Northstar, from the first request to a decision a reviewer can check. The guide takes about **40 minutes**. All the diagrams, experiments and quiz questions work in your browser without an account, database or API key.

## How two agents use the same policy

[![A chat assistant and a graph application consult one approved reference.](assets/shared-context.webp)](https://raphaelmansuy.github.io/contextgraph/#unity)

[Chapter 9](https://raphaelmansuy.github.io/contextgraph/#unity) follows a renewal through **Databricks Unity Ontology**. See how OntoRank weighs sources, how an agent reads a pricing Page over MCP and why it still needs to check the approval register. The [Latent Space interview](https://latent.space/p/databricks-unity-ontology/) inspired this chapter. The guide links to the product documentation and distinguishes the managed service from the open-source prototype.

## Try three experiments

1. **[Break a link](https://raphaelmansuy.github.io/contextgraph/#retrievaltest).** Choose **Follow verified links**, then clear **Keep the D-8 → INC-7 link**. Every record the assistant found is still relevant, but it missed the incident that explains the exception. In this example, precision stays at 100% while recall falls to 75%.
2. **[Replay the decision](https://raphaelmansuy.github.io/contextgraph/#audit).** Keep the decision date at June 20. Change the cutoff for new records from June 20 to June 22. A correction arrived on the 22nd saying the approval had ended on the 18th. See why the same request now needs a reviewer.
3. **[Change the caller’s access](https://raphaelmansuy.github.io/contextgraph/#unitylab).** Switch assistants, then select **Policy only**. Both assistants know the 10% rule. Without access to approvals, neither can verify an exception. Restore access and switch to R-43 to see why the original approval cannot transfer.

## Choose a chapter

| Chapter | Question it answers |
| --- | --- |
| 01 · [Knowledge graphs](https://raphaelmansuy.github.io/contextgraph/#knowledge) | How do we connect a customer, a renewal and a policy? |
| 02 · [Ontologies](https://raphaelmansuy.github.io/contextgraph/#ontology) | How do teams agree on what “requested” and “approved” mean? |
| 03 · [Neo4j and Cypher](https://raphaelmansuy.github.io/contextgraph/#neo4j) | How do we store the facts and calculate the gap? |
| 04 · [Context graphs](https://raphaelmansuy.github.io/contextgraph/#context) | Who approved the exception, why, and for how long? |
| 05 · [Vector search, RAG and GraphRAG](https://raphaelmansuy.github.io/contextgraph/#retrieval) | When is similar text enough, and when should we follow links? |
| 06 · [AI agents](https://raphaelmansuy.github.io/contextgraph/#enterprise) | What can the assistant draft, and when should it ask for help? |
| 07 · [GraphRAG workshop](https://raphaelmansuy.github.io/contextgraph/#workshop) | How do we trace a wrong answer back to missing evidence? |
| 08 · [Business cases](https://raphaelmansuy.github.io/contextgraph/#cases) | How have LinkedIn, Arhasi and Blitzy used graphs in their work? |
| 09 · [Databricks Unity Ontology](https://raphaelmansuy.github.io/contextgraph/#unity) | What should two agents agree on, and when should their answers differ? |

Finish with the [ten-question quiz](https://raphaelmansuy.github.io/contextgraph/#review) or explore the [reading list](https://raphaelmansuy.github.io/contextgraph/#resources), including *GraphRAG: The Definitive Guide* and *Agentic GraphRAG*. The December 2026 edition distinguishes research findings from vendor reports and fictional exercises.

## Run the examples

Clone the repository, then open `index.html` in a browser to read offline. Keep the PowerPoint beside it so the slide download works locally.

```sh
git clone https://github.com/raphaelmansuy/contextgraph.git
cd contextgraph
python3 examples/rank.py
python3 examples/replay.py
python3 examples/scope.py
```

All three scripts use only the Python standard library. [rank.py](examples/rank.py) uses two hand-picked numbers per record to explain similarity. The policy ranks first with a score of `0.98`. [replay.py](examples/replay.py) checks dates, permissions and renewal IDs. Expect `6 checks passed`. [scope.py](examples/scope.py) tests which approvals apply to an offer. Expect `6 scope checks passed`.

### Optional Neo4j lab

Open an **empty practice database** in [Neo4j Desktop](https://neo4j.com/download/). Run these files in order in the query editor. Steps 1, 3 and 5 write sample data and can change records with matching IDs.

| Step | Cypher file | What to look for |
| --- | --- | --- |
| 1 | [seed.cypher](examples/seed.cypher) | Northstar, renewal R-42 and policy P-3 |
| 2 | [read.cypher](examples/read.cypher) | A gap of five percentage points |
| 3 | [trace.cypher](examples/trace.cypher) | Maya Chen’s approval D-8 and the outage INC-7 |
| 4 | [evidence.cypher](examples/evidence.cypher) | The approval that applies on June 20 |
| 5 | [passages.cypher](examples/passages.cypher) | Two adjacent passages from the pricing handbook |
| 6 | [expand.cypher](examples/expand.cypher) | Both passages and the approval, starting from a single search result |

After step 4, [context.py](examples/context.py) can turn the query result into JSON for a language model. It makes no model call. Set `NEO4J_URI`, `NEO4J_USER` and `NEO4J_PASSWORD` in your environment for the practice database named `neo4j`. From the repository root, run the following in a Python virtual environment.

```sh
python3 -m pip install neo4j
cd examples
python3 context.py
```

The database exercise uses the original approval. The late correction belongs to the separate replay exercise. The Cypher examples were tested on Neo4j Community 5.26.12.

## How the site works

GitHub Pages serves [index.html](index.html) directly from the root of `main`. The page includes its own styles, fonts, diagrams and scripts. There is no build step. If you change a code sample, update its counterpart in [examples](examples/) so readers get the same code from both places.
