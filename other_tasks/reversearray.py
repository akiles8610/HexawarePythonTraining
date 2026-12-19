arr=[1,2,3,4,5]

left=arr[0]
right=arr[-1]

while left<right:
    arr[left],arr[right]=arr[right],arr[left]
    
    left=+1
    right=-1
    
print(arr)