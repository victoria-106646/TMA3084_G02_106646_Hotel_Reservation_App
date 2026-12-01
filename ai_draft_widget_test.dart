
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  Future<void> prepareScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1;

    await tester.pumpWidget(const HotelReservationApp());
    await tester.pumpAndSettle();
  }

  testWidgets('AC1 - Empty Form Validation', (tester) async {
    await prepareScreen(tester);

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please select a check-in date'), findsOneWidget);
    expect(find.text('Please select a check-out date'), findsOneWidget);
    expect(find.text('Please select a room type'), findsOneWidget);
  });

  testWidgets('AC2 - Email Validation', (tester) async {
    await prepareScreen(tester);

    await tester.enterText(
      find.byType(TextFormField).first,
      'Ali Hassan',
    );

    await tester.enterText(
      find.byType(TextFormField).last,
      'invalid-email',
    );

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(
      find.text('Please enter a valid email address'),
      findsOneWidget,
    );
  });

  testWidgets('AC3 - Date Validation', (tester) async {
    await prepareScreen(tester);

    await tester.tap(find.text('Select Check-in date'));
    await tester.pumpAndSettle();

    final tomorrow = DateTime.now().add(const Duration(days: 1));

    if (tomorrow.month != DateTime.now().month) {
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('${tomorrow.day}').last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Select Check-out date'));
    await tester.pumpAndSettle();

    final calendar = tester.widget<CalendarDatePicker>(
      find.byType(CalendarDatePicker),
    );

    expect(
      calendar.firstDate,
      DateTime(
        tomorrow.year,
        tomorrow.month,
        tomorrow.day + 1,
      ),
    );
  });

  testWidgets('AC4 - Successful Booking Confirmation', (tester) async {
    await prepareScreen(tester);

    await tester.enterText(
      find.byType(TextFormField).first,
      'Ali Hassan',
    );

    await tester.enterText(
      find.byType(TextFormField).last,
      'ali@gmail.com',
    );

    await tester.tap(find.text('Select Check-in date'));
    await tester.pumpAndSettle();

    final tomorrow = DateTime.now().add(const Duration(days: 1));

    if (tomorrow.month != DateTime.now().month) {
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('${tomorrow.day}').last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Select Check-out date'));
    await tester.pumpAndSettle();

    final dayAfter = tomorrow.add(const Duration(days: 1));

    if (dayAfter.month != tomorrow.month) {
      await tester.tap(find.byIcon(Icons.chevron_right));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.text('${dayAfter.day}').last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Standard Room').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(find.text('Booking Successful!'), findsOneWidget);
    expect(find.text('Name: Ali Hassan'), findsOneWidget);
    expect(find.text('Email: ali@gmail.com'), findsOneWidget);
    expect(find.textContaining('Total Price: RM'), findsOneWidget);
  });

  testWidgets('AC5 - Room Selection and Price Update', (tester) async {
    await prepareScreen(tester);

    expect(find.text('Price per night: RM0'), findsOneWidget);

    await tester.tap(find.text('Standard Room').first);
    await tester.pumpAndSettle();

    expect(find.text('Price per night: RM150'), findsOneWidget);

    await tester.tap(find.text('Deluxe Room').first);
    await tester.pumpAndSettle();

    expect(find.text('Price per night: RM250'), findsOneWidget);
  });
}
