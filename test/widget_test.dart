import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_3/main.dart';

void main() {
  testWidgets('Student Profile App loads correctly',
      (WidgetTester tester) async {

    // Build the Student Profile application
    await tester.pumpWidget(const StudentProfileApp());

    // Check if the main title is displayed
    expect(find.text('Student Profile'), findsOneWidget);

    // Check if the student's name is displayed
    expect(
      find.text('Jhon Michael D. Fabiala'),
      findsOneWidget,
    );

    // Check if the course is displayed
    expect(
      find.text('Bachelor of Science in Information Technology'),
      findsOneWidget,
    );

    // Check if academic information is displayed
    expect(
      find.text('Academic Information'),
      findsOneWidget,
    );

    // Check if the interactive button exists
    expect(
      find.text('Show More'),
      findsOneWidget,
    );
  });
}