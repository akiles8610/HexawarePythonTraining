
requests = [
    120, 150, 180, 200, 250, 300,
    350, 400, 450, 500, 600, 700,
    750, 800, 850, 900, 950, 1000,
    850, 700, 600, 450, 300, 200
]

window_size = 3

current_sum = sum(requests[:window_size])
max_sum = current_sum

start_index = 0

for i in range(window_size, len(requests)):
    current_sum = current_sum - requests[i - window_size] + requests[i]

    if current_sum > max_sum:
        max_sum = current_sum
        start_index = i - window_size + 1

print("Busiest 3-Hour Window:")

print("Starting Hour:", start_index)
print("Ending Hour:", start_index + window_size - 1)

print("Total Requests:", max_sum)

print("Requests:",
      requests[start_index:start_index + window_size])
