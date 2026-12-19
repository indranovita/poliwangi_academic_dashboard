import 'package:flutter/material.dart';

import 'models/course.dart';
import 'widgets/course_card.dart';
import 'widgets/header_banner.dart';

class AcademicDashboardScreen extends StatefulWidget {
  const AcademicDashboardScreen({
    super.key,
    this.themeMode = ThemeMode.light,
    this.onToggleTheme,
  });

  final ThemeMode themeMode;
  final VoidCallback? onToggleTheme;

  @override
  State<AcademicDashboardScreen> createState() =>
      _AcademicDashboardScreenState();
}

class _AcademicDashboardScreenState extends State<AcademicDashboardScreen> {
  static final List<Course> _courses = Course.getSampleCourses();

  String _selectedCategory = 'Semua';

  bool get _isDarkMode => widget.themeMode == ThemeMode.dark;

  List<Course> get _filteredCourses {
    if (_selectedCategory == 'Semua') {
      return _courses;
    }

    return _courses
        .where((course) => course.category == _selectedCategory)
        .toList();
  }

  int get _totalSks {
    return _filteredCourses.fold(0, (total, course) => total + course.sks);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dashboard Akademik TRPL',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(
              _isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
            tooltip: _isDarkMode ? 'Mode Terang' : 'Mode Gelap',
            onPressed: widget.onToggleTheme,
          ),
        ],
      ),

      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= 600) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Expanded(
                    flex: 2,
                    child: SingleChildScrollView(child: HeaderBanner()),
                  ),

                  const SizedBox(width: 20),

                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        _buildFilter(context),
                        const SizedBox(height: 16),

                        Expanded(
                          child: GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                                  maxCrossAxisExtent: 340,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  mainAxisExtent: 240,
                                ),
                            itemCount: _filteredCourses.length,
                            itemBuilder: (context, index) {
                              return CourseCard(
                                course: _filteredCourses[index],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const HeaderBanner(),
              const SizedBox(height: 16),

              _buildFilter(context),

              const SizedBox(height: 16),

              Text(
                'Mata Kuliah (${_filteredCourses.length} Terdaftar)',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              ..._filteredCourses.map((course) => CourseCard(course: course)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilter(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Filter Kategori',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            Wrap(
              spacing: 8,
              children: [
                _filterChip('Semua'),
                _filterChip('Teori'),
                _filterChip('Praktikum'),
              ],
            ),

            const SizedBox(height: 8),

            Text(
              'Total SKS: $_totalSks',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            if (_totalSks > 24) ...[
              const SizedBox(height: 8),
              const Text(
                '⚠️ Peringatan: Total SKS melebihi 24 SKS!',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String category) {
    return FilterChip(
      label: Text(category),
      selected: _selectedCategory == category,
      onSelected: (selected) {
        setState(() {
          _selectedCategory = category;
        });
      },
    );
  }
}
