# 🎲 Sum of Two Dice App

A simple Dart console application that simulates rolling two dice and calculates their sum. This project is perfect for beginners who want to understand variables, random number generation, functions, and basic Dart programming concepts.

## 🚀 Features

* Simulates rolling two six-sided dice
* Generates random numbers between 1 and 6
* Displays the value of each die
* Calculates and displays the total sum
* Lightweight and beginner-friendly

## 📸 Sample Output

```text
🎲 Dice 1: 4
🎲 Dice 2: 6

➕ Sum of Two Dice: 10
```

## 🛠️ Technologies Used

* Dart

## 📂 Project Structure

```text
sum_of_two_dice/
│
├── bin/
│   └── main.dart
│
├── pubspec.yaml
│
└── README.md
```

## 💻 Code Example

```dart
import 'dart:math';

void main() {
  Random random = Random();

  int dice1 = random.nextInt(6) + 1;
  int dice2 = random.nextInt(6) + 1;

  int sum = dice1 + dice2;

  print('🎲 Dice 1: $dice1');
  print('🎲 Dice 2: $dice2');
  print('\n➕ Sum of Two Dice: $sum');
}
```

## ▶️ How to Run

1. Install Dart SDK.
2. Clone the repository:

```bash
git clone https://github.com/your-username/sum_of_two_dice.git
```

3. Navigate to the project folder:

```bash
cd sum_of_two_dice
```

4. Run the application:

```bash
dart run
```

## 🎯 Learning Objectives

This project helps you learn:

* Variables and Data Types
* Random Number Generation
* Arithmetic Operations
* Functions in Dart
* Console Input/Output

## 🤝 Contributing

Contributions, issues, and feature requests are welcome.

## 📜 License

This project is open source and available under the MIT License.

---

⭐ If you found this project interesting, consider giving it a star on GitHub

