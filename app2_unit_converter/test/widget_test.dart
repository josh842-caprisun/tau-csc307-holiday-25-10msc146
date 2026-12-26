import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';
import 'package:app2_unit_converter/models/course_record.dart';
import 'package:app2_unit_converter/models/unit_math.dart';

void main() {
  group('UnitMath unit tests', () {
    test('converts Temperature accurately across C, F, and K', () {
      expect(
        UnitMath.convert(
          group: MeasureGroup.temperature,
          value: 0,
          from: '°C',
          to: '°F',
        ),
        closeTo(32.0, 0.0001),
      );
      expect(
        UnitMath.convert(
          group: MeasureGroup.temperature,
          value: 25,
          from: '°C',
          to: 'K',
        ),
        closeTo(298.15, 0.0001),
      );
    });

    test('converts Length and Weight accurately', () {
      expect(
        UnitMath.convert(
          group: MeasureGroup.length,
          value: 1,
          from: 'km',
          to: 'm',
        ),
        closeTo(1000.0, 0.0001),
      );
      expect(
        UnitMath.convert(
          group: MeasureGroup.weight,
          value: 5,
          from: 'kg',
          to: 'g',
        ),
        closeTo(5000.0, 0.0001),
      );
    });
  });

  group('CourseRecord CGPA unit tests', () {
    test('calculates weighted 5.0 GPA and handles empty list', () {
      expect(CourseRecord.computeGpa(const []), 0.0);

      final items = [
        const CourseRecord(id: '1', code: 'CSC 307', units: 3, grade: 'A'),
        const CourseRecord(id: '2', code: 'CSC 301', units: 3, grade: 'B'),
      ];
      expect(CourseRecord.computeGpa(items), closeTo(4.50, 0.0001));
      expect(CourseRecord.standingLabel(4.50), 'First Class');
    });
  });

  group('UtilityToolkitApp widget tests', () {
    testWidgets('updates temperature conversion live and rejects non-numeric input', (
      tester,
    ) async {
      await tester.pumpWidget(const UtilityToolkitApp());
      expect(
        tester
            .widget<Text>(find.byKey(const Key('conversion-result-text')))
            .data,
        '98.6 °F',
      );

      await tester.enterText(
        find.byKey(const Key('converter-value-field')),
        '0',
      );
      await tester.pump();
      expect(
        tester
            .widget<Text>(find.byKey(const Key('conversion-result-text')))
            .data,
        '32 °F',
      );

      await tester.enterText(
        find.byKey(const Key('converter-value-field')),
        'xyz',
      );
      await tester.pump();
      expect(find.text('Invalid number format.'), findsOneWidget);
    });

    testWidgets('validates negative credit units and adds new course', (
      tester,
    ) async {
      await tester.pumpWidget(const UtilityToolkitApp(initialTabIndex: 1));
      expect(find.text('4.67'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('course-code-field')),
        'CSC 311',
      );
      await tester.enterText(
        find.byKey(const Key('course-units-field')),
        '-1',
      );
      await tester.tap(find.byKey(const Key('add-course-button')));
      await tester.pump();
      expect(find.text('1-6 only'), findsOneWidget);

      await tester.enterText(
        find.byKey(const Key('course-units-field')),
        '3',
      );
      await tester.tap(find.byKey(const Key('add-course-button')));
      await tester.pump();

      expect(find.text('CSC 311'), findsOneWidget);
      expect(find.text('4.75'), findsOneWidget);
    });
  });
}
