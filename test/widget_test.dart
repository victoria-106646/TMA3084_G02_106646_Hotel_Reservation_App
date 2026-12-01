
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  Future<void> prepareScreen(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;

    await tester.pumpWidget(const HotelReservationApp());
    await tester.pumpAndSettle();
  }

  Future<void> selectDate(
    WidgetTester tester,
    String fieldName,
    DateTime date,
  ) async {
    await tester.tap(find.text('Select $fieldName date'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('${date.day}').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('OK'));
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

    final nameField = find.byType(TextFormField).first;
    final emailField = find.byType(TextFormField).last;

    await tester.enterText(nameField, 'Alex Tan');
    await tester.enterText(emailField, 'invalid-email');

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(
      find.text('Please enter a valid email address'),
      findsOneWidget,
    );
  });

  testWidgets('AC3 - Check-in and Check-out Date Validation',
      (tester) async {
    await prepareScreen(tester);

    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final dayAfterTomorrow = DateTime.now().add(const Duration(days: 2));

    await selectDate(tester, 'Check-in', tomorrow);

    await tester.tap(find.text('Select Check-out date'));
    await tester.pumpAndSettle();

    final calendar = tester.widget<CalendarDatePicker>(
      find.byType(CalendarDatePicker),
    );

    expect(calendar.firstDate.year, dayAfterTomorrow.year);
    expect(calendar.firstDate.month, dayAfterTomorrow.month);
    expect(calendar.firstDate.day, dayAfterTomorrow.day);
  });

  testWidgets('AC4 - Successful Booking Confirmation', (tester) async {
    await prepareScreen(tester);

    final tomorrow = DateTime.now().add(const Duration(days: 1));
    final dayAfterTomorrow = DateTime.now().add(const Duration(days: 2));

    final nameField = find.byType(TextFormField).first;
    final emailField = find.byType(TextFormField).last;

    await tester.enterText(nameField, 'Alex Tan');
    await tester.enterText(emailField, 'alex@gmail.com');

    await selectDate(tester, 'Check-in', tomorrow);
    await selectDate(tester, 'Check-out', dayAfterTomorrow);

    await tester.tap(find.text('Standard Room').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(find.text('Booking Successful!'), findsOneWidget);

    final confirmationDialog = find.byType(AlertDialog);

    expect(
      find.descendant(
        of: confirmationDialog,
        matching: find.text('Name: Alex Tan'),
      ),
      findsOneWidget,
    );

    expect(
      find.descendant(
        of: confirmationDialog,
        matching: find.text('Email: alex@gmail.com'),
      ),
      findsOneWidget,
    );

    expect(
      find.descendant(
        of: confirmationDialog,
        matching: find.text('Room: Standard Room'),
      ),
      findsOneWidget,
    );

    expect(
      find.descendant(
        of: confirmationDialog,
        matching: find.text('Total Price: RM150'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('AC5 - Room Selection and Price Update', (tester) async {
    await prepareScreen(tester);

    // Select Standard Room first.
    await tester.tap(find.text('Standard Room').first);
    await tester.pumpAndSettle();

    expect(find.text('Price per night: RM150'), findsOneWidget);

    // Change selection to Deluxe Room.
    await tester.tap(find.text('Deluxe Room').first);
    await tester.pumpAndSettle();

    expect(find.text('Price per night: RM250'), findsOneWidget);
  });
}
