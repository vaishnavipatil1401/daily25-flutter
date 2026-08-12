import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../core/constants/app_constants.dart';
import '../core/localization/app_localizations.dart';
import '../routes/app_routes.dart';
import 'theme/app_theme.dart';

class Daily25App extends StatelessWidget {
  const Daily25App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: AppConstants.appName,
    theme: appTheme,
    initialRoute: AppRoutes.home,
    onGenerateRoute: AppRoutes.onGenerateRoute,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
  );
}
