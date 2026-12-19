import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/krs_course.dart';
import '../providers/krs_provider.dart';
import '../screens/krs_list_screen.dart';
import '../screens/add_krs_screen.dart';
import '../screens/course_detail_screen.dart';

// Konfigurasi Router Deklaratif GoRouter untuk Modul 03

final modul03Router = GoRouter(
  initialLocation: '/modul-03',
  routes: [
    GoRoute(
      path: '/modul-03',
      builder: (context, state) => const KrsListScreen(),
      routes: [
        GoRoute(path: 'add', builder: (context, state) => const AddKrsScreen()),
        GoRoute(
          path: 'detail/:code',
          builder: (context, state) {
            final code = state.pathParameters['code'] ?? '';

            // Ambil data dari extra jika navigasi berasal dari daftar KRS
            final extraCourse = state.extra as KrsCourse?;

            // Kalau extra kosong (misalnya saat deep link),
            // cari mata kuliah berdasarkan kode
            final courses = ProviderScope.containerOf(context)
                .read(krsProvider);

            final course =
                extraCourse ??
                courses.cast<KrsCourse?>().firstWhere(
                  (c) => c?.code.toUpperCase() == code.toUpperCase(),
                  orElse: () => null,
                );

            return CourseDetailScreen(courseCode: code, course: course);
          },
        ),
      ],
    ),
  ],
);
