//Shape Hierarchy
#include <iostream>
#include <cmath>
using namespace std;

class Shape {
public:
    virtual double area() = 0; // 


#include <iostream>
#include <cmath>
using namespace std;

class Shape {
public:
    virtual double area() = 0; // pure virtual
    virtual ~Shape() {}
};

class Circle : public Shape {
    double r;
public:
    Circle(double radius) : r(radius) {}
    double area() override { return M_PI * r * r; }
};

class Rectangle : public Shape {
    double w, h;
public:
    Rectangle(double width, double height) : w(width), h(height) {}
    double area() override { return w * h; }
};

int main() {
    Shape* shapes[] = { new Circle(5), new Rectangle(4,6) };
    for (auto s : shapes) cout << "Area: " << s->area() << endl;
    for (auto s : shapes) delete s;
}

//Employee Payroll
#include <iostream>
using namespace std;

class Employee {
public:
    virtual double calculateSalary() = 0;
    virtual ~Employee() {}
};

class Manager : public Employee {
public:
    double calculateSalary() override { return 5000; }
};

class Engineer : public Employee {
public:
    double calculateSalary() override { return 3000; }
};

int main() {
    Employee* e1 = new Manager();
    Employee* e2 = new Engineer();
    cout << "Manager Salary: " << e1->calculateSalary() << endl;
    cout << "Engineer Salary: " << e2->calculateSalary() << endl;
    delete e1; delete e2;
}

//Animal Sounds
#include <iostream>
using namespace std;

class Animal {
public:
    virtual void makeSound() = 0;
    virtual ~Animal() {}
};

class Dog : public Animal {
public:
    void makeSound() override { cout << "Woof!" << endl; }
};

class Cat : public Animal {
public:
    void makeSound() override { cout << "Meow!" << endl; }
};

int main() {
    Animal* animals[] = { new Dog(), new Cat() };
    for (auto a : animals) a->makeSound();
    for (auto a : animals) delete a;
}


//Bank Accounts
#include <iostream>
using namespace std;

class Account {
public:
    virtual void deposit(double amt) = 0;
    virtual void withdraw(double amt) = 0;
    virtual ~Account() {}
};

class SavingsAccount : public Account {
    double balance = 0;
public:
    void deposit(double amt) override { balance += amt; }
    void withdraw(double amt) override { balance -= amt; }
    void show() { cout << "Balance: " << balance << endl; }
};

int main() {
    SavingsAccount sa;
    sa.deposit(1000);
    sa.withdraw(200);
    sa.show();
}

//Vehicle Rental
#include <iostream>
using namespace std;

class Vehicle {
public:
    virtual double rentCost(int days) = 0;
    virtual ~Vehicle() {}
};

class Car : public Vehicle {
public:
    double rentCost(int days) override { return days * 50; }
};

int main() {
    Vehicle* v = new Car();
    cout << "Car Rent for 3 days: " << v->rentCost(3) << endl;
    delete v;
}


//Graphics Drawing
#include <iostream>
using namespace std;

class Drawable {
public:
    virtual void draw() = 0;
    virtual ~Drawable() {}
};

class Circle : public Drawable {
public:
    void draw() override { cout << "Drawing Circle" << endl; }
};

int main() {
    Drawable* d = new Circle();
    d->draw();
    delete d;
}


//Student Grading
#include <iostream>
using namespace std;

class Student {
public:
    virtual char calculateGrade(int marks) = 0;
    virtual ~Student() {}
};

class Undergraduate : public Student {
public:
    char calculateGrade(int marks) override {
        return marks > 50 ? 'P' : 'F';
    }
};

int main() {
    Student* s = new Undergraduate();
    cout << "Grade: " << s->calculateGrade(65) << endl;
    delete s;
}


//E-commerce Discounts
#include <iostream>
using namespace std;

class DiscountPolicy {
public:
    virtual double applyDiscount(double price) = 0;
    virtual ~DiscountPolicy() {}
};

class PercentageDiscount : public DiscountPolicy {
public:
    double applyDiscount(double price) override { return price * 0.9; }
};

int main() {
    DiscountPolicy* d = new PercentageDiscount();
    cout << "Discounted Price: " << d->applyDiscount(100) << endl;
    delete d;
}


//Game Characters
#include <iostream>
using namespace std;

class Character {
public:
    virtual void attack() = 0;
    virtual ~Character() {}
};

class Warrior : public Character {
public:
    void attack() override { cout << "Warrior slashes!" << endl; }
};

int main() {
    Character* c = new Warrior();
    c->attack();
    delete c;
}


//Transport Ticketing
#include <iostream>
using namespace std;

class Transport {
public:
    virtual double ticketPrice(int distance) = 0;
    virtual ~Transport() {}
};

class Bus : public Transport {
public:
    double ticketPrice(int distance) override { return distance * 2; }
};

int main() {
    Transport* t = new Bus();
    cout << "Bus Ticket for 10 km: " << t->ticketPrice(10) << endl;
    delete t;
}
