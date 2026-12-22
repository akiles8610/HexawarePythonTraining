
import csv
from datetime import datetime
from bisect import bisect_right

appointments = []

with open("appointments.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        if row["doctorId"] == "D1":
            start = datetime.strptime(
                row["startTime"], "%Y-%m-%d %H:%M:%S"
            )

            end = datetime.strptime(
                row["endTime"], "%Y-%m-%d %H:%M:%S"
            )

            shift_start = datetime(2026, 12, 18, 8, 0)
            shift_end = datetime(2026, 12, 18, 16, 0)

            if start >= shift_start and end <= shift_end:
                appointments.append({
                    "id": row["appointmentId"],
                    "start": start,
                    "end": end
                })


appointments.sort(key=lambda x: x["end"])


def greedy(arr):
    selected = []
    last_end = None

    for appointment in arr:
        if last_end is None or appointment["start"] >= last_end:
            selected.append(appointment)
            last_end = appointment["end"]

    return selected


def dynamic_programming(arr):
    n = len(arr)

    ends = [appointment["end"] for appointment in arr]

    dp = [0] * (n + 1)

    for i in range(1, n + 1):
        current = arr[i - 1]

        previous = bisect_right(
            ends,
            current["start"],
            0,
            i - 1
        )

        include = 1 + dp[previous]
        exclude = dp[i - 1]

        dp[i] = max(include, exclude)

    selected = []
    i = n

    while i > 0:
        current = arr[i - 1]

        previous = bisect_right(
            ends,
            current["start"],
            0,
            i - 1
        )

        if 1 + dp[previous] > dp[i - 1]:
            selected.append(current)
            i = previous
        else:
            i -= 1

    selected.reverse()

    return dp[n], selected


greedy_result = greedy(appointments)

dp_count, dp_result = dynamic_programming(appointments)


print("Doctor ID: D1")
print("Available appointments:", len(appointments))

print("\nGREEDY APPROACH")
print("Maximum appointments:", len(greedy_result))

print("\nDYNAMIC PROGRAMMING")
print("Maximum appointments:", dp_count)

print("\nSELECTED APPOINTMENTS")

for appointment in dp_result:
    print(
        "Appointment:", appointment["id"],
        "| Start:", appointment["start"].strftime("%H:%M"),
        "| End:", appointment["end"].strftime("%H:%M")
    )

print("\nRESULT COMPARISON")
print("Both approaches give same count:", len(greedy_result) == dp_count)
