import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:presensi_karyawan/main.dart';

void main() {
  testWidgets('App renders login page', (WidgetTester tester) async {
    await tester.pumpWidget(const PresensiApp());

    expect(find.text('Login Presensi'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
