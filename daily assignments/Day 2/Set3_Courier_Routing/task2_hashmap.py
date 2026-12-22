
def check_duplicate_scans(scans):
    scan_records = {}
    duplicates = []

    for tracking_number, hub in scans:
        key = (tracking_number, hub)

        if key in scan_records:
            duplicates.append(key)
        else:
            scan_records[key] = 1

    return scan_records, duplicates


scans = [
    ("TRK101", "Chennai"),
    ("TRK102", "Coimbatore"),
    ("TRK103", "Madurai"),
    ("TRK101", "Chennai"),
    ("TRK104", "Salem"),
    ("TRK102", "Coimbatore"),
    ("TRK101", "Bangalore"),
    ("TRK105", "Chennai")
]

records, duplicates = check_duplicate_scans(scans)

print("Parcel Tracking Records:")
for key in records:
    print(key)

print("\nDuplicate Scans:")
for tracking_number, hub in duplicates:
    print("Parcel", tracking_number, "scanned twice at", hub)

print("\nEmpty Input Test:")
print(check_duplicate_scans([]))

print("\nSame Parcel at Different Hubs:")
test_scans = [
    ("TRK200", "Chennai"),
    ("TRK200", "Coimbatore")
]

print(check_duplicate_scans(test_scans)[1])
