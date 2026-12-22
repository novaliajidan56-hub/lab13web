# Lab10Web — Praktikum 13 (Testing, Debugging, Evaluasi Performa, Usability & Pagination AJAX)

- **Nama**: Nauvali Ajidan Pratama Putra
- **Kelas**: I252A
- **NIM**: 312510177

## Struktur Folder
- `config.php` — Koneksi database MySQLi (`$db->conn`)
- `config/debug.php` — Contoh konfigurasi error logging untuk pengembangan lokal
- `api/artikel-list.php` — Endpoint API JSON (prepared statement, pagination `LIMIT`/`OFFSET`, pencarian `judul` & `isi`, whitelist `per_page` & `sort`)
- `module/artikel/index.php` — Halaman Daftar Artikel
- `assets/js/artikel-list.js` — Script Fetch API, debounce 350ms, anti-XSS (`textContent`), dan pagination bernomor
- `assets/css/style.css` — Styling antarmuka
- `database/artikel.sql` — Skema tabel & 25 data contoh artikel
- `preview_split_screen.html` — Versi interaktif kode (kiri) & hasil simulasi (kanan) yang bisa dibuka langsung di browser tanpa server

## Cara Menjalankan di Localhost (XAMPP / Laragon)
1. Salin folder `Lab10Web` ke `htdocs/` (XAMPP) atau `www/` (Laragon).
2. Import file `database/artikel.sql` melalui phpMyAdmin atau MySQL CLI.
3. Sesuaikan kredensial database pada `config.php` jika diperlukan.
4. Buka di browser: `http://localhost/Lab10Web/module/artikel/index.php`.
5. Tekan **F12 → Network** untuk melihat request Fetch `api/artikel-list.php` dan respons JSON-nya.
