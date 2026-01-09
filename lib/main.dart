import 'package:complaints_app/bussiness/Auth_cubit.dart/login_cubit.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/getallcomp_cubit.dart';
import 'package:complaints_app/bussiness/complaint_cubit.dart/update_cubit.dart';
import 'package:complaints_app/bussiness/notification_cubit/notify_cubit.dart';
import 'package:complaints_app/datasource/WebServer/Auth_server.dart';
import 'package:complaints_app/datasource/WebServer/complaint_server.dart';
import 'package:complaints_app/datasource/WebServer/notification_server.dart';
import 'package:complaints_app/datasource/repository/auth_repo.dart';
import 'package:complaints_app/datasource/repository/complaint_repo.dart';
import 'package:complaints_app/datasource/repository/notifications_repo.dart';
import 'package:complaints_app/presentation/screens/login_Screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        //Auth
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<AuthRepository>(
          create: (context) => AuthRepository(context.read<AuthService>()),
        ),

        //complaints
        Provider<ComplaintServer>(create: (_) => ComplaintServer()),
        Provider<ComplaintRepo>(
          create: (context) => ComplaintRepo(context.read<ComplaintServer>()),
        ),
        //notifications
        Provider<NotificationServer>(create: (_) => NotificationServer()),
        Provider<NotificationsRepo>(
          create: (context) =>
              NotificationsRepo(context.read<NotificationServer>()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LoginCubit>(
            create: (context) => LoginCubit(context.read<AuthRepository>()),
          ),
          BlocProvider<MycompCubit>(
            create: (context) =>
                MycompCubit(context.read<ComplaintRepo>())..fetchallcomplaint(),
          ),
          BlocProvider<UpdateCubit>(
            create: (context) => UpdateCubit(context.read<ComplaintRepo>()),
          ),
          BlocProvider<NotificationCubit>(
            create: (context) =>
                NotificationCubit(context.read<NotificationsRepo>())
                  ..fetchallNotification(),
          ),
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: LoginScreen(),
        ),
      ),
    );
  }
}
