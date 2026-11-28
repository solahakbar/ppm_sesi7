import 'package:flutter_test/flutter_test.dart';
import 'package:nusa_kampus/app.dart';
import 'package:nusa_kampus/config/dependencies.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('NusaKampus menampilkan halaman Beranda',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: buildProviders(),
        child: const NusaKampusApp(),
      ),
    );

    await tester.pumpAndSettle(
      const Duration(seconds: 3),
    );

    expect(find.text('NusaKampus'), findsOneWidget);
    expect(find.text('Kuliah Hari Ini'), findsOneWidget);
  });
}
