# Teaching example. All records are fictional.
# The caller may read P-3 and the requested renewal.
policy = {"id": "P-3", "limit": 10}
decision = {
    "id": "D-8", "renewal": "R-42", "pct": 15,
    "policy": "P-3", "status": "approved",
    "start": 10, "end": 30,  # June 2026
}

def check(renewal, can_read, day=20, pct=15):
    if pct <= policy["limit"]:
        return "STANDARD"
    # In production the data service enforces access.
    visible = [decision] if can_read else []
    matches = [
        d for d in visible
        if d["policy"] == policy["id"]
        and d["renewal"] == renewal
        and d["pct"] == pct
        and d["status"] == "approved"
        and d["start"] <= day <= d["end"]
    ]
    return "DRAFT" if len(matches) == 1 else "REVIEW"

assert check("R-42", True) == "DRAFT"
assert check("R-42", False) == "REVIEW"
assert check("R-43", True) == "REVIEW"
assert check("R-42", True, day=9) == "REVIEW"
assert check("R-42", True, pct=16) == "REVIEW"
assert check("R-42", False, pct=10) == "STANDARD"
print("6 scope checks passed")
