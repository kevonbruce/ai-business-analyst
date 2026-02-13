import 'package:ai_business_analyst/app/theme.dart';
import 'package:ai_business_analyst/ui/scope_of_work_page/cubit/scope_of_work_cubit.dart';
import 'package:ai_business_analyst/ui/scope_of_work_page/view/scope_of_work_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BABotApp extends StatefulWidget {
  const BABotApp({super.key});

  @override
  State<BABotApp> createState() => _BABotAppState();
}

class _BABotAppState extends State<BABotApp> {
  @override
  Widget build(BuildContext context) {
    final theme = MediaQuery.of(context).platformBrightness == Brightness.dark
        ? AppTheme.light()
        : AppTheme.light();

    return MaterialApp(
      title: 'BA Bot',
      theme: theme,
      home: BlocProvider(
        create: (context) => ScopeOfWorkCubit(),
        child: const ScopeOfWorkPage(),
      ),
    );
  }
}
