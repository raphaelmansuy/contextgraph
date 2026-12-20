# June 2026. Dates are day numbers for this exercise.
# Each event has an effective day and a recorded day.
events = [
    (10, 10, "D-8", "approved"),
    (18, 22, "C-9", "withdrawn"),
]

def replay(effective, known, renewal="R-42", allowed=True):
    if not allowed:
        return "STOP"
    if renewal != "R-42" or not 10 <= effective <= 30:
        return "REVIEW"
    visible = [e for e in events
               if e[0] <= effective and e[1] <= known]
    if not visible:
        return "REVIEW"
    latest = max(e[0] for e in visible)
    states = {e[3] for e in visible if e[0] == latest}
    return "DRAFT" if states == {"approved"} else "REVIEW"

assert replay(20, 20) == "DRAFT"
assert replay(20, 22) == "REVIEW"
assert replay(17, 22) == "DRAFT"
assert replay(18, 22) == "REVIEW"
assert replay(20, 20, "R-43") == "REVIEW"
assert replay(20, 20, allowed=False) == "STOP"
print("6 checks passed")
