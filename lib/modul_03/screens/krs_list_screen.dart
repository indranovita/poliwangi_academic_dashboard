import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/krs_course.dart';
import '../providers/krs_provider.dart';

class KrsListScreen extends ConsumerStatefulWidget {
  const KrsListScreen({super.key});

  @override
  ConsumerState<KrsListScreen> createState() => _KrsListScreenState();
}

class _KrsListScreenState extends ConsumerState<KrsListScreen> {
  int? _filterSks;
  bool _sortAscending = true;
  bool _isOpeningForm = false;

  // Membuka form tambah dengan simulasi loading 700 ms.
  Future<void> _bukaFormTambah() async {
    setState(() {
      _isOpeningForm = true;
    });

    await Future.delayed(const Duration(milliseconds: 700));

    if (!mounted) return;

    setState(() {
      _isOpeningForm = false;
    });

    if (!mounted) return;

    await context.push('/modul-03/add');
  }

  @override
  Widget build(BuildContext context) {
    final krsList = ref.watch(krsProvider);
    final totalSks = ref.watch(totalSksProvider);

    // Salinan list agar data asli Riverpod tidak dimutasi.
    final displayedCourses = [...krsList];

    // Filter berdasarkan SKS.
    if (_filterSks != null) {
      displayedCourses.retainWhere((course) => course.sks == _filterSks);
    }

    // Sorting berdasarkan kode mata kuliah.
    displayedCourses.sort((a, b) {
      final comparison = a.code.compareTo(b.code);

      return _sortAscending ? comparison : -comparison;
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Rencana Studi (KRS) TRPL'),
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: totalSks > 24
                  ? Colors.red
                  : Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(
              '$totalSks / 24 SKS',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),

      body: krsList.isEmpty
          ? _buildEmptyState(context)
          : Column(
              children: [
                _buildFilterAndSortBar(),

                Expanded(
                  child: displayedCourses.isEmpty
                      ? _buildFilterEmptyState()
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                          itemCount: displayedCourses.length,
                          itemBuilder: (context, index) {
                            final course = displayedCourses[index];

                            return Card(
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                leading: CircleAvatar(
                                  backgroundColor: const Color(0xFFE0F2FE),
                                  foregroundColor: const Color(0xFF0284C7),
                                  child: Text(
                                    '${course.sks}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                title: Text(
                                  course.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${course.code} • ${course.lecturer}',
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.delete_outline,
                                    color: Colors.redAccent,
                                  ),
                                  onPressed: () {
                                    _showDeleteConfirmDialog(
                                      context,
                                      ref,
                                      course,
                                    );
                                  },
                                ),
                                onTap: () {
                                  context.push(
                                    '/modul-03/detail/${course.code}',
                                    extra: course,
                                  );
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _isOpeningForm ? null : _bukaFormTambah,
        backgroundColor: const Color(0xFF0284C7),
        foregroundColor: Colors.white,
        icon: _isOpeningForm
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : const Icon(Icons.add),
        label: Text(_isOpeningForm ? 'Memuat...' : 'Tambah MK'),
      ),
    );
  }

  Widget _buildFilterAndSortBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Row(
        children: [
          Expanded(
            child: DropdownButtonFormField<int?>(
              initialValue: _filterSks,
              decoration: const InputDecoration(
                labelText: 'Filter SKS',
                prefixIcon: Icon(Icons.filter_list),
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
              items: [
                const DropdownMenuItem<int?>(
                  value: null,
                  child: Text('Semua SKS'),
                ),
                ...List.generate(6, (index) {
                  final sks = index + 1;

                  return DropdownMenuItem<int?>(
                    value: sks,
                    child: Text('$sks SKS'),
                  );
                }),
              ],
              onChanged: (value) {
                setState(() {
                  _filterSks = value;
                });
              },
            ),
          ),

          const SizedBox(width: 8),

          IconButton.filledTonal(
            tooltip: _sortAscending ? 'Urutkan Z-A' : 'Urutkan A-Z',
            onPressed: () {
              setState(() {
                _sortAscending = !_sortAscending;
              });
            },
            icon: const Icon(Icons.sort_by_alpha),
          ),

          const SizedBox(width: 4),

          IconButton(
            tooltip: 'Reset filter dan sorting',
            onPressed: () {
              setState(() {
                _filterSks = null;
                _sortAscending = true;
              });
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.school_outlined, size: 64, color: Color(0xFF94A3B8)),
          const SizedBox(height: 16),
          const Text(
            'Belum Ada Mata Kuliah Terpilih',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF334155),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Silakan tambahkan mata kuliah ke kartu rencana studi Anda.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF64748B), fontSize: 13),
          ),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _isOpeningForm ? null : _bukaFormTambah,
            icon: _isOpeningForm
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.add),
            label: Text(_isOpeningForm ? 'Memuat...' : 'Tambah Mata Kuliah'),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.filter_alt_off, size: 56, color: Color(0xFF94A3B8)),
          const SizedBox(height: 12),
          Text(
            'Tidak ada mata kuliah $_filterSks SKS',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () {
              setState(() {
                _filterSks = null;
              });
            },
            child: const Text('Tampilkan Semua'),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmDialog(
    BuildContext context,
    WidgetRef ref,
    KrsCourse course,
  ) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Mata Kuliah?'),
        content: Text(
          'Yakin ingin membatalkan pengambilan '
          '"${course.name}" (${course.sks} SKS)?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              ref.read(krsProvider.notifier).hapusMataKuliah(course.code);

              Navigator.pop(ctx);

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Mata kuliah ${course.name} berhasil dihapus.'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
