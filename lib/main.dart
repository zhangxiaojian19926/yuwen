import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:yuwen/core/injection/injection.dart';
import 'package:yuwen/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:yuwen/features/poems/presentation/bloc/poems_bloc.dart';
import 'package:yuwen/features/ai_tasks/presentation/bloc/ai_tasks_bloc.dart';
import 'package:yuwen/features/vip/presentation/bloc/vip_bloc.dart';
import 'package:yuwen/shared/pages/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // TDD: 依赖注入在测试中会被 Mock 替换
  await configureDependencies(GetIt.instance);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>()..add(const AuthCheckRequested()),
        ),
        BlocProvider<PoemsBloc>(
          create: (_) => getIt<PoemsBloc>(),
        ),
        BlocProvider<AiTasksBloc>(
          create: (_) => getIt<AiTasksBloc>(),
        ),
        BlocProvider<VipBloc>(
          create: (_) => getIt<VipBloc>(),
        ),
      ],
      child: const ShiCiHuaJingApp(),
    ),
  );
}
