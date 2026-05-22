import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testimonial/main.dart';

void main() {
  testWidgets('Testimonial app displays correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TestimonialApp());

    // Verify the title is displayed
    expect(find.text('Testimonials'), findsOneWidget);
    expect(find.text('Created by Habibun-najal K. Kayting'), findsOneWidget);
  });
}