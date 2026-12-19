import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:poliwangi_academic_dashboard/modul_03/modul_03_app.dart';
import 'package:poliwangi_academic_dashboard/modul_03/models/krs_course.dart';
import 'package:poliwangi_academic_dashboard/modul_03/providers/krs_provider.dart';

void main() {
  group('Modul 03 - KRS & State Management', () {
    test('daftar mata kuliah awal minimal 5', () {
      final container = ProviderContainer();

      addTearDown(container.dispose);

      final courses = container.read(krsProvider);

      expect(courses.length, greaterThanOrEqualTo(5));
    });

    test('kode mata kuliah duplikat ditolak', () {
      final container = ProviderContainer();

      addTearDown(container.dispose);

      final courses = container.read(krsProvider);
      final coursePertama = courses.first;

      final result = container
          .read(krsProvider.notifier)
          .tambahMataKuliah(
            KrsCourse(
              code: coursePertama.code,
              name: 'Mata Kuliah Duplikat',
              lecturer: 'Dosen Test',
              sks: 3,
            ),
          );

      expect(result, false);
    });

    test('total SKS tidak boleh melebihi 24', () {
      final container = ProviderContainer();

      addTearDown(container.dispose);

      final result = container
          .read(krsProvider.notifier)
          .tambahMataKuliah(
            const KrsCourse(
              code: 'TRPL999',
              name: 'Mata Kuliah Test',
              lecturer: 'Dosen Test',
              sks: 10,
            ),
          );

      expect(result, false);
    });

    testWidgets('halaman KRS menampilkan judul dan daftar mata kuliah', (
      tester,
    ) async {
      await tester.pumpWidget(const Modul03App());

      await tester.pumpAndSettle();

      expect(find.text('Rencana Studi (KRS) TRPL'), findsOneWidget);

      expect(find.text('Pemrograman Perangkat Bergerak'), findsOneWidget);
    });
  });
}
