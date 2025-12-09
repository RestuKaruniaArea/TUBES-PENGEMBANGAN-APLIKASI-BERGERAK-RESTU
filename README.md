# Aplikasi Presensi & Pencatatan Aktivitas Karyawan

Repositori ini disiapkan untuk tugas besar pengembangan aplikasi bergerak berbasis Flutter. Fokusnya adalah aplikasi presensi karyawan yang dilengkapi pencatatan aktivitas harian. Dokumen ini merangkum panduan lingkungan pengembangan memakai Visual Studio Code (VS Code) dan Android Studio, serta cara tunneling dengan ngrok.

## Prasyarat
- Flutter SDK (stabil terbaru).
- Android Studio dengan Android SDK, AVD/emulator, dan platform tools.
- VS Code dengan ekstensi **Flutter** dan **Dart**.
- Git & ngrok.
- Perangkat Android/emulator untuk pengujian.

## Menyiapkan Proyek Flutter
1. Instal Flutter sesuai OS: <https://docs.flutter.dev/get-started/install>.
2. Pastikan `flutter doctor` bersih (selesaikan isu yang dilaporkan).
3. (Opsional) Inisialisasi proyek bila belum ada:
   ```bash
   flutter create presensi_karyawan
   ```
4. Buka folder proyek di VS Code atau Android Studio.

## Konfigurasi VS Code
1. Pasang ekstensi **Flutter** dan **Dart**.
2. Pastikan Android SDK terdeteksi: cek dengan `flutter doctor -v`.
3. Pilih device target di pojok kanan bawah VS Code (emulator/physical device).
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Konfigurasi Android Studio
1. Buka proyek Flutter via **Open an Existing Project**.
2. Cek **SDK Manager**: pastikan versi SDK sesuai target (mis. API 34) dan **Android SDK Platform-Tools** terpasang.
3. Buat emulator di **AVD Manager** jika belum ada.
4. Jalankan dari tab **Run/Debug** atau via terminal bawaan.

## Menghubungkan ke Backend via ngrok
Jika backend lokal perlu diakses oleh aplikasi mobile:
1. Jalankan server backend lokal (contoh di port 8080).
2. Buka terminal lain, jalankan:
   ```bash
   ngrok http 8080
   ```
3. Salin URL publik (mis. `https://xxxx.ngrok-free.app`) dan gunakan sebagai base URL API di aplikasi.
4. Saat emulasi Android, pastikan izin jaringan emulator disetujui; untuk perangkat fisik, sambungkan ke jaringan yang sama atau gunakan URL ngrok.

## Praktik Pengembangan
- Gunakan branch fitur (`feature/nama-fitur`) lalu buat pull request ke main.
- Tambahkan file `.env` atau konfigurasi terpisah untuk URL backend; jangan commit rahasia.
- Sertakan screenshot/rekaman alur presensi (check-in/out) saat menyelesaikan fitur UI.

## Troubleshooting Cepat
- **Device tidak terdeteksi**: aktifkan USB debugging, cek `adb devices`, atau jalankan ulang `adb kill-server && adb start-server`.
- **Masalah dependency**: jalankan `flutter pub get` lalu `flutter clean` jika perlu.
- **Izin lokasi/kamera**: pastikan menambahkan permission di `AndroidManifest.xml` dan menguji pada perangkat nyata jika fitur tidak berfungsi di emulator.

Selamat mengerjakan! Dokumentasi ini bisa diperbarui seiring berkembangnya kebutuhan tugas.

## Cara Menjalankan Aplikasi (lokal)
Ikuti langkah berikut untuk mencoba aplikasi di mesin pengembangan:

1. **Kloning repositori** (jika belum):
   ```bash
   git clone <url-repo> presensi_karyawan
   cd presensi_karyawan
   ```
2. **Pastikan dependensi Flutter terpasang** dan jalankan sinkronisasi:
   ```bash
   flutter pub get
   ```
3. **Siapkan perangkat uji**:
   - Nyalakan emulator dari Android Studio/VS Code, atau
   - Sambungkan perangkat fisik dengan USB debugging aktif lalu pastikan tampil di `adb devices`.
4. **(Opsional) Set URL backend**:
   - Jika memakai ngrok, jalankan `ngrok http 8080` di terminal terpisah dan salin URL publiknya.
   - Tambahkan URL tersebut ke konfigurasi/base URL API di kode atau file `.env` yang dibaca aplikasi.
5. **Jalankan aplikasi**:
   ```bash
   flutter run
   ```
   Pilih device yang muncul di daftar bila diminta. Untuk mode rilis, gunakan `flutter run --release`.
6. **Pengembangan berulang**:
   - Simpan perubahan lalu manfaatkan hot reload (`r` di terminal yang menjalankan `flutter run`).
   - Untuk UI debugging, gunakan Flutter Inspector di VS Code atau Android Studio.

> Catatan: pastikan `flutter doctor` tidak melaporkan error sebelum menjalankan aplikasi. Jika ada dependensi Android yang belum lengkap, selesaikan dulu di Android Studio SDK Manager.
