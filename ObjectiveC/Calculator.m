#import "Calculator.h"

@implementation Calculator

+ (instancetype)sharedCalculator {
    static Calculator *sharedInstance = nil;
    @synchronized (self) {
        if (sharedInstance == nil) {
            sharedInstance = [[self alloc] init];
        }
    }
    return sharedInstance;
}

#pragma mark - Методи класу (+, -)

+ (Rational *)add:(Rational *)a to:(Rational *)b {
    Rational *result = [a adding:b];
    [Calculator sharedCalculator].lastResult = result;
    return result;
}

+ (Rational *)subtract:(Rational *)b from:(Rational *)a {
    Rational *result = [a subtracting:b];
    [Calculator sharedCalculator].lastResult = result;
    return result;
}

#pragma mark - Методи екземпляра (*, /)

- (Rational *)multiply:(Rational *)a by:(Rational *)b {
    Rational *result = [a multiplyingBy:b];
    self.lastResult = result;
    return result;
}

- (Rational *)divide:(Rational *)a by:(Rational *)b {
    Rational *result = [a dividingBy:b];
    self.lastResult = result;
    return result;
}

#pragma mark - Пріоритет операцій

- (Rational *)evaluateTokens:(NSArray *)tokens {
    NSUInteger count = [tokens count];
    if (count == 0 || count % 2 == 0) {
        [NSException raise:NSInvalidArgumentException format:@"Malformed expression"];
    }

    // Прохід 1: виконуємо * та / (вищий пріоритет), + та - відкладаємо
    NSMutableArray *values = [NSMutableArray array];     // Rational
    NSMutableArray *operators = [NSMutableArray array];  // "+" або "-"
    Rational *current = [tokens objectAtIndex:0];

    for (NSUInteger i = 1; i < count; i += 2) {
        NSString *op = [tokens objectAtIndex:i];
        Rational *next = [tokens objectAtIndex:i + 1];

        if ([op isEqualToString:@"*"]) {
            current = [self multiply:current by:next];
        } else if ([op isEqualToString:@"/"]) {
            current = [self divide:current by:next];
        } else {
            [values addObject:current];
            [operators addObject:op];
            current = next;
        }
    }
    [values addObject:current];

    // Прохід 2: виконуємо + та - зліва направо
    Rational *result = [values objectAtIndex:0];
    for (NSUInteger j = 0; j < [operators count]; j++) {
        NSString *op = [operators objectAtIndex:j];
        Rational *operand = [values objectAtIndex:j + 1];
        if ([op isEqualToString:@"+"]) {
            result = [Calculator add:result to:operand];
        } else {
            result = [Calculator subtract:operand from:result];
        }
    }
    self.lastResult = result;
    return result;
}

- (Rational *)evaluateExpression:(NSString *)expression {
    NSArray *operators = @[@"+", @"-", @"*", @"/"];
    NSMutableArray *tokens = [NSMutableArray array];

    for (NSString *part in [expression componentsSeparatedByString:@" "]) {
        if ([part length] == 0) continue;
        if ([operators containsObject:part]) {
            [tokens addObject:part];
        } else {
            [tokens addObject:[Rational rationalFromString:part]];
        }
    }
    return [self evaluateTokens:tokens];
}

@end
