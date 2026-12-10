// Збірка: swiftc main.swift Rational.swift Calculator.swift -o rational && ./rational

import Foundation

let a = Rational(numerator: 1, denominator: 2)
let b = Rational(numerator: 3, denominator: 4)
print("a = \(a), b = \(b)")

// Скорочення та нормалізація знака
print("6/8 -> \(Rational(numerator: 6, denominator: 8)), 2/-4 -> \(Rational(numerator: 2, denominator: -4))")

// Копіювання
let copyOfA = a.copy() as! Rational
print("copy of a = \(copyOfA), той самий об'єкт: \(copyOfA === a), рівні: \(copyOfA == a)")

// Порівняння
print("a < b: \(a < b), a > b: \(a > b), a == b: \(a == b)")

// Singleton
let calc1 = Calculator.shared
let calc2 = Calculator.shared
print("Singleton: calc1 === calc2 -> \(calc1 === calc2)")

// Базові операції
print("a + b = \(Calculator.add(a, to: b))")             // методи типу
print("a - b = \(Calculator.subtract(b, from: a))")
print("a * b = \(calc1.multiply(a, by: b))")             // методи екземпляра
print("a / b = \(calc1.divide(a, by: b))")

// Пріоритет операцій
let expressions = ["1/2 + 3/4 * 2/3",
                   "1/2 - 1/3 / 1/6",
                   "3/4 * 2/3 + 1/2 * 1/4 - 1/8",
                   "1/2 + 1/3 + 1/6"]
for expression in expressions {
    print("\(expression) = \(calc1.evaluate(expression: expression))")
}
print("lastResult = \(String(describing: calc1.lastResult))")
