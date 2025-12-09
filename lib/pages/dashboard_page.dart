import 'package:flutter/material.dart';

import '../main.dart';
import 'absensi_page.dart';
import 'login_page.dart';
import 'riwayat_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  static const routeName = '/dashboard';

  @override
  Widget build(BuildContext context) {
    final String userEmail =
        ModalRoute.of(context)?.settings.arguments as String? ?? 'Karyawan';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: () => Navigator.pushReplacementNamed(
              context,
              LoginPage.routeName,
            ),
            icon: const Icon(Icons.logout),
            tooltip: 'Keluar',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $userEmail',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Ringkasan presensi hari ini',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: _StatusCard(
                    title: 'Absensi Masuk',
                    status: 'Belum absen',
                    icon: Icons.login,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatusCard(
                    title: 'Absensi Pulang',
                    status: 'Belum absen',
                    icon: Icons.logout,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Menu Cepat',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ActionChip(
                  label: 'Catat Absensi',
                  icon: Icons.schedule,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AbsensiPage.routeName,
                  ),
                ),
                _ActionChip(
                  label: 'Riwayat Presensi',
                  icon: Icons.history,
                  onTap: () => Navigator.pushNamed(
                    context,
                    RiwayatPage.routeName,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _TodayHighlight(
                entries: _demoEntries,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({
    required this.title,
    required this.status,
    required this.icon,
  });

  final String title;
  final String status;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(status, style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayHighlight extends StatelessWidget {
  const _TodayHighlight({required this.entries});

  final List<AttendanceEntry> entries;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Aktivitas Hari Ini',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: entries.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  return ListTile(
                    leading: Icon(
                      entry.type == AttendanceType.checkIn
                          ? Icons.login
                          : Icons.logout,
                      color: entry.type == AttendanceType.checkIn
                          ? Colors.green
                          : Colors.orange,
                    ),
                    title: Text(entry.title),
                    subtitle: Text(formatDateTime(entry.timestamp)),
                    trailing: Text(entry.notes),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum AttendanceType { checkIn, checkOut }

class AttendanceEntry {
  AttendanceEntry({
    required this.title,
    required this.notes,
    required this.timestamp,
    required this.type,
  });

  final String title;
  final String notes;
  final DateTime timestamp;
  final AttendanceType type;
}

final List<AttendanceEntry> _demoEntries = [
  AttendanceEntry(
    title: 'Masuk',
    notes: 'Di kantor',
    timestamp: DateTime.now().subtract(const Duration(hours: 1)),
    type: AttendanceType.checkIn,
  ),
  AttendanceEntry(
    title: 'Pulang',
    notes: 'Shift pagi',
    timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
    type: AttendanceType.checkOut,
  ),
];
