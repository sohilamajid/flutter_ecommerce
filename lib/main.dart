import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_iti/ecommerce/core/config/app_theme.dart';
import 'package:flutter_iti/ecommerce/core/data/storage_local_data_source.dart';
import 'package:flutter_iti/ecommerce/core/presentation/cubit/localization_cubit.dart';
import 'package:flutter_iti/ecommerce/core/presentation/cubit/theme_cubit.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/cubit/signup_cubit.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/view/auth_screen.dart';
import 'package:flutter_iti/ecommerce/features/auth/presentation/view/sign_up_screen.dart';
import 'package:flutter_iti/ecommerce/features/cart/data/models/cart_item.dart';
import 'package:flutter_iti/ecommerce/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:flutter_iti/ecommerce/features/fav/data/models/favourite_item.dart';
import 'package:flutter_iti/ecommerce/features/fav/presentation/cubit/favourite_cubit.dart';
import 'package:flutter_iti/ecommerce/features/onboarding/presentation/view/on_boarding_screen.dart';
import 'package:flutter_iti/ecommerce/features/splash/presentation/view/splash_screen.dart';
import 'package:flutter_iti/ecommerce/features/welcome/presentation/view/welcome_screen.dart';
import 'package:flutter_iti/firebase_options.dart';
import 'package:flutter_iti/widgets/custom_navigation_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await EasyLocalization.ensureInitialized();
  await Hive.initFlutter();
  // Initialize local storage
  await StorageLocalDataSource.init();
  final storage = StorageLocalDataSource.instance;

  // Register Hive adapters
  Hive.registerAdapter(CartItemAdapter());
  Hive.registerAdapter(FavoriteItemAdapter());

  // Open Hive boxes
  await Hive.openBox<CartItem>('cart');
  await Hive.openBox<FavoriteItem>('favorites');

  runApp(EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/lang',
      fallbackLocale: const Locale('en'),
      child: MyApp(storage: storage,)
  ));
}

class MyApp extends StatelessWidget {
  final StorageLocalDataSource storage;

  const MyApp({super.key, required this.storage});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final cartBox = Hive.box<CartItem>('cart');
    final favBox = Hive.box<FavoriteItem>('favorites');
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (_) =>
            LocalizationCubit(storage)
              ..loadLocale()),
            BlocProvider(create: (context) => AuthCubit()),
            BlocProvider(create: (context) => SignUpCubit()),
            BlocProvider(create: (_) => ThemeCubit(storage)..loadTheme()),
            BlocProvider(create: (_) => CartCubit(cartBox)),
            BlocProvider(create: (_) => FavouritesCubit(favBox)),
          ],
          child: BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, themeMode) {
              return GetMaterialApp(
                // theme: ThemeData(fontFamily: 'Titillium_Web'),
                debugShowCheckedModeBanner: false,
                locale: context.locale,
                supportedLocales: context.supportedLocales,
                localizationsDelegates: context.localizationDelegates,
                theme: AppTheme.lightTheme(context.locale),
                darkTheme: AppTheme.darkTheme(context.locale),
                themeMode: themeMode,
                // home: const SplashScreen(),
                initialRoute: '/',
                routes: {
                  '/': (context) => const SplashScreen(),
                  '/welcome': (context) => const WelcomeScreen(),
                  '/onboarding': (context) => const OnBoardingScreen(),
                  '/login': (context) => AuthScreen(),
                  '/signup': (context) => SignUpScreen(),
                  '/home': (context) => CustomNavigationBar(),
                },
              );
            },
          ),
        );
      },
    );
  }
}
