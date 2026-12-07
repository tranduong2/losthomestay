import 'package:flutter_test/flutter_test.dart';
import 'package:homestay_app/models/booking_model.dart';
import 'package:homestay_app/providers/app_provider.dart';

void main() {
  test('live base provider starts without demo data', () {
    final provider = AppProvider(useMockData: false);
    addTearDown(provider.dispose);
    expect(provider.rooms, isEmpty);
    expect(provider.users, isEmpty);
    expect(provider.discounts, isEmpty);
    expect(provider.bookings, isEmpty);
  });

  test('booking history sorts newest first without changing shared order', () {
    final provider = AppProvider();
    addTearDown(provider.dispose);
    provider.currentUser = provider.users.first;
    BookingModel booking(String id, int createdDay, {String? userId}) =>
        BookingModel(
          id: id,
          roomId: 'R001',
          roomName: 'Room',
          userId: userId ?? provider.currentUser!.id,
          userName: 'Guest',
          checkIn: DateTime(2026, 9, 20),
          checkOut: DateTime(2026, 9, 22),
          guests: 1,
          subtotal: 100,
          discountPercent: 0,
          total: 100,
          createdAt: DateTime(2026, 9, createdDay),
          paymentMethod: 'cash',
        );
    provider.bookings
      ..clear()
      ..addAll([
        booking('middle', 2),
        booking('other-user', 4, userId: 'another-user'),
        booking('newest', 3),
        booking('oldest', 1),
      ]);
    expect(
        provider.myBookings.map((b) => b.id), ['newest', 'middle', 'oldest']);
    expect(provider.bookings.first.id, 'middle');
    provider.bookings.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    expect(
        provider.myBookings.map((b) => b.id), ['newest', 'middle', 'oldest']);
    provider.currentUser = null;
    expect(provider.myBookings, isEmpty);
  });

  test('stay calendar includes arrival, excludes departure and cancellation',
      () {
    final provider = AppProvider();
    addTearDown(provider.dispose);
    final booking = provider.bookings.first;
    booking.status = BookingStatus.confirmed;
    provider.bookings
      ..clear()
      ..add(booking);
    expect(provider.bookingsOnDate(booking.checkIn), [booking]);
    expect(
        provider.bookingsOnDate(booking.checkIn.add(const Duration(hours: 12))),
        [booking]);
    expect(
        provider
            .bookingsOnDate(booking.checkOut.subtract(const Duration(days: 1))),
        [booking]);
    expect(provider.bookingsOnDate(booking.checkOut), isEmpty);
    expect(
        provider
            .bookingsOnDate(booking.checkIn.subtract(const Duration(days: 1))),
        isEmpty);
    booking.status = BookingStatus.cancelled;
    expect(provider.bookingsOnDate(booking.checkIn), isEmpty);
  });
}
