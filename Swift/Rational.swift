// Лабка 4 (Лекція 6), Завдання 1 (Swift): Раціональні числа
// Тільки властивості; копіювання через NSCopying; порівняння через Comparable.

import Foundation

final class Rational: NSObject, NSCopying, Comparable {

    private(set) var numerator: Int
    private(set) var denominator: Int          // завжди > 0 після нормалізації

    var doubleValue: Double {                  // обчислювана властивість
        return Double(numerator) / Double(denominator)
    }

    init(numerator: Int, denominator: Int = 1) {
        precondition(denominator != 0, "Denominator must not be zero")
        var n = numerator
        var d = denominator
        if d < 0 {                             // знак переносимо в чисельник
            n = -n
            d = -d
        }
        let divisor = Rational.gcd(abs(n), d)
        if divisor > 1 {
            n /= divisor
            d /= divisor
        }
        self.numerator = n
        self.denominator = d
        super.init()
    }

    // "3/4" або "5"
    convenience init(string: String) {
        let parts = string.split(separator: "/")
        let n = Int(parts[0]) ?? 0
        let d = parts.count > 1 ? (Int(parts[1]) ?? 1) : 1
        self.init(numerator: n, denominator: d)
    }

    private static func gcd(_ a: Int, _ b: Int) -> Int {
        var x = a
        var y = b
        while y != 0 {
            let r = x % y
            x = y
            y = r
        }
        return x
    }

    // MARK: - Операції (виконує Rational)

    func adding(_ other: Rational) -> Rational {
        return Rational(numerator: numerator * other.denominator + other.numerator * denominator,
                        denominator: denominator * other.denominator)
    }

    func subtracting(_ other: Rational) -> Rational {
        return Rational(numerator: numerator * other.denominator - other.numerator * denominator,
                        denominator: denominator * other.denominator)
    }

    func multiplying(by other: Rational) -> Rational {
        return Rational(numerator: numerator * other.numerator,
                        denominator: denominator * other.denominator)
    }

    func dividing(by other: Rational) -> Rational {
        precondition(other.numerator != 0, "Division by zero")
        return Rational(numerator: numerator * other.denominator,
                        denominator: denominator * other.numerator)
    }

    // MARK: - Порівняння

    static func == (lhs: Rational, rhs: Rational) -> Bool {
        return lhs.numerator == rhs.numerator && lhs.denominator == rhs.denominator
    }

    static func < (lhs: Rational, rhs: Rational) -> Bool {
        // знаменники додатні — порівнюємо "навхрест"
        return lhs.numerator * rhs.denominator < rhs.numerator * lhs.denominator
    }

    override func isEqual(_ object: Any?) -> Bool {
        guard let other = object as? Rational else { return false }
        return self == other
    }

    override var hash: Int {
        return numerator &* 31 &+ denominator
    }

    // MARK: - NSCopying

    func copy(with zone: NSZone? = nil) -> Any {
        return Rational(numerator: numerator, denominator: denominator)
    }

    override var description: String {
        return denominator == 1 ? "\(numerator)" : "\(numerator)/\(denominator)"
    }
}
