// Calculator — Singleton. Відповідає за виклик операцій над Rational та за пріоритет виконання.
// "+" і "-" — методи КЛАСУ, "*" і "/" — методи ЕКЗЕМПЛЯРА.

#import <Foundation/Foundation.h>
#import "Rational.h"

@interface Calculator : NSObject

@property (nonatomic, retain) Rational *lastResult;     // результат останньої операції

+ (instancetype)sharedCalculator;                       // Singleton

// Методи класу
+ (Rational *)add:(Rational *)a to:(Rational *)b;              // a + b
+ (Rational *)subtract:(Rational *)b from:(Rational *)a;       // a - b

// Методи екземпляра
- (Rational *)multiply:(Rational *)a by:(Rational *)b;          // a * b
- (Rational *)divide:(Rational *)a by:(Rational *)b;            // a / b

// Обчислення виразу з урахуванням пріоритету (* і / раніше за + і -, без дужок).
// tokens: Rational на парних позиціях, рядки-оператори "+", "-", "*", "/" на непарних.
- (Rational *)evaluateTokens:(NSArray *)tokens;
// Те саме з рядка, токени розділені пробілами, напр. @"1/2 + 3/4 * 2/3"
- (Rational *)evaluateExpression:(NSString *)expression;

@end
