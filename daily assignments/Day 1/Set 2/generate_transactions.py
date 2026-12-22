
import csv
import random
from datetime import datetime, timedelta

with open("transactions.csv", "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow([
        "transactionId",
        "accountId",
        "amount",
        "merchant",
        "postingDate"
    ])

    start_time = datetime(2026, 12, 18, 0, 0, 0)

    merchants = ["Amazon", "Flipkart", "Grocery", "Walmart", "Restaurant"]

    for i in range(1, 100001):
        account_id = "A" + str(random.randint(1, 20000))
        amount = random.randint(50, 20000)
        merchant = random.choice(merchants)

        posting_date = start_time + timedelta(
            seconds=random.randint(0, 86400)
        )

        writer.writerow([
            i,
            account_id,
            amount,
            merchant,
            posting_date.strftime("%Y-%m-%d %H:%M:%S")
        ])

print("100,000 transactions generated successfully!")
