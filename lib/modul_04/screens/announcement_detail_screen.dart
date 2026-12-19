import 'package:flutter/material.dart';

import '../models/announcement.dart';

class AnnouncementDetailScreen extends StatelessWidget {
  const AnnouncementDetailScreen({
    super.key,
    required this.announcement,
  });

  final Announcement announcement;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Pengumuman'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              announcement.title,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),

            const SizedBox(height: 16),

            Row(
              children: <Widget>[
                Chip(
                  label: Text(announcement.category),
                ),
                const SizedBox(width: 8),
                Text(announcement.date),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              announcement.content,
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge,
            ),

            const SizedBox(height: 24),

            const Divider(),

            const SizedBox(height: 16),

            Text(
              'Penulis',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge,
            ),

            const SizedBox(height: 4),

            Text(announcement.author),

            const SizedBox(height: 16),

            Text(
              'Jumlah dibaca: ${announcement.readCount}',
            ),
          ],
        ),
      ),
    );
  }
}