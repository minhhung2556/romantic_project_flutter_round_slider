import 'package:flutter_round_slider/flutter_round_slider.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.black,
      body: Center(child: child),
    ),
  );
}

Finder get _paint => find.descendant(
  of: find.byType(RoundSlider),
  matching: find.byType(CustomPaint),
);

void main() {
  group('RoundSlider rendering', () {
    testWidgets('uses the default style size', (tester) async {
      await tester.pumpWidget(
        _wrap(RoundSlider(value: 0.5, onChanged: (_) {})),
      );

      // height = radius * 2 = 300, width = visibleFactor * height = 120
      expect(tester.getSize(_paint.first), const Size(120, 300));
    });

    testWidgets('size follows radius and visibleFactor', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.2,
            onChanged: (_) {},
            style: const RoundSliderStyle(radius: 100, visibleFactor: 0.5),
          ),
        ),
      );

      expect(tester.getSize(_paint.first), const Size(100, 200));
    });

    testWidgets('paints the border circle and every step line', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.5,
            onChanged: (_) {},
            style: const RoundSliderStyle(stepLineCount: 50),
          ),
        ),
      );

      final renderObject = tester.renderObject(_paint.first);
      // The border circle.
      expect(renderObject, paints..circle());
      // stepLineCount + 1 lines.
      expect(renderObject, paintsExactlyCountTimes(#drawLine, 51));
    });

    testWidgets('paints for both alignments', (tester) async {
      for (final alignment in RoundSliderAlignment.values) {
        await tester.pumpWidget(
          _wrap(
            RoundSlider(
              value: 0.5,
              onChanged: (_) {},
              style: RoundSliderStyle(alignment: alignment),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(tester.renderObject(_paint.first), paints..circle());
      }
    });
  });

  group('RoundSlider gestures', () {
    testWidgets('dragging down increases the value (left alignment)', (
      tester,
    ) async {
      final values = <double>[];
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.5,
            onChanged: values.add,
            style: const RoundSliderStyle(alignment: RoundSliderAlignment.left),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(RoundSlider), const Offset(0, 100));
      await tester.pumpAndSettle();

      expect(values, hasLength(1));
      expect(values.single, greaterThan(0.5));
      expect(values.single, lessThanOrEqualTo(1));
    });

    testWidgets('dragging down decreases the value (right alignment)', (
      tester,
    ) async {
      final values = <double>[];
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.5,
            onChanged: values.add,
            style: const RoundSliderStyle(
              alignment: RoundSliderAlignment.right,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(RoundSlider), const Offset(0, 100));
      await tester.pumpAndSettle();

      expect(values, hasLength(1));
      expect(values.single, lessThan(0.5));
      expect(values.single, greaterThanOrEqualTo(0));
    });

    testWidgets('dragging up reverses the direction', (tester) async {
      final values = <double>[];
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.5,
            onChanged: values.add,
            style: const RoundSliderStyle(alignment: RoundSliderAlignment.left),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(RoundSlider), const Offset(0, -100));
      await tester.pumpAndSettle();

      expect(values.single, lessThan(0.5));
    });

    testWidgets('a larger friction changes the value less', (tester) async {
      Future<double> dragWith(double friction) async {
        final values = <double>[];
        await tester.pumpWidget(
          _wrap(
            RoundSlider(
              key: ValueKey(friction),
              value: 0.5,
              onChanged: values.add,
              style: RoundSliderStyle(
                alignment: RoundSliderAlignment.left,
                friction: friction,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await tester.drag(find.byType(RoundSlider), const Offset(0, 100));
        await tester.pumpAndSettle();
        return values.single;
      }

      final soft = await dragWith(2);
      final hard = await dragWith(20);
      expect(soft - 0.5, greaterThan(hard - 0.5));
    });

    testWidgets('the value is clamped to 0...1', (tester) async {
      final values = <double>[];
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0.5,
            onChanged: values.add,
            style: const RoundSliderStyle(alignment: RoundSliderAlignment.left),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(RoundSlider), const Offset(0, 5000));
      await tester.pumpAndSettle();
      expect(values.last, 1.0);

      await tester.drag(find.byType(RoundSlider), const Offset(0, -20000));
      await tester.pumpAndSettle();
      expect(values.last, 0.0);
    });

    testWidgets('a tap keeps the current value', (tester) async {
      final values = <double>[];
      await tester.pumpWidget(
        _wrap(RoundSlider(value: 0.5, onChanged: values.add)),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(RoundSlider));
      await tester.pumpAndSettle();

      // The pan gesture may end without movement; the value must not change.
      for (final v in values) {
        expect(v, 0.5);
      }
    });
  });

  group('RoundSlider value updates', () {
    testWidgets('animates when the value changes and then settles', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(RoundSlider(value: 0, onChanged: (_) {})));
      await tester.pumpAndSettle();

      await tester.pumpWidget(_wrap(RoundSlider(value: 1, onChanged: (_) {})));
      await tester.pump(const Duration(milliseconds: 100));
      expect(tester.hasRunningAnimations, isTrue);

      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);
      expect(tester.takeException(), isNull);
    });

    testWidgets('respects a custom animation duration', (tester) async {
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 0,
            onChanged: (_) {},
            animationDuration: const Duration(milliseconds: 200),
          ),
        ),
      );
      await tester.pumpWidget(
        _wrap(
          RoundSlider(
            value: 1,
            onChanged: (_) {},
            animationDuration: const Duration(milliseconds: 200),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(tester.hasRunningAnimations, isFalse);
    });

    testWidgets('is disposed without errors', (tester) async {
      await tester.pumpWidget(
        _wrap(RoundSlider(value: 0.3, onChanged: (_) {})),
      );
      await tester.pumpWidget(_wrap(const SizedBox()));
      expect(tester.takeException(), isNull);
    });
  });

  group('RoundSlider assertions', () {
    test('value must be within 0...1', () {
      expect(
        () => RoundSlider(value: -0.1, onChanged: (_) {}),
        throwsAssertionError,
      );
      expect(
        () => RoundSlider(value: 1.1, onChanged: (_) {}),
        throwsAssertionError,
      );
    });

    test('style parameters are validated', () {
      expect(() => RoundSliderStyle(stepLineCount: 12), throwsAssertionError);
      expect(() => RoundSliderStyle(stepLineCount: 5), throwsAssertionError);
      expect(() => RoundSliderStyle(visibleFactor: 0), throwsAssertionError);
      expect(() => RoundSliderStyle(visibleFactor: 1.5), throwsAssertionError);
    });
  });

  group('RoundSliderStyle', () {
    test('default values', () {
      const style = RoundSliderStyle();
      expect(style.stepLineCount, 150);
      expect(style.radius, 150.0);
      expect(style.visibleFactor, 0.4);
      expect(style.friction, 5.0);
      expect(style.alignment, RoundSliderAlignment.right);
      expect(style.lineLengths, [10.0, 14.0, 20.0]);
    });

    test('equal styles have the same hashCode', () {
      final a = RoundSliderStyle(lineLengths: [1.0, 2.0, 3.0]);
      final b = RoundSliderStyle(lineLengths: [1.0, 2.0, 3.0]);
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    });

    test('different styles are not equal', () {
      expect(
        const RoundSliderStyle(radius: 100),
        isNot(const RoundSliderStyle(radius: 120)),
      );
      expect(
        const RoundSliderStyle(alignment: RoundSliderAlignment.left),
        isNot(const RoundSliderStyle()),
      );
      expect(
        RoundSliderStyle(glowStops: [0, 0.1, 0.5, 1]),
        isNot(const RoundSliderStyle()),
      );
    });
  });
}
