import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'pages/absensi_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/login_page.dart';
import 'pages/riwayat_page.dart';

void main() {
  runApp(const PresensiApp());
}

class PresensiApp extends StatelessWidget {
  const PresensiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Presensi Karyawan',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: LoginPage.routeName,
      routes: {
        LoginPage.routeName: (context) => const LoginPage(),
        DashboardPage.routeName: (context) => const DashboardPage(),
        AbsensiPage.routeName: (context) => const AbsensiPage(),
        RiwayatPage.routeName: (context) => const RiwayatPage(),
      },
    );
  }
}

String formatDateTime(DateTime dateTime) {
  return DateFormat('EEEE, d MMM y HH:mm', 'id_ID').format(dateTime);
}
