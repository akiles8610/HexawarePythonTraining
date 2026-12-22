
import csv
from datetime import datetime

transactions = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["amount"] = int(row["amount"])
        row["postingDate"] = datetime.strptime(
            row["postingDate"], "%Y-%m-%d %H:%M:%S"
        )
        transactions.append(row)


seen = {}
duplicates = []

for transaction in transactions:
    account = transaction["accountId"]
    amount = transaction["amount"]
    merchant = transaction["merchant"]
    posting_date = transaction["postingDate"]

    key = (account, amount, merchant)

    if key in seen:
        previous_date = seen[key]

        difference = abs((posting_date - previous_date).total_seconds())

        if difference <= 60:
            duplicates.append(transaction["transactionId"])

    seen[key] = posting_date


print("Total transactions:", len(transactions))
print("Duplicate transactions found:", len(duplicates))

print("\nFirst 10 duplicate transaction IDs:")

for transaction_id in duplicates[:10]:
    print(transaction_id)
