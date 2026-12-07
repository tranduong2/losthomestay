import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/app_provider.dart';
import 'screens/admin/admin_bookings_screen.dart';
import 'screens/admin/admin_cleaning_screen.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/admin_rooms_screen.dart';
import 'screens/admin/admin_schedule_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/customer/about_screen.dart';
import 'screens/customer/home_screen.dart';
import 'screens/customer/my_bookings_screen.dart';
import 'screens/customer/profile_screen.dart';
import 'screens/customer/rooms_screen.dart';
import 'utils/app_theme.dart';

const previewPage = String.fromEnvironment('PAGE', defaultValue: 'home');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = AppProvider();
  if (previewPage.startsWith('admin-')) {
    await provider.login('admin@homestay.com', 'admin123');
  } else if (previewPage != 'login' && previewPage != 'register') {
    await provider.login('khach@gmail.com', '123456');
  }
  runApp(PagePreviewApp(provider: provider, page: previewPage));
}

class PagePreviewApp extends StatelessWidget {
  const PagePreviewApp({super.key, required this.provider, required this.page});

  final AppProvider provider;
  final String page;

  Widget _screen() => switch (page) {
        'login' => const LoginScreen(),
        'register' => const RegisterScreen(),
        'home' => const HomeScreen(),
        'rooms' => const RoomsScreen(),
        'about' => const AboutScreen(),
        'profile' => const ProfileScreen(),
        'my-bookings' => const MyBookingsScreen(),
        'admin-dashboard' => const AdminDashboardScreen(),
        'admin-rooms' => const AdminRoomsScreen(),
        'admin-bookings' => const AdminBookingsScreen(),
        'admin-cleaning' => const AdminCleaningScreen(),
        'admin-schedule' => const AdminScheduleScreen(),
        _ => UnknownPreviewPage(page: page),
      };

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider.value(
        value: provider,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'LOST page preview: $page',
          theme: AppTheme.dark(),
          home: _screen(),
          routes: {
            '/login': (_) => const LoginScreen(),
            '/register': (_) => const RegisterScreen(),
            '/rooms': (_) => const RoomsScreen(),
            '/about': (_) => const AboutScreen(),
            '/profile': (_) => const ProfileScreen(),
          },
        ),
      );
}

class UnknownPreviewPage extends StatelessWidget {
  const UnknownPreviewPage({super.key, required this.page});
  final String page;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: Center(
          child: Text('Không tìm thấy trang preview: $page'),
        ),
      );
}
