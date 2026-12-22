
import csv
import time

ids = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)
    for row in reader:
        ids.append(int(row["transactionId"]))


def binary_search(arr, target):
    low = 0
    high = len(arr) - 1
    comparisons = 0

    while low <= high:
        mid = (low + high) // 2
        comparisons += 1

        if arr[mid] == target:
            return comparisons

        elif arr[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return comparisons


def linear_search(arr, target):
    comparisons = 0

    for value in arr:
        comparisons += 1

        if value == target:
            return comparisons

    return comparisons


binary_counts = []

for target in ids:
    binary_counts.append(binary_search(ids, target))

n = len(ids)

print("Total transactions:", n)

print("\nBINARY SEARCH")
print("Best comparisons:", min(binary_counts))
print("Average comparisons:", sum(binary_counts) / n)
print("Worst comparisons:", max(binary_counts))

print("\nLINEAR SEARCH")
print("Best comparisons:", 1)
print("Average comparisons:", (n + 1) / 2)
print("Worst comparisons:", n)

target = 90000

start = time.perf_counter()
binary_search(ids, target)
binary_time = time.perf_counter() - start

start = time.perf_counter()
linear_search(ids, target)
linear_time = time.perf_counter() - start

print("\nTIME COMPARISON")
print("Binary Search:", binary_time)
print("Linear Search:", linear_time)
