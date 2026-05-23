import 'package:auth_storage_firebase/ui/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppTheme se construye sin errores', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(body: Text('Test')),
      ),
    );
    expect(find.text('Test'), findsOneWidget);
  });
}
