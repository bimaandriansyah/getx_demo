import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:getx_demo/main.dart';
import 'package:getx_demo/modules/counter/controllers/counter_controller.dart';

void main() {
  tearDown(Get.reset);

  test('increment menambah count', () {
    final c = CounterController();
    c.increment();
    expect(c.count.value, 1);
  });

  testWidgets('angka bertambah saat tombol ditekan', (tester) async {
    await tester.pumpWidget(const App());
    expect(find.text('0'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);
  });
}
