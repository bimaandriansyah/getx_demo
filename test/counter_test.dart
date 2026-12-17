import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:getx_demo/main.dart';

void main() {
  testWidgets('angka bertambah saat tombol ditekan', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
