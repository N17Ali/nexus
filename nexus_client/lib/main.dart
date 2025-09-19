import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:go_router/go_router.dart';
import 'package:nexus/core/config/url_strategy.dart';
import 'package:nexus/core/config/dependency_injection.dart';
import 'package:nexus/core/config/router.dart';
import 'package:nexus/core/config/theme.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_state.dart';
import 'package:nexus/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';
import 'package:nexus/features/users/presentation/cubit/users_cubit.dart';
import 'package:toastification/toastification.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await setupDI();
  configureUrlStrategy();
  runApp(const NexusApp());
}

class NexusApp extends StatefulWidget {
  const NexusApp({super.key});

  @override
  State<NexusApp> createState() => _NexusAppState();
}

class _NexusAppState extends State<NexusApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = AppRouter(getIt<AuthCubit>()).router;
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (context) => getIt<AuthCubit>()..checkAuthStatus(),
        ),
        BlocProvider(create: (context) => getIt<ThemeCubit>()..loadTheme()),
        BlocProvider(create: (context) => getIt<SitesCubit>()),
        BlocProvider(create: (context) => getIt<ProductionCubit>()),
        BlocProvider(create: (context) => getIt<UsersCubit>()),
        BlocProvider(create: (context) => getIt<DashboardCubit>()),
      ],
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is AuthInitial) {
            context.read<SitesCubit>().reset();
            context.read<ProductionCubit>().reset();
            context.read<UsersCubit>().reset();
            context.read<DashboardCubit>().reset();
          }
        },
        child: BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            return ToastificationWrapper(
              child: MaterialApp.router(
                title: 'Nexus',
                debugShowCheckedModeBanner: false,
                theme: lightTheme,
                darkTheme: darkTheme,
                themeMode: themeMode,
                routerConfig: _router,
                localizationsDelegates: const [
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [Locale('fa', '')],
                locale: const Locale('fa', ''),
              ),
            );
          },
        ),
      ),
    );
  }
}
