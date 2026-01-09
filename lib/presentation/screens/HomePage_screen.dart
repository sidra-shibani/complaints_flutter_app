import 'package:complaints_app/bussiness/notification_cubit/notify_cubit.dart';
import 'package:complaints_app/const/colors.dart';
import 'package:complaints_app/helper/core/SharedPreferencesHelper.dart';
import 'package:complaints_app/presentation/screens/Notifications_screen.dart';
import 'package:complaints_app/presentation/screens/login_Screen.dart';
import 'package:complaints_app/presentation/widgets/home_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  int _currentIndex = 1;

  late final List<Widget> _pages = [
    ProfileScreen(),
    HomeContent(),
    BlocProvider.value(
      value: context.read<NotificationCubit>(),
      child: NotificationsScreen(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          backgroundColor: AppColors.background,
          elevation: 0,
          actions: [
            IconButton(
              icon: Icon(Icons.logout, color: AppColors.red),
              onPressed: () async {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text("تسجيل الخروج"),
                    content: const Text("هل أنت متأكد من تسجيل الخروج؟?"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(ctx).pop(),
                        child: const Text("لا"),
                      ),
                      TextButton(
                        onPressed: () async {
                          Navigator.of(ctx).pop();

                          await SharedPreferencesHelper.deleteToken();
                          print('✅ Token deleted successfully');

                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => LoginScreen(),
                            ),
                            (Route<dynamic> route) => false,
                          );
                        },
                        child: const Text("نعم"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
        body: _pages[_currentIndex],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.person, color: AppColors.darkBlue),
              label: 'الملف الشخصي',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.home, color: AppColors.darkBlue),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(
                Icons.notification_add_outlined,
                color: AppColors.darkBlue,
              ),
              label: 'الإشعارات',
            ),
          ],
        ),
      ),
    );
  }
}
