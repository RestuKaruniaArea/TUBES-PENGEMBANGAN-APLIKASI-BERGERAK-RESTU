import 'package:flutter/material.dart';

import '../main.dart';
import 'absensi_page.dart';

class RiwayatPage extends StatefulWidget {
  const RiwayatPage({super.key});

  static const routeName = '/riwayat';

  @override
  State<RiwayatPage> createState() => _RiwayatPageState();
}

class _RiwayatPageState extends State<RiwayatPage> {
  final List<AttendanceRecord> _records = [
    AttendanceRecord(
      type: AttendanceType.checkIn,
      timestamp: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
      location: 'Kantor Pusat',
      notes: 'Tepat waktu',
    ),
    AttendanceRecord(
      type: AttendanceType.checkOut,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      location: 'Kantor Pusat',
      notes: 'Lembur 1 jam',
    ),
    AttendanceRecord(
      type: AttendanceType.checkIn,
      timestamp: DateTime.now().subtract(const Duration(days: 2, hours: 1)),
      location: 'Onsite Klien',
      notes: 'Meeting pagi',
    ),
  ];

  AttendanceType? _filter;

  @override
  Widget build(BuildContext context) {
    final filtered = _filter == null
        ? _records
        : _records.where((r) => r.type == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Presensi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8,
              children: [
                FilterChip(
                  label: const Text('Semua'),
                  selected: _filter == null,
                  onSelected: (_) => setState(() => _filter = null),
                ),
                FilterChip(
                  label: const Text('Masuk'),
                  selected: _filter == AttendanceType.checkIn,
                  onSelected: (_) =>
                      setState(() => _filter = AttendanceType.checkIn),
                ),
                FilterChip(
                  label: const Text('Pulang'),
                  selected: _filter == AttendanceType.checkOut,
                  onSelected: (_) =>
                      setState(() => _filter = AttendanceType.checkOut),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final record = filtered[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: record.type == AttendanceType.checkIn
                          ? Colors.green.shade100
                          : Colors.orange.shade100,
                      child: Icon(
                        record.type == AttendanceType.checkIn
                            ? Icons.login
                            : Icons.logout,
                        color: record.type == AttendanceType.checkIn
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                    title: Text(record.type == AttendanceType.checkIn
                        ? 'Absensi Masuk'
                        : 'Absensi Pulang'),
                    subtitle: Text(
                      '${formatDateTime(record.timestamp)}\n${record.location}',
                    ),
                    trailing: Text(
                      record.notes,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    isThreeLine: true,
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

class AttendanceRecord {
  AttendanceRecord({
    required this.type,
    required this.timestamp,
    required this.location,
    required this.notes,
  });

  final AttendanceType type;
  final DateTime timestamp;
  final String location;
  final String notes;
}
