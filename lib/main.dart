import 'package:coin_dic/dependency_injectory.dart';
import 'package:coin_dic/features/home/presentation/bloc/search_bloc/search_bloc.dart';
import 'package:coin_dic/utils/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  DependencyInjectory().init();
  runApp(
    BlocProvider(
      create: (_) => SearchBloc(fetchCoinUsecase: getIt()),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routeInformationParser: Routes.routes.routeInformationParser,
      routeInformationProvider: Routes.routes.routeInformationProvider,
      routerDelegate: Routes.routes.routerDelegate,
    );
  }
}
