
import csv
import random
from datetime import datetime, timedelta

with open("orders.csv", "w", newline="") as file:
    writer = csv.writer(file)

    writer.writerow(["orderId", "customerId", "amount", "createdAt"])

    start_time = datetime(2026, 12, 1, 0, 0, 0)

    for i in range(1, 50001):
        customer_id = "C" + str(random.randint(1, 10000))
        amount = random.randint(100, 10000)
        created_at = start_time + timedelta(seconds=random.randint(0, 86400))

        writer.writerow([
            i,
            customer_id,
            amount,
            created_at.strftime("%Y-%m-%d %H:%M:%S")
        ])

print("50,000 orders generated successfully!")
