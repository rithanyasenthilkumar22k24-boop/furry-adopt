import 'package:material_ui/material_ui.dart';

import 'routes/app_routes.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatelessWidget {
  const RainWaterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FurryAdopt',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: AppRoutes.welcome,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
