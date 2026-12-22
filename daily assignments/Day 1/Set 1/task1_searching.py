
import csv
import time

orders = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        orders.append({
            "orderId": int(row["orderId"]),
            "customerId": row["customerId"],
            "amount": int(row["amount"]),
            "createdAt": row["createdAt"]
        })

target = 45000

def linear_search(orders, target):
    for order in orders:
        if order["orderId"] == target:
            return order
    return None

def binary_search(orders, target):
    low = 0
    high = len(orders) - 1

    while low <= high:
        mid = (low + high) // 2

        if orders[mid]["orderId"] == target:
            return orders[mid]
        elif orders[mid]["orderId"] < target:
            low = mid + 1
        else:
            high = mid - 1

    return None

start = time.perf_counter()
result1 = linear_search(orders, target)
linear_time = time.perf_counter() - start

start = time.perf_counter()
result2 = binary_search(orders, target)
binary_time = time.perf_counter() - start

print("Total Orders:", len(orders))
print("\nLinear Search Result:", result1)
print("Linear Search Time:", linear_time)

print("\nBinary Search Result:", result2)
print("Binary Search Time:", binary_time)
