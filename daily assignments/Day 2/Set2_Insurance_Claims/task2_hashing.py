
def normalize_claim(policy, date):
    return (policy.strip().lower(), date.strip())


def detect_duplicates(claims):
    seen = set()
    duplicates = []

    for policy, date in claims:
        key = normalize_claim(policy, date)

        if key in seen:
            duplicates.append(key)
            print("Duplicate Claim:", key)
        else:
            seen.add(key)
            print("New Claim:", key)

    return duplicates


claims = [
    ("POLICY123", "2026-12-10"),
    ("POLICY456", "2026-12-11"),
    ("policy123", "2026-12-10"),
    (" POLICY123 ", "2026-12-10"),
    ("POLICY789", "2026-12-12"),
    ("policy456", "2026-12-11")
]

print("Claim Duplicate Detection:\n")

duplicates = detect_duplicates(claims)

print("\nTotal Claims:", len(claims))
print("Duplicate Count:", len(duplicates))


print("\nTesting Empty Input:")

empty_claims = []
print(detect_duplicates(empty_claims))


print("\nTesting Different Incident Dates:")

test_claims = [
    ("POLICY123", "2026-12-10"),
    ("POLICY123", "2026-12-15")
]

print(detect_duplicates(test_claims))
