CREATE DATABASE IF NOT EXISTS lab10web CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE lab10web;

CREATE TABLE IF NOT EXISTS artikel (
  id INT AUTO_INCREMENT PRIMARY KEY,
  judul VARCHAR(255) NOT NULL,
  isi TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO artikel (judul, isi) VALUES
('Pengantar Pemrograman Web Berbasis PHP dan MySQL', 'Pelajari fondasi arsitektur client-server, pemrosesan request HTTP, serta pengelolaan basis data relasional.'),
('Memeriksa CORS pada Frontend dan Backend Berbeda Origin', 'Konfigurasikan header Access-Control-Allow-Origin secara selektif jika aplikasi klien dan API berada pada domain berbeda.'),
('Mereset Halaman ke 1 Saat Kata Kunci Berubah', 'Jika pengguna berada di halaman akhir lalu mengganti pencarian, reset currentPage = 1 agar hasil tidak menunjuk halaman kosong.'),
('Struktur Folder Modular untuk Aplikasi Web PHP', 'Pisahkan endpoint api/, aset frontend assets/js/, dan tampilan module/artikel/ agar pemeliharaan proyek lebih rapi.'),
('Menguji Kasus Batas Pencarian Kosong dan Tidak Cocok', 'Pastikan saat kata kunci dihapus seluruh data tampil kembali, dan pesan data tidak ditemukan muncul bila hasil kosong.'),
('Pengelolaan Data CRUD Terstruktur pada Modul Artikel', 'Pisahkan logika Create, Read, Update, dan Delete dengan konfirmasi penghapusan agar mencegah kehilangan data.'),
('Merancang Pesan Validasi Form yang Informatif', 'Pesan kesalahan yang jelas membantu pengguna memperbaiki input tanpa membocorkan detail teknis backend.'),
('Aksesibilitas Status Dinamis dengan aria-live Polite', 'Atribut aria-live pada elemen status membantu pembaca layar mengumumkan perubahan jumlah data hasil pencarian AJAX.'),
('Dasar Autentikasi Sesi PHP pada Lab10Web', 'Lindungi halaman dashboard dan endpoint sensitif dengan pengecekan $_SESSION serta akhiri sesi secara bersih saat logout.'),
('Whitelist Kolom Pengurutan untuk Query ORDER BY', 'Hindari memasukkan input pengguna langsung ke klausa ORDER BY; petakan opsi melalui daftar whitelist.'),
('Mengatasi Error JSON Parse pada Response API', 'Pastikan file config.php tidak mencetak spasi, HTML, atau PHP notice sebelum header Content-Type: application/json.'),
('Membedakan Error 401 Unauthorized dan 403 Forbidden', 'Kode 401 menandakan pengguna belum terautentikasi, sedangkan 403 berarti sesi valid namun hak akses tidak mencukupi.'),
('Memahami Alur Fetch API dan Async Await', 'Fetch API memungkinkan permintaan HTTP asynchronous di JavaScript tanpa memuat ulang seluruh halaman web.'),
('Validasi Input Sisi Server untuk Parameter Halaman', 'Gunakan filter_input dengan FILTER_VALIDATE_INT agar parameter page tidak valid kembali ke halaman 1.'),
('Evaluasi Usability dengan Skenario Tugas Pengguna', 'Amati minimal tiga responden menjalankan tugas inti tanpa diarahkan langkah demi langkah.'),
('Konfigurasi Log Error PHP di Lingkungan Pengembangan', 'Aktifkan display_errors saat debugging lokal, namun matikan di server produksi agar informasi sensitif tidak bocor.'),
('Regression Testing Setelah Perbaikan Bug', 'Setelah kode diperbaiki, jalankan ulang test case yang gagal beserta fitur lain yang berpotensi terdampak.'),
('Menyusun Test Case Fungsional dan Nonfungsional', 'Setiap test case harus memiliki kondisi awal, langkah uji, hasil yang diharapkan, hasil aktual, serta status PASS atau FAIL.'),
('Evaluasi Performa Web Menggunakan Lighthouse', 'Audit performa pada kondisi jaringan yang konsisten untuk mengamati waktu muat dan peluang optimasi.'),
('Panduan Debugging Tab Network di Chrome DevTools', 'Periksa URL, query string, HTTP status code, durasi, dan pastikan response mentah benar-benar JSON.'),
('Penanganan Error Konsisten pada Endpoint API PHP', 'Gunakan blok try-catch dengan Throwable, catat detail error via error_log, dan kembalikan HTTP 500 beserta JSON rapi.'),
('Prepared Statement MySQLi untuk Mencegah SQL Injection', 'Parameter pencarian LIKE, LIMIT, dan OFFSET wajib di-bind menggunakan bind_param.'),
('Keamanan DOM: Mengapa textContent Lebih Aman dari innerHTML', 'Menggunakan textContent memastikan string dari server ditampilkan sebagai teks biasa, bukan script HTML.'),
('Menerapkan Debounce 350ms pada Pencarian AJAX', 'Debounce menunda pengiriman request Fetch API sampai pengguna berhenti mengetik sejenak.'),
('Optimasi Pagination dengan LIMIT dan OFFSET di MySQL', 'Membatasi jumlah record per respons JSON mencegah browser dan database kelebihan beban saat data berkembang.');
