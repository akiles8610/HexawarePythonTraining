
import csv

seen = set()
duplicates = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        customer = row["customerId"]
        amount = row["amount"]
        created_at = row["createdAt"]

        minute = created_at[:16]

        key = (customer, amount, minute)

        if key in seen:
            duplicates.append(row["orderId"])
        else:
            seen.add(key)

print("Total Orders Checked:", len(seen) + len(duplicates))
print("Duplicate Orders Found:", len(duplicates))
print("Duplicate Order IDs:", duplicates[:20])
