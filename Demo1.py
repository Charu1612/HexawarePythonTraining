#1.Display emp id name age salary
emp_id=101
name="Charu"
age=22
salary=35000.50
status=True
print("Employee ID:", emp_id)
print("Employee Name:", name)
print("Age:", age)
print("Salary:", salary)
print("Employment Status:", status)

#2. Write a program to accept two numbers from the user and display their sum.
num1=int(input("Enter first number: "))
num2=int(input("Enter second number: "))
print("Sum: ",num1+num2)


#3.Write a program to accept a student's name and display it in uppercase, lowercase andits length
name=input("Enter student's name: ")
print("Uppercase: ",name.upper())
print("Lowercase: ",name.lower())
print("Length: ",len(name))

#4. Write a program to create a list of five fruits and display the first and last fruits
list=["Apple","Banana","Mango","Grapes","Orange"]
print("First: ",list[0])
print("Last: ",list[-1])

#5.Write a program to create a tuple containing five numbers and display its length, minimum and maximum values.

num=(10,20,30,40,50)
print("Length: ",len(num))
print("Minimum value: ",min(num))
print("Maximum value: ",max(num))

#6.Write a program to perform addition, subtraction, multiplication, division and modulus on two numbers.
num1=int(input("Enter first number: "))
num2=int(input("Enter second number: "))
print("Addition:",num1 +num2)
print("Subtraction:",num1-num2)
print("Multiplication:",num1*num2)
if num2 != 0:
 print("Division:", num1/num2)
 print("Modulus:", num1%num2)
else:
 print("Cannot divide by zero")


#7.Write a program to calculate the area and perimeter of a rectangle.
length=float(input("Enter length of rectangle: "))
width=float(input("Enter width of rectangle: "))
area=length*width
perimeter=2*(length+width)
print("Area of rectangle: ",area)
print("Perimeter of rectangle: ",perimeter)

#8.Write a program to calculate the total bill using product price and quantity.
price=float(input("Enter product price: "))
quantity=int(input("Enter quantity: "))
print("Total bill: ",price*quantity)

#9.Write a program to check whether a given fruit is available in a list using membership operators
fruit=["Apple","Banana","Mango","Grapes","Orange"]
print("Apple" in fruit)
print("Pineapple" not in fruit)

#10.Write a program to perform bitwise AND, OR, XOR, left shift and right shift on two integers.
a= int(input("Enter first number: "))
b = int(input("Enter second number: "))
print("AND:", a & b)
print("OR:", a | b)
print("XOR:", a ^ b)
print("Left Shift:", a << 1)
print("Right Shift:", a >> 1)


#11.Write a program to check whether a given number is positive, negative or zero.
number = int(input("Enter a number: "))
if number > 0:
 print("Positive number")
elif number < 0:
 print("Negative number")
else:
 print("Zero")


#12. Write a program to check whether a given number is even or odd.
number = int(input("Enter a number: "))
if number % 2 == 0:
 print("Even number")
else:
 print("Odd number")


#13. Write a program to find the largest of three numbers.
a = int(input("Enter first number: "))
b = int(input("Enter second number: "))
c = int(input("Enter third number: "))
if a >= b and a >= c:
 print("Largest:", a)
elif b >= a and b >= c:
 print("Largest:", b)
else:
 print("Largest:", c)


#14. Write a program to check whether a person is eligible to vote based on their age
age = int(input("Enter your age: "))
if age >= 18:
 print("Eligible to vote based on age")
else:
 print("Not eligible to vote based on age")


#15.Write a program to display a student's grade based on the following marks:
#Marks Grade
#90-100 A
#75-89 B
#60-74 C
#40-59 D
#Below 40 Fail
marks = int(input("Enter student marks: "))
if marks < 0 or marks > 100:
 print("Invalid marks")
elif marks >= 90:
 print("Grade A")
elif marks >= 75:
 print("Grade B")
elif marks >= 60:
 print("Grade C")
elif marks >= 40:
 print("Grade D")
else:
 print("Fail")


#16. Write a program to validate a username and password using nested if statements.
username = input("Enter username: ")
password = input("Enter password: ")
if username == "admin":
 if password == "admin123":
    print("Login successful")
 else:
    print("Incorrect password")
else:
 print("Invalid username")


#17. Write a menu-driven calculator using match-case for addition, subtraction, multiplication and division.
a = float(input("Enter first number: "))
b = float(input("Enter second number: "))
print("1. Addition")
print("2. Subtraction")
print("3. Multiplication")
print("4. Division")
choice = int(input("Enter your choice: "))
match choice:
    case 1:
        print("Addition:", a + b)
    case 2:
        print("Subtraction:", a - b)
    case 3:
        print("Multiplication:", a * b)
    case 4:
        if b != 0:
            print("Division:", a / b)
        else:
            print("Cannot divide by zero")
    case _:
        print("Invalid choice")


#18. Write a program to print numbers from 1 to 100 using a for loop.
for i in range(1, 101):
 print(i)

#19. Write a program to print numbers from 100 to 1 using a while loop.
i = 100
while i >= 1:
 print(i)
 i -= 1


#20. Write a program to print all even numbers between 1 and 50.
for i in range(1, 51):
 if i % 2 == 0:
    print(i)


#21. Write a program to display the multiplication table of a user-entered number.
number = int(input("Enter a number: "))
for i in range(1, 11):
 print(f"{number} x {i} = {number * i}")



#22. Write a program to calculate the sum of the first N natural numbers.
n = int(input("Enter N: "))
total = 0
for i in range(1, n + 1):
 total += i
print("Sum:", total)


#23. Write a program to print numbers from 1 to 20, skip multiples of 3 using continue, and stop at 15 using break.
for i in range(1, 21):
 if i == 15:
    break
 if i % 3 == 0:
    continue
 print(i)



#24. Write a program to search for an employee ID in a list using a loop, break and the loop else clause.
employees = [101, 102, 103, 104, 105]
search_id = int(input("Enter employee ID: "))
for eid in employees:
 if eid == search_id:
    print("Employee found")
 break
else:
 print("Employee not found")

#25. Write a program to declare a global variable and a local variable inside a function, display both variables and demonstrate how to modify the global variable using the global keyword.
company = "ABC Technologies" # Global variable
def employee():
 name = "Ravi" # Local variable
 print("Employee:", name)
 print("Company:", company)
def update_company():
 global company
 company = "XYZ Technologies"
employee()
update_company()
print("Updated company:", company)

