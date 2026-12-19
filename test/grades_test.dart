import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:student_grades/main.dart';

void main() {
  testWidgets('Grades update immediately and stay within bounds', (
    tester,
  ) async {
    await tester.pumpWidget(const GradesApp());
    expect(find.text('ממוצע: 68.5'), findsOneWidget);
    expect(find.byIcon(Icons.cancel), findsNWidgets(2));
    Future<void> press(String label, int count) async {
      for (var i = 0; i < count; i++) {
        await tester.tap(find.byTooltip(label));
        await tester.pump();
      }
    }

    await press('הוספת נקודה ליוסף', 1);
    expect(find.text('ממוצע: 68.7'), findsOneWidget);
    expect(find.byIcon(Icons.cancel), findsOneWidget);
    await press('הורדת נקודה ליוסף', 1);
    expect(find.byIcon(Icons.cancel), findsNWidgets(2));
    await press('הוספת נקודה לרים', 5);
    expect(find.text('ציון: 100'), findsOneWidget);
    await press('הורדת נקודה לבן', 44);
    expect(find.text('ציון: 0'), findsOneWidget);
  });
}
