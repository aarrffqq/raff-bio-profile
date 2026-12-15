# Raff — Bio Profile Name Tag

Halaman bio profile interaktif berbentuk name tag berlanyard. Kartunya bisa ditarik ke segala arah lalu dilepas untuk mengayun dengan fisika pegas, dibalik untuk melihat sisi lucu-lucuannya, dan disentil kalau lagi iseng.

**Live:** https://aarrffqq.github.io/raff-bio-profile/

## Fitur

- **Name tag bisa ditarik** — tarik kartunya, talinya ikut meregang, lepas dan kartu mengayun balik dengan fisika pegas. Tarik jauh-jauh buat ledakan confetti.
- **Kartu dua sisi** — depan foto + nama Raff, belakang konten lucu-lucuan (statistik iseng, level akses "Teman nongkrong") plus QR code ke halaman ini.
- **Achievement tarikan** — 5× Pemanasan, 10× Atlet Tarik Kartu, 18× Legenda Lanyard.
- **Mode anti-gravitasi** — kartu melayang-layang sendiri.
- **Suara pegas "boing"** — bunyi pas kartu dilepas, bisa dimatikan.
- **Stiker tempel bersama** — tempel stiker di kartu dan stikernya tersimpan di Supabase, jadi tetap ada setelah refresh dan bisa dilihat semua pengunjung secara realtime. Publik hanya bisa melihat dan menambah stiker, tidak bisa menghapus punya orang lain.
- **Kode rahasia** — ketik R-A-F-F (atau tap "Edisi terbatas" 4× di HP) buat Edisi Emas.
- **Unduh kartu PNG** — wallpaper 1080×1920, stiker yang nempel ikut tergambar.
- **Buku tamu iseng** — tinggalkan stempel kunjungan.
- **Mood sesuai hari** — kartu berubah tag-nya mengikuti hari.
- **Tombol Sentil!** — buat yang tangannya gatal.
- **4 pilihan warna tali** — ganti sesuai mood.
- **Mode gelap / terang** — default-nya dark mode, bisa diganti lewat tombol di kanan atas.
- **Section "Tentang aku" & portofolio** — fakta tidak penting dan tempat project iseng (segera hadir).

## Cara menjalankan

Cukup buka `index.html` di browser. Tidak perlu build, tidak perlu server — semua sudah jadi satu file.

## Teknologi

HTML, CSS, dan JavaScript murni dalam satu file `index.html`, termasuk foto yang sudah tertanam di dalamnya. Stiker bersama disimpan di Supabase (tabel `stickers`, skemanya ada di `supabase-stickers.sql`) dengan Row Level Security: publik hanya boleh membaca dan menambah.

---

© 2026 Raff — Edisi terbatas, cuma ada satu.
