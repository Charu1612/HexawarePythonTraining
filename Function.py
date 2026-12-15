#1.A Python program with 5 functions
def addition():
    print("Addition:", 10+20)

def subtraction():
    print("Subtraction:", 20-10)

def multiplication():
    print("Multiplication:", 10*20)

def division():
    print("Division:", 20/10)

def welcome():
    print("Welcome to Python Programming!")

addition()
subtraction()
multiplication()
division()
welcome()


#2.Create a Class with 5 Methods
class Programs:

    def __init__(self):
        print("Constructor called")

    def program1(self):
        print("This is Program 1")

    def program2(self):
        print("This is Program 2")

    def program3(self):
        print("This is Program 3")

    def program4(self):
        print("This is Program 4")

    def program5(self):
        print("This is Program 5")


d=Programs()

d.program1()
d.program2()
d.program3()
d.program4()
d.program5()