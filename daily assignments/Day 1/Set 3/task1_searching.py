
import csv
import random
import time

patients = []

with open("patients.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        patients.append(row)

patient_ids = [int(patient["patientId"]) for patient in patients]


def linear_search(arr, target):
    for i in range(len(arr)):
        if arr[i] == target:
            return i
    return -1


def binary_search(arr, target):
    low = 0
    high = len(arr) - 1

    while low <= high:
        mid = (low + high) // 2

        if arr[mid] == target:
            return mid
        elif arr[mid] < target:
            low = mid + 1
        else:
            high = mid - 1

    return -1


targets = [random.randint(1, 20000) for i in range(1000)]

start = time.perf_counter()

for target in targets:
    linear_search(patient_ids, target)

linear_time = time.perf_counter() - start


start = time.perf_counter()

for target in targets:
    binary_search(patient_ids, target)

binary_time = time.perf_counter() - start


print("Total patients:", len(patient_ids))
print("Total lookups:", len(targets))

print("\nLINEAR SEARCH")
print("Total time:", linear_time)

print("\nBINARY SEARCH")
print("Total time:", binary_time)

print("\nTIME COMPARISON")

if binary_time < linear_time:
    print("Binary Search is faster")
else:
    print("Linear Search is faster")
