
# Week 1 Market Stall Helper

## 1. Project Description

The Market Stall Helper is a Dart program designed to help Ekai, a tilapia seller in Kalokol, calculate fish prices, apply discounts, check daily sales, and plan savings for a solar panel.

## 2. How to Run the Program

The program requires the Dart SDK.

To run it, open the project folder in VS Code and enter this command in the terminal:

```bash
dart run market_stall_helper.dart
```

## 3. Variables and Data Types

The program uses different variables and data types:

- `String ownerName` stores the business owner's name.
- `int pricePerKg` stores the price of one kilogram of fish.
- `const int solarPanelCost` stores the fixed solar panel cost.
- `double` can be used for decimal values.
- `bool` can store true or false values.

## 4. Conditionals

The program uses if and else statements to make decisions.

- `applyDiscount(int total, int kg)` checks whether a customer buys 10 kg or more. If the customer buys at least 10 kg, the program gives a 10% discount.
- `marketAdvice(int total)` checks daily sales and returns advice:
  - KES 3,000 or more: Great day!
  - KES 1,500 or more: Fair day.
  - Below KES 1,500: Slow day. Try the evening crowd.

## 5. Loops

The program uses two types of loops:

- **For loop:** Displays the price of tilapia from 1 kg to 12 kg, including discounts.
- **While loop:** Calculates how many weeks Ekai needs to save KES 12,000 for a solar panel.

## 6. Functions

The program contains four main functions:

1. `printStallCard({required String owner, required String stall, required String town, String phone = 'Not available'})` displays the business information. It returns nothing (`void`).
2. `calculateTotal(int kg, int pricePerKg)` calculates the total fish price and returns an integer.
3. `applyDiscount(int total, int kg)` calculates the final price after applying a discount when applicable. It returns an integer.
4. `marketAdvice(int total)` provides advice based on daily sales and returns a String.

## 7. Community Application

This project demonstrates how technology can help small business owners calculate prices, offer discounts, monitor sales, and plan their savings.

The program can also be adapted to support other businesses in my community by changing the business information and prices.

## 8. Challenges and Solutions

One challenge was calculating the 10% discount. I solved this using an if statement and the integer division operator `~/`.

Another challenge was understanding loops. I used a for loop to display the price list and a while loop to calculate the number of weeks needed to save money.

## 9. Conclusion

This project helped me practise Dart variables, data types, operators, conditionals, loops, and functions by solving a real-world market business problem.
