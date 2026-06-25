import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_pulsa/main.dart';

void main() {
  testWidgets('Aplikasi berhasil dibuka', (WidgetTester tester) async {
    await tester.pumpWidget(const PulsaApp());
    expect(find.text('LOGIN'), findsWidgets);
  });
}
