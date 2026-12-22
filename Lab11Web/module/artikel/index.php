<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Daftar Artikel — Lab10Web</title>
  <link rel="stylesheet" href="../../assets/css/style.css">
</head>
<body>
  <section class="container">
    <h2>Daftar Artikel</h2>

    <div class="controls">
      <div>
        <label for="keyword">Cari artikel</label>
        <input
          type="search"
          id="keyword"
          placeholder="Ketik judul atau isi artikel..."
          autocomplete="off"
        >
      </div>
      <div>
        <label for="per-page">Data per halaman</label>
        <select id="per-page">
          <option value="5">5 data</option>
          <option value="10" selected>10 data</option>
          <option value="20">20 data</option>
        </select>
      </div>
      <div>
        <label for="sort-by">Urutkan</label>
        <select id="sort-by">
          <option value="terbaru" selected>Terbaru</option>
          <option value="terlama">Terlama</option>
        </select>
      </div>
    </div>

    <p id="status" aria-live="polite"></p>
    <div id="article-list"></div>
    <nav id="pagination" aria-label="Navigasi halaman"></nav>
  </section>

  <script src="../../assets/js/artikel-list.js"></script>
</body>
</html>
