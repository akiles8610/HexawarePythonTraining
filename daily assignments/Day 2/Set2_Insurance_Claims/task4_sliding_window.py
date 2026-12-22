
claims = [
    80, 120, 150, 180, 90, 130,
    160, 170, 190, 80, 110, 140,
    150, 160, 70, 90, 120, 130,
    140, 150, 160
]

threshold = 100

current_count = 0
max_count = 0

start_day = 0
best_start = 0

for i in range(len(claims)):

    if claims[i] > threshold:
        current_count += 1

        if current_count == 1:
            start_day = i

        if current_count > max_count:
            max_count = current_count
            best_start = start_day

    else:
        current_count = 0

print("Longest Consecutive High-Claim Period:")

if max_count > 0:
    print("Number of Days:", max_count)
    print("Starting Day:", best_start + 1)
    print("Ending Day:", best_start + max_count)
else:
    print("No days exceeded 100 claims")


print("\nTesting Empty Input:")

empty_claims = []

if len(empty_claims) == 0:
    print("No claim data available")


print("\nTesting No High-Claim Days:")

test_claims = [50, 80, 100, 90]

if not any(value > threshold for value in test_claims):
    print("No days exceeded 100 claims")
