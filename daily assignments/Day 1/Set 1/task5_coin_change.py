
coins = [50, 20, 10, 5, 2, 1]
amount = 70

count = 0
selected = []

for coin in coins:
    while amount >= coin:
        amount -= coin
        count += 1
        selected.append(coin)

print("Greedy Algorithm")
print("Selected Coins:", selected)
print("Minimum Coins:", count)


coins = [1, 3, 4]
amount = 6

dp = [float('inf')] * (amount + 1)
dp[0] = 0

for i in range(1, amount + 1):
    for coin in coins:
        if i >= coin:
            dp[i] = min(dp[i], dp[i - coin] + 1)

print("\nDynamic Programming")
print("Minimum Coins:", dp[amount])
