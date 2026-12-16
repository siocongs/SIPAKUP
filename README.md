# SIPAKUP — Sistem Informasi Parkir Kendaraan Universitas Pancasila

SIPAKUP adalah aplikasi web untuk mendukung pengelolaan layanan parkir kendaraan di lingkungan Universitas Pancasila. Aplikasi dibangun menggunakan **CodeIgniter 4**, PHP, dan MySQL/MariaDB.

> Proyek ini dikembangkan untuk tugas mata kuliah Pemrograman Berbasis Web (PBW), Kelompok 5.

## Fitur utama

- Portal dan autentikasi Civitas, Mitra, Admin Parkir Fakultas, dan Manager Parkir.
- Dashboard pengguna untuk melihat lokasi/kapasitas dan melakukan reservasi parkir.
- Dashboard Admin Parkir Fakultas untuk memvalidasi kendaraan masuk dan menyelesaikan proses kendaraan keluar.
- Dashboard Manager untuk memantau operasional, mengelola lokasi/kapasitas, serta mengelola akun petugas.
- Pencatatan waktu masuk/keluar, durasi, status, dan biaya parkir.
- Laporan transaksi dengan filter dan fitur cetak.
- Validasi input, session per peran, dan perlindungan CSRF CodeIgniter.

## Teknologi

- PHP 8.2 atau lebih baru
- CodeIgniter 4.7.x
- MySQL atau MariaDB
- Composer 2.x
- Apache/Nginx atau PHP development server

Ekstensi PHP yang diperlukan mencakup `intl`, `mbstring`, dan `mysqli`.

## Struktur repository

```text
SIPAKUP/
├── app/                 # Controllers, Models, Services, Views, Config
├── public/              # Document root aplikasi dan aset publik
├── database/
│   ├── schema.sql       # Skema database instalasi baru
│   └── migrations/      # Skrip perubahan untuk upgrade database lama
├── tests/               # Unit, feature, dan end-to-end tests
├── writable/            # Log, cache, session, dan file runtime
├── composer.json
├── composer.lock
├── .env.example
├── phpunit.dist.xml
└── spark
```

## Instalasi lokal

1. Clone repository dan masuk ke folder proyek:

   ```bash
   git clone https://github.com/siocongs/SIPAKUP.git
   cd SIPAKUP
   ```

2. Pasang dependency PHP:

   ```bash
   composer install
   ```

3. Buat file konfigurasi lokal:

   ```bash
   cp .env.example .env
   ```

4. Buat database MySQL bernama `sipakup`, lalu impor **sekali** file `database/schema.sql` melalui phpMyAdmin atau MySQL CLI:

   ```bash
   mysql -u root -p < database/schema.sql
   ```

   Sesuaikan `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER`, dan `DB_PASS` pada `.env` dengan konfigurasi MySQL lokal.

5. Jalankan aplikasi:

   ```bash
   php spark serve --host 127.0.0.1 --port 8080
   ```

6. Buka <http://127.0.0.1:8080/>.

### Akun awal Manager

Skema database menyediakan akun Manager awal:

- Username: `admin`
- Password: `admin123`

**Penting:** akun ini hanya untuk pengembangan/instalasi lokal. Segera ganti password atau nonaktifkan akun awal sebelum aplikasi dipublikasikan. Jangan gunakan kredensial contoh pada hosting.

## Konfigurasi hosting

- Arahkan document root web server ke folder `public/`, bukan ke root repository.
- Atur `.env` dengan `CI_ENVIRONMENT = production`, `app.baseURL` memakai URL HTTPS yang benar, dan kredensial database produksi.
- Pastikan folder `writable/` dapat ditulis oleh user proses web server.
- Jangan unggah file `.env`, dump database berisi data pengguna, log, cache, session, atau folder `vendor/` hasil lokal ke repository publik.
- Aktifkan HTTPS dan gunakan password Manager yang kuat sebelum membuka akses publik.

## Database dan migration

`database/schema.sql` adalah **satu-satunya file skema untuk instalasi database baru**. File tersebut membuat database `sipakup`, tabel yang digunakan aplikasi, lokasi parkir awal, dan akun Manager awal.

Skrip di `database/migrations/` merupakan perubahan bertahap untuk database versi sebelumnya. Jangan jalankan semua migration secara otomatis setelah mengimpor `schema.sql`; beberapa migration menambahkan kolom/tabel yang sudah tersedia pada skema terbaru. Backup database dan periksa versi/struktur database sebelum menerapkan migration pada instalasi lama.

## Pengujian

Jalankan unit dan feature tests dengan:

```bash
composer test
```

End-to-end tests menggunakan Playwright. Pasang dependency Node.js dengan `npm install`, jalankan aplikasi di alamat yang diharapkan oleh test, lalu:

```bash
npm run test:e2e
```

Pengujian end-to-end yang membutuhkan akun fixture harus diberi kredensial khusus pengujian. Jangan menggunakan akun atau data produksi.

## Kontribusi dan pengembangan

Gunakan branch fitur untuk perubahan, lakukan pengujian sebelum membuat pull request, dan jangan commit file `.env` atau data pribadi pengguna.

## Anggota Kelompok 5

1. Bryan Ananda Saputra Hulu
2. Dheka Airlangga
3. Farhan Ridwan Badhawi
4. Muhamad Bachtiar

---

**SIPAKUP — Sistem Informasi Parkir Kendaraan Universitas Pancasila**
