
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/main.dart';

void main() {
  testWidgets('StayEase Hotels displays the booking form',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    expect(find.text('StayEase Hotels'), findsOneWidget);
    expect(find.text('Book Your Stay'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email Address'), findsOneWidget);
    expect(find.text('Available Rooms'), findsOneWidget);
    expect(find.text('Book Now'), findsOneWidget);
  });

  testWidgets('Empty booking form displays validation errors',
      (WidgetTester tester) async {
    await tester.pumpWidget(const HotelReservationApp());

    await tester.ensureVisible(find.text('Book Now'));
    await tester.tap(find.text('Book Now'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please select a room type'), findsOneWidget);
    expect(find.text('Please select a check-in date'), findsOneWidget);
    expect(find.text('Please select a check-out date'), findsOneWidget);
  });
}
