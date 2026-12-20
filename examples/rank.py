from math import hypot

# Two hand-picked numbers per text: pricing, service.
notes = {
    "P-3": (1, 0),
    "D-8": (0.7, 0.7),
    "INC-7": (0, 1),
}
query = (1, 0.2)  # Try (0.2, 1) or (0.8, 0.8).

def cosine(a, b):
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (hypot(*a) * hypot(*b))

scores = [(cosine(query, v), key) for key, v in notes.items()]
for score, key in sorted(scores, reverse=True):
    print(key, f"{score:.2f}")
