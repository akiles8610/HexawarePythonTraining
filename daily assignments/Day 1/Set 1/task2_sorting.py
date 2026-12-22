
import csv
import time

amounts = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        amounts.append(int(row["amount"]))

amounts = amounts[:10000]

def bubble_sort(arr):
    arr = arr.copy()

    for i in range(len(arr)):
        for j in range(len(arr) - i - 1):
            if arr[j] < arr[j + 1]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]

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
        if left[i] >= right[j]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result

start = time.perf_counter()
bubble_result = bubble_sort(amounts)
bubble_time = time.perf_counter() - start

start = time.perf_counter()
merge_result = merge_sort(amounts)
merge_time = time.perf_counter() - start

start = time.perf_counter()
builtin_result = sorted(amounts, reverse=True)
builtin_time = time.perf_counter() - start

print("Total Records:", len(amounts))

print("\nBubble Sort Time:", bubble_time)
print("Merge Sort Time:", merge_time)
print("Built-in Sort Time:", builtin_time)

print("\nTop 10 Orders by Amount:")
print(builtin_result[:10])

print("\nBubble Sort Correct:", bubble_result == builtin_result)
print("Merge Sort Correct:", merge_result == builtin_result)
