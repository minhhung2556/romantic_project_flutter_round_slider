import 'dart:math' as math;

import 'package:flutter_round_slider/src/math.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('angle conversion', () {
    test('toRad converts degrees to radians', () {
      expect(toRad(0), 0);
      expect(toRad(180), closeTo(math.pi, 1e-9));
      expect(toRad(90), closeTo(math.pi / 2, 1e-9));
    });

    test('toDegree converts radians to degrees', () {
      expect(toDegree(math.pi), closeTo(180, 1e-9));
      expect(toDegree(math.pi / 2), closeTo(90, 1e-9));
    });

    test('toRad and toDegree are inverse functions', () {
      for (final d in [-270.0, -45.0, 0.0, 30.0, 360.0]) {
        expect(toDegree(toRad(d)), closeTo(d, 1e-9));
      }
    });
  });

  group('abs', () {
    test('returns the positive value', () {
      expect(abs(-3.5), 3.5);
      expect(abs(3.5), 3.5);
      expect(abs(0), 0);
    });
  });

  group('factorial', () {
    test('handles small and large inputs', () {
      expect(factorial(0), 1);
      expect(factorial(1), 1);
      expect(factorial(2), 2);
      expect(factorial(3), 6);
      expect(factorial(5), 120);
    });
  });

  group('rotate', () {
    const origin = Offset(10, 20);

    void expectOffset(Offset actual, Offset expected) {
      expect(actual.dx, closeTo(expected.dx, 1e-9));
      expect(actual.dy, closeTo(expected.dy, 1e-9));
    }

    test('rotating by 0 degrees keeps the point', () {
      expectOffset(
        rotate(const Offset(15, 20), origin, 0),
        const Offset(15, 20),
      );
    });

    test('rotating by 90 degrees turns right into down', () {
      expectOffset(
        rotate(const Offset(15, 20), origin, 90),
        const Offset(10, 25),
      );
    });

    test('rotating by 180 degrees mirrors around the origin', () {
      expectOffset(
        rotate(const Offset(15, 20), origin, 180),
        const Offset(5, 20),
      );
    });

    test('rotating by 360 degrees keeps the point', () {
      expectOffset(
        rotate(const Offset(13, 24), origin, 360),
        const Offset(13, 24),
      );
    });

    test('rotating the origin returns the origin', () {
      expectOffset(rotate(origin, origin, 123), origin);
    });
  });
}
