#import "Rational.h"

static NSInteger greatestCommonDivisor(NSInteger a, NSInteger b) {
    a = (a < 0) ? -a : a;
    b = (b < 0) ? -b : b;
    while (b != 0) {
        NSInteger remainder = a % b;
        a = b;
        b = remainder;
    }
    return a;
}

@implementation Rational

- (instancetype)initWithNumerator:(NSInteger)numerator denominator:(NSInteger)denominator {
    self = [super init];
    if (self) {
        if (denominator == 0) {
            [NSException raise:NSInvalidArgumentException format:@"Denominator must not be zero"];
        }
        self.numerator = numerator;
        self.denominator = denominator;
        [self normalize];
    }
    return self;
}

+ (instancetype)rationalWithNumerator:(NSInteger)numerator denominator:(NSInteger)denominator {
    return [[self alloc] initWithNumerator:numerator denominator:denominator];
}

+ (instancetype)rationalFromString:(NSString *)string {
    NSArray *parts = [string componentsSeparatedByString:@"/"];
    NSInteger numerator = [[parts objectAtIndex:0] integerValue];
    NSInteger denominator = ([parts count] > 1) ? [[parts objectAtIndex:1] integerValue] : 1;
    return [self rationalWithNumerator:numerator denominator:denominator];
}

// Скорочення дробу та перенесення знака в чисельник
- (void)normalize {
    if (self.denominator < 0) {
        self.numerator = -self.numerator;
        self.denominator = -self.denominator;
    }
    NSInteger divisor = greatestCommonDivisor(self.numerator, self.denominator);
    if (divisor > 1) {
        self.numerator = self.numerator / divisor;
        self.denominator = self.denominator / divisor;
    }
}

- (double)doubleValue {
    return (double)self.numerator / (double)self.denominator;
}

#pragma mark - Операції

- (Rational *)adding:(Rational *)other {
    NSInteger n = self.numerator * other.denominator + other.numerator * self.denominator;
    NSInteger d = self.denominator * other.denominator;
    return [Rational rationalWithNumerator:n denominator:d];
}

- (Rational *)subtracting:(Rational *)other {
    NSInteger n = self.numerator * other.denominator - other.numerator * self.denominator;
    NSInteger d = self.denominator * other.denominator;
    return [Rational rationalWithNumerator:n denominator:d];
}

- (Rational *)multiplyingBy:(Rational *)other {
    return [Rational rationalWithNumerator:self.numerator * other.numerator
                               denominator:self.denominator * other.denominator];
}

- (Rational *)dividingBy:(Rational *)other {
    if (other.numerator == 0) {
        [NSException raise:NSInvalidArgumentException format:@"Division by zero"];
    }
    return [Rational rationalWithNumerator:self.numerator * other.denominator
                               denominator:self.denominator * other.numerator];
}

#pragma mark - Порівняння

- (NSComparisonResult)compare:(Rational *)other {
    // знаменники додатні, тому достатньо порівняти "навхрест"
    NSInteger left = self.numerator * other.denominator;
    NSInteger right = other.numerator * self.denominator;
    if (left < right) return NSOrderedAscending;
    if (left > right) return NSOrderedDescending;
    return NSOrderedSame;
}

- (BOOL)isEqualToRational:(Rational *)other {
    return [self compare:other] == NSOrderedSame;
}

- (BOOL)isEqual:(id)object {
    if (self == object) return YES;
    if (![object isKindOfClass:[Rational class]]) return NO;
    return [self isEqualToRational:object];
}

- (NSUInteger)hash {
    return (NSUInteger)(self.numerator * 31 + self.denominator);
}

#pragma mark - NSCopying

- (id)copyWithZone:(NSZone *)zone {
    return [[[self class] allocWithZone:zone] initWithNumerator:self.numerator
                                                    denominator:self.denominator];
}

- (NSString *)description {
    if (self.denominator == 1) {
        return [NSString stringWithFormat:@"%ld", (long)self.numerator];
    }
    return [NSString stringWithFormat:@"%ld/%ld", (long)self.numerator, (long)self.denominator];
}

@end
