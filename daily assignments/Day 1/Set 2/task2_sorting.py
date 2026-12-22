
import csv
import time

transactions = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        transactions.append(row)


def insertion_sort(arr):
    arr = arr.copy()

    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1

        while j >= 0 and arr[j]["postingDate"] > key["postingDate"]:
            arr[j + 1] = arr[j]
            j -= 1

        arr[j + 1] = key

    return arr


def merge_sort(arr):
    if len(arr) <= 1:
        return arr

    mid = len(arr) // 2

    left = merge_sort(arr[:mid])
    right = merge_sort(arr[mid:])

    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):
        if left[i]["postingDate"] <= right[j]["postingDate"]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


start = time.perf_counter()
insertion_result = insertion_sort(transactions[:10000])
insertion_time = time.perf_counter() - start

start = time.perf_counter()
merge_result = merge_sort(transactions)
merge_time = time.perf_counter() - start

print("Total transactions:", len(transactions))

print("\nINSERTION SORT")
print("Transactions sorted:", len(insertion_result))
print("Time:", insertion_time)
print("First 5 transactions:")

for row in insertion_result[:5]:
    print(row["transactionId"], row["postingDate"])


print("\nMERGE SORT")
print("Transactions sorted:", len(merge_result))
print("Time:", merge_time)
print("First 5 transactions:")

for row in merge_result[:5]:
    print(row["transactionId"], row["postingDate"])


print("\nSORTING CHECK")
print("Insertion Sort:", insertion_result == sorted(
    transactions[:10000], key=lambda x: x["postingDate"]
))

print("Merge Sort:", merge_result == sorted(
    transactions, key=lambda x: x["postingDate"]
))
