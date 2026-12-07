import 'package:material_ui/material_ui.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

import 'components/phone_frame.dart';
import 'screens/catalog/catalog_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const PowerMatchApp());

class PowerMatchApp extends StatelessWidget {
  const PowerMatchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ShadApp(
      title: 'PowerMatch',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      home: const CatalogScreen(),
      builder: (context, child) => PhoneFrame(child: child!),
    );
  }
}
