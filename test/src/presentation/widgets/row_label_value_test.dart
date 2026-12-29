import 'package:base_style_sheet/src/presentation/widgets/row_label/row_label_value.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Contact data wraps below the label in $brightness', (
      tester,
    ) async {
      const email = 'maria.aparecida.consultoria.educacional@example.com';
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          home: const Scaffold(
            body: Center(
              child: SizedBox(
                width: 220,
                child: RowLabelValue(
                  stackValue: true,
                  isValueBold: true,
                  label: 'Email',
                  value: email,
                ),
              ),
            ),
          ),
        ),
      );
      final label = find.text('Email');
      final value = find.text(email);
      expect(
        tester.getTopLeft(value).dy,
        greaterThanOrEqualTo(tester.getBottomLeft(label).dy),
      );
      expect(
        tester.getSize(value).height,
        greaterThan(tester.getSize(label).height),
      );
      expect(tester.widget<Text>(value).maxLines, isNull);
    });
  }
}
