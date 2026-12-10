// Лабка 4 (Лекція 6), Завдання 1 (Objective-C): Раціональні числа
// Тільки властивості (без явних iVar-ів), копіювання через NSCopying.

#import <Foundation/Foundation.h>

@interface Rational : NSObject <NSCopying>

@property (nonatomic, assign) NSInteger numerator;      // чисельник
@property (nonatomic, assign) NSInteger denominator;    // знаменник (завжди > 0 після нормалізації)
@property (nonatomic, readonly) double doubleValue;     // обчислювана властивість

- (instancetype)initWithNumerator:(NSInteger)numerator denominator:(NSInteger)denominator;
+ (instancetype)rationalWithNumerator:(NSInteger)numerator denominator:(NSInteger)denominator;
+ (instancetype)rationalFromString:(NSString *)string;  // "3/4" або "5"

// Самі арифметичні операції виконує Rational
- (Rational *)adding:(Rational *)other;
- (Rational *)subtracting:(Rational *)other;
- (Rational *)multiplyingBy:(Rational *)other;
- (Rational *)dividingBy:(Rational *)other;

// Порівняння
- (NSComparisonResult)compare:(Rational *)other;
- (BOOL)isEqualToRational:(Rational *)other;

@end
