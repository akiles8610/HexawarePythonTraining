
import csv
import time
from datetime import datetime

appointments = []

with open("appointments.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["urgency"] = int(row["urgency"])
        appointments.append(row)


def get_key(item):
    return (-item["urgency"], datetime.strptime(
        item["arrivalTime"], "%Y-%m-%d %H:%M:%S"
    ))


def selection_sort(arr):
    arr = arr.copy()
    swaps = 0

    for i in range(len(arr)):
        max_index = i

        for j in range(i + 1, len(arr)):
            if get_key(arr[j]) < get_key(arr[max_index]):
                max_index = j

        if max_index != i:
            arr[i], arr[max_index] = arr[max_index], arr[i]
            swaps += 1

    return arr, swaps


def quick_sort(arr):
    arr = arr.copy()
    swaps = [0]

    def sort(low, high):
        if low < high:
            pivot = arr[high]
            i = low - 1

            for j in range(low, high):
                if get_key(arr[j]) <= get_key(pivot):
                    i += 1

                    if i != j:
                        arr[i], arr[j] = arr[j], arr[i]
                        swaps[0] += 1

            if i + 1 != high:
                arr[i + 1], arr[high] = arr[high], arr[i + 1]
                swaps[0] += 1

            position = i + 1

            sort(low, position - 1)
            sort(position + 1, high)

    sort(0, len(arr) - 1)

    return arr, swaps[0]


start = time.perf_counter()
selection_result, selection_swaps = selection_sort(appointments)
selection_time = time.perf_counter() - start

start = time.perf_counter()
quick_result, quick_swaps = quick_sort(appointments)
quick_time = time.perf_counter() - start


print("Total appointments:", len(appointments))

print("\nSELECTION SORT")
print("Swaps:", selection_swaps)
print("Time:", selection_time)

print("\nQUICK SORT")
print("Swaps:", quick_swaps)
print("Time:", quick_time)

print("\nFIRST 10 SORTED APPOINTMENTS")

for item in quick_result[:10]:
    print(
        item["appointmentId"],
        "Urgency:", item["urgency"],
        "Arrival:", item["arrivalTime"]
    )

print("\nSORTING CHECK")
print("Both results match:", selection_result == quick_result)
