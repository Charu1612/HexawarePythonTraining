#linaer search
def search_marks(marks, target):
    for i in range(len(marks)):
        if marks[i]==target:
            return i
    return -1
marks=[75, 82, 90, 65, 88, 95]
target=88
result=search_marks(marks, target)
if result!=-1:
    print("Mark found at index:", result)
else:
    print("Mark not found")


#Binary search
def search_marks(marks, target):
    low=0
    high=len(marks) - 1
    while low<=high:
        mid=(low + high) // 2
        if marks[mid]==target:
            return mid
        elif marks[mid]<target:
            low=mid+1
        else:
            high=mid-1
    return -1
marks=[65,70,75,82,88,95]
target=88
result=search_marks(marks, target)
if result!=-1:
    print("Mark found at index:", result)
else:
    print("Mark not found")
