import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:yuwen/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:yuwen/features/auth/presentation/pages/login_page.dart';
import 'package:yuwen/features/poems/presentation/pages/home_page.dart';

class ShiCiHuaJingApp extends StatelessWidget {
  const ShiCiHuaJingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '诗词画境',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF8C42),
          brightness: Brightness.light,
        ),
        fontFamily: 'PingFang SC',
      ),
      home: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is Authenticated) {
            return const HomePage();
          }
          return const LoginPage();
        },
      ),
    );
  }
}
