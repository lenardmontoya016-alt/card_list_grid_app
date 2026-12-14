import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:card_list_grid_app/main.dart';

void main() {
  testWidgets('Renders modules and toggles GridView and ListView',
          (WidgetTester tester) async {
        await tester.pumpWidget(const StudyResourceApp());

        expect(find.text('UI & Flutter Modules'), findsOneWidget);
        expect(find.text('Flutter Layouts & Flex'), findsOneWidget);

        await tester.tap(find.byIcon(Icons.grid_view_rounded));
        await tester.pumpAndSettle();

        expect(find.byIcon(Icons.view_list_rounded), findsOneWidget);
      });
}