// Збірка (macOS, ARC за замовчуванням):
//   clang -fobjc-arc -framework Foundation main.m Rational.m Calculator.m -o rational && ./rational

#import <Foundation/Foundation.h>
#import "Rational.h"
#import "Calculator.h"

int main(int argc, const char *argv[]) {
    @autoreleasepool {
        Rational *a = [Rational rationalWithNumerator:1 denominator:2];
        Rational *b = [Rational rationalWithNumerator:3 denominator:4];
        NSLog(@"a = %@, b = %@", a, b);

        // Скорочення та нормалізація знака
        NSLog(@"6/8 -> %@, 2/-4 -> %@", [Rational rationalWithNumerator:6 denominator:8],
              [Rational rationalWithNumerator:2 denominator:-4]);

        // Копіювання
        Rational *copyOfA = [a copy];
        NSLog(@"copy of a = %@ (той самий об'єкт: %@, рівні: %@)", copyOfA,
              (copyOfA == a) ? @"так" : @"ні", [copyOfA isEqualToRational:a] ? @"так" : @"ні");

        // Порівняння
        NSComparisonResult cmp = [a compare:b];
        NSLog(@"a ? b -> %@", cmp == NSOrderedAscending ? @"a < b" : (cmp == NSOrderedSame ? @"a == b" : @"a > b"));

        // Singleton
        Calculator *calc1 = [Calculator sharedCalculator];
        Calculator *calc2 = [Calculator sharedCalculator];
        NSLog(@"Singleton: calc1 == calc2 -> %@", (calc1 == calc2) ? @"так" : @"ні");

        // Базові операції
        NSLog(@"a + b = %@", [Calculator add:a to:b]);            // методи класу
        NSLog(@"a - b = %@", [Calculator subtract:b from:a]);
        NSLog(@"a * b = %@", [calc1 multiply:a by:b]);            // методи екземпляра
        NSLog(@"a / b = %@", [calc1 divide:a by:b]);

        // Пріоритет операцій (без дужок)
        NSArray *expressions = @[@"1/2 + 3/4 * 2/3",
                                 @"1/2 - 1/3 / 1/6",
                                 @"3/4 * 2/3 + 1/2 * 1/4 - 1/8",
                                 @"1/2 + 1/3 + 1/6"];
        for (NSString *expression in expressions) {
            NSLog(@"%@ = %@", expression, [calc1 evaluateExpression:expression]);
        }
        NSLog(@"lastResult = %@", calc1.lastResult);

        // Ділення на нуль
        @try {
            [calc1 divide:a by:[Rational rationalWithNumerator:0 denominator:1]];
        } @catch (NSException *exception) {
            NSLog(@"Помилка: %@", exception.reason);
        }
    }
    return 0;
}
