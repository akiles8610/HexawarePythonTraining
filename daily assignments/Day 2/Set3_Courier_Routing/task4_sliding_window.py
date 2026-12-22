
def highest_average_window(parcels):
    k = 4

    if len(parcels) < k:
        return None

    window_sum = sum(parcels[:k])
    max_sum = window_sum
    start_index = 0

    for i in range(k, len(parcels)):
        window_sum = window_sum + parcels[i] - parcels[i - k]

        if window_sum > max_sum:
            max_sum = window_sum
            start_index = i - k + 1

    average = max_sum / k

    return start_index, max_sum, average


hourly_parcels = [
    100, 120, 150, 180,
    200, 250, 300, 350,
    400, 450, 500, 600,
    700, 750, 800, 900,
    850, 700, 600, 450
]

result = highest_average_window(hourly_parcels)

print("Hourly Parcel Counts:")
print(hourly_parcels)

if result is not None:
    start, total, average = result

    print("\nHighest 4-Hour Window:")
    print(hourly_parcels[start:start + 4])

    print("Starting Hour:", start + 1)
    print("Ending Hour:", start + 4)
    print("Total Parcels:", total)
    print("Average Parcels:", average)

print("\nEmpty Input Test:")
print(highest_average_window([]))

print("\nInsufficient Data Test:")
print(highest_average_window([100, 200, 300]))
