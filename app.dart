import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notesmedia/bindings/general_bindings.dart';
import 'package:notesmedia/features/authentication/controllers/auth_controller.dart';
import 'package:notesmedia/features/home/providers/home_provider.dart';
import 'package:notesmedia/features/profile/%20provider/theme_provider.dart';
import 'package:notesmedia/routes/app_routes.dart';
import 'package:notesmedia/routes/routes.dart';
import 'package:notesmedia/utils/theme/theme.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthController>.value(
          value: Get.put(AuthController()), // Reuse GetX instance
        ),
        ChangeNotifierProvider<PreferenceProvider>.value(
          value: Get.put(PreferenceProvider()), // Reuse GetX instance
        ),
        ChangeNotifierProvider(create: (_) => ThemeProvider()), // Add ThemeProvider
      ],
      child: Consumer<ThemeProvider>( // Consumer to rebuild on theme change
        builder: (context, themeProvider, child) {
          return GetMaterialApp(
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode, // Use themeMode from provider
            theme: TAppTheme.lightTheme,
            darkTheme: TAppTheme.darkTheme,
            initialBinding: GeneralBindings(),
            getPages: AppRoutes.pages,
            initialRoute: TRoutes.authWrapper,
          );
        },
      ),
    );
  }
}
