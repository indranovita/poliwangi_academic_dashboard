import 'package:flutter_test/flutter_test.dart';
import 'package:poliwangi_academic_dashboard/modul_03/modul_03_app.dart';

void main() {
  testWidgets('Modul 3 dapat berjalan', (WidgetTester tester) async {
    await tester.pumpWidget(const Modul03App());

    expect(find.byType(Modul03App), findsOneWidget);
  });
}
