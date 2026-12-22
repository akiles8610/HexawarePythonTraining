
import csv
import time

amounts = []

with open("transactions.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        amounts.append(int(row["amount"]))


def brute_force(arr):
    minimum = arr[0]
    maximum = arr[0]

    for value in arr:
        if value < minimum:
            minimum = value

        if value > maximum:
            maximum = value

    return minimum, maximum


def divide_conquer(arr, low, high):
    if low == high:
        return arr[low], arr[low]

    if high == low + 1:
        return min(arr[low], arr[high]), max(arr[low], arr[high])

    mid = (low + high) // 2

    left_min, left_max = divide_conquer(arr, low, mid)
    right_min, right_max = divide_conquer(arr, mid + 1, high)

    return min(left_min, right_min), max(left_max, right_max)


start = time.perf_counter()
brute_result = brute_force(amounts)
brute_time = time.perf_counter() - start

start = time.perf_counter()
divide_result = divide_conquer(amounts, 0, len(amounts) - 1)
divide_time = time.perf_counter() - start


print("Total transactions:", len(amounts))

print("\nBRUTE FORCE")
print("Minimum amount:", brute_result[0])
print("Maximum amount:", brute_result[1])
print("Time:", brute_time)

print("\nDIVIDE AND CONQUER")
print("Minimum amount:", divide_result[0])
print("Maximum amount:", divide_result[1])
print("Time:", divide_time)

print("\nRESULT CHECK")
print("Both results match:", brute_result == divide_result)
