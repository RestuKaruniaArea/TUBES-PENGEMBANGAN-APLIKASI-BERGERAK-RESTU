import 'package:flutter/material.dart';

import '../main.dart';

class AbsensiPage extends StatefulWidget {
  const AbsensiPage({super.key});

  static const routeName = '/absensi';

  @override
  State<AbsensiPage> createState() => _AbsensiPageState();
}

class _AbsensiPageState extends State<AbsensiPage> {
  final _formKey = GlobalKey<FormState>();
  AttendanceType _type = AttendanceType.checkIn;
  final _locationController = TextEditingController();
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _locationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final message =
        '${_type == AttendanceType.checkIn ? 'Masuk' : 'Pulang'} dicatat pada ${formatDateTime(now)}';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$message\nLokasi: ${_locationController.text}')),
    );
    _formKey.currentState!.reset();
    setState(() {
      _type = AttendanceType.checkIn;
      _locationController.clear();
      _notesController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Absensi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Catat absensi masuk dan pulang dengan informasi lokasi dan catatan tambahan.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: RadioListTile<AttendanceType>(
                              title: const Text('Masuk'),
                              value: AttendanceType.checkIn,
                              groupValue: _type,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _type = value);
                                }
                              },
                            ),
                          ),
                          Expanded(
                            child: RadioListTile<AttendanceType>(
                              title: const Text('Pulang'),
                              value: AttendanceType.checkOut,
                              groupValue: _type,
                              onChanged: (value) {
                                if (value != null) {
                                  setState(() => _type = value);
                                }
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _locationController,
                        decoration: const InputDecoration(
                          labelText: 'Lokasi saat ini',
                          prefixIcon: Icon(Icons.location_on_outlined),
                          hintText: 'Contoh: Kantor Pusat / Rumah / Onsite',
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Lokasi wajib diisi';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _notesController,
                        decoration: const InputDecoration(
                          labelText: 'Catatan (opsional)',
                          prefixIcon: Icon(Icons.note_alt_outlined),
                        ),
                        minLines: 1,
                        maxLines: 3,
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: _submit,
                        icon: const Icon(Icons.save_alt),
                        label: const Text('Simpan Absensi'),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(48),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
