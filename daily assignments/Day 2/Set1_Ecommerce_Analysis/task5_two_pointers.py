
orders = [100, 200, 300, 400, 500, 600, 700, 800, 900]

target = 1000

left = 0
right = len(orders) - 1

print("Gift Card Value:", target)

print("\nMatching Order Pairs:")

while left < right:
    total = orders[left] + orders[right]

    if total == target:
        print(orders[left], "+", orders[right], "=", target)
        left += 1
        right -= 1

    elif total < target:
        left += 1

    else:
        right -= 1
