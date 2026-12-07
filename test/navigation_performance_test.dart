import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:homestay_app/main.dart';
import 'package:homestay_app/models/room_model.dart';
import 'package:homestay_app/providers/app_provider.dart';
import 'package:homestay_app/screens/customer/about_screen.dart';
import 'package:homestay_app/screens/customer/home_screen.dart';
import 'package:homestay_app/screens/customer/my_bookings_screen.dart';
import 'package:homestay_app/screens/customer/profile_screen.dart';
import 'package:homestay_app/widgets/section_pager.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('tabs mount on demand and retain state when revisited',
      (tester) async {
    await tester.pumpWidget(const HomestayApp());
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen, skipOffstage: false), findsNothing);
    expect(find.byType(MyBookingsScreen, skipOffstage: false), findsNothing);
    expect(find.byType(ProfileScreen, skipOffstage: false), findsNothing);
    final home = tester.state(find.byType(HomeScreen));
    await tester.tap(find.text('Về chúng tôi'));
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen), findsOneWidget);
    final hiddenHome =
        tester.element(find.byType(HomeScreen, skipOffstage: false));
    expect(TickerMode.valuesOf(hiddenHome).enabled, isFalse);
    await tester.tap(find.text('Khám phá'));
    await tester.pumpAndSettle();
    expect(tester.state(find.byType(HomeScreen)), same(home));
    expect(TickerMode.valuesOf(tester.element(find.byType(HomeScreen))).enabled,
        isTrue);
  });

  testWidgets('home ignores unrelated notifications but refreshes room status',
      (tester) async {
    await tester.pumpWidget(const HomestayApp());
    await tester.pumpAndSettle();
    final provider =
        tester.element(find.byType(HomeScreen)).read<AppProvider>();
    final pager = tester.widget(find.byType(SectionPager));
    await provider.login('khach@gmail.com', '123456');
    await tester.pumpAndSettle();
    expect(tester.widget(find.byType(SectionPager)), same(pager));
    provider.setRoomStatus(provider.rooms.first.id, RoomStatus.maintenance);
    await tester.pumpAndSettle();
    expect(tester.widget(find.byType(SectionPager)), isNot(same(pager)));
    expect(tester.takeException(), isNull);
  });
}
