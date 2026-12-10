// Calculator — Singleton. Відповідає за виклик операцій над Rational та за пріоритет.
// "+" і "-" — методи ТИПУ (static), "*" і "/" — методи ЕКЗЕМПЛЯРА.

import Foundation

enum CalculatorOperator: String {
    case plus = "+"
    case minus = "-"
    case multiply = "*"
    case divide = "/"
}

final class Calculator {

    static let shared = Calculator()            // Singleton
    private init() {}

    var lastResult: Rational?                   // результат останньої операції

    // MARK: - Методи типу (+, -)

    static func add(_ a: Rational, to b: Rational) -> Rational {
        let result = a.adding(b)
        Calculator.shared.lastResult = result
        return result
    }

    static func subtract(_ b: Rational, from a: Rational) -> Rational {   // a - b
        let result = a.subtracting(b)
        Calculator.shared.lastResult = result
        return result
    }

    // MARK: - Методи екземпляра (*, /)

    func multiply(_ a: Rational, by b: Rational) -> Rational {
        let result = a.multiplying(by: b)
        lastResult = result
        return result
    }

    func divide(_ a: Rational, by b: Rational) -> Rational {
        let result = a.dividing(by: b)
        lastResult = result
        return result
    }

    // MARK: - Пріоритет операцій (без дужок): * та / виконуються раніше за + та -

    func evaluate(operands: [Rational], operators: [CalculatorOperator]) -> Rational {
        precondition(operands.count == operators.count + 1, "Malformed expression")

        // Прохід 1: * та /
        var values: [Rational] = []
        var lowOperators: [CalculatorOperator] = []
        var current = operands[0]

        for (index, op) in operators.enumerated() {
            let next = operands[index + 1]
            switch op {
            case .multiply:
                current = multiply(current, by: next)
            case .divide:
                current = divide(current, by: next)
            case .plus, .minus:
                values.append(current)
                lowOperators.append(op)
                current = next
            }
        }
        values.append(current)

        // Прохід 2: + та - зліва направо
        var result = values[0]
        for (index, op) in lowOperators.enumerated() {
            let operand = values[index + 1]
            result = (op == .plus) ? Calculator.add(result, to: operand)
                                   : Calculator.subtract(operand, from: result)
        }
        lastResult = result
        return result
    }

    // Вираз із рядка, токени розділені пробілами: "1/2 + 3/4 * 2/3"
    func evaluate(expression: String) -> Rational {
        var operands: [Rational] = []
        var operators: [CalculatorOperator] = []

        for token in expression.split(separator: " ") {
            if let op = CalculatorOperator(rawValue: String(token)) {
                operators.append(op)
            } else {
                operands.append(Rational(string: String(token)))
            }
        }
        return evaluate(operands: operands, operators: operators)
    }
}
