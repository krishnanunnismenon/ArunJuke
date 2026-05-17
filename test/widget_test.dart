import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:arunjuke/main.dart';
import 'package:arunjuke/providers/auth_provider.dart';
import 'package:arunjuke/services/locale_service.dart';
import 'package:arunjuke/services/theme_service.dart';
import 'package:arunjuke/services/subsonic_service.dart';
import 'package:arunjuke/services/storage_service.dart';

void main() {
  testWidgets('App should build', (WidgetTester tester) async {
    final subsonic = SubsonicService();
    final storage = StorageService();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<LocaleService>(create: (_) => LocaleService()),
          ChangeNotifierProvider<ThemeService>(create: (_) => ThemeService()),
          ChangeNotifierProvider<AuthProvider>(
            create: (_) => AuthProvider(subsonic, storage),
          ),
        ],
        child: const ArunJukeApp(),
      ),
    );
    expect(find.byType(ArunJukeApp), findsOneWidget);
  });
}
