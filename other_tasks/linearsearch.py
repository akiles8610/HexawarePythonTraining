arr=[10,5,2,45,76,54,65,86,11]
target=45

def find(target,arr):
    for i in range(len(arr)):
        if arr[i]==target:
            return i;
    return -1;

print(find(45,arr))
