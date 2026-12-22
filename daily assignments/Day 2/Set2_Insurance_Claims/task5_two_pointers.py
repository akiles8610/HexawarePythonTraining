
def merge_claims(office1, office2):

    i = 0
    j = 0

    result = []

    while i < len(office1) and j < len(office2):

        if office1[i] <= office2[j]:
            result.append(office1[i])
            i += 1

        else:
            result.append(office2[j])
            j += 1

    while i < len(office1):
        result.append(office1[i])
        i += 1

    while j < len(office2):
        result.append(office2[j])
        j += 1

    return result


office1 = [101, 103, 105, 107, 109]
office2 = [102, 104, 106, 108, 110]

print("Regional Office 1:", office1)
print("Regional Office 2:", office2)

merged = merge_claims(office1, office2)

print("\nMerged Claim List:")
print(merged)


print("\nTesting Empty Input:")
print(merge_claims([], []))


print("\nTesting One Empty List:")
print(merge_claims([101, 103, 105], []))


print("\nTesting Duplicate Claim IDs:")
print(merge_claims([101, 103, 105], [101, 102, 103]))
