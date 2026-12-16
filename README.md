# Raff — Bio Profile Name Tag

Halaman bio profile interaktif berbentuk name tag berlanyard. Kartunya bisa ditarik ke segala arah lalu dilepas untuk mengayun dengan fisika pegas, dibalik untuk melihat sisi lucu-lucuannya, dan disentil kalau lagi iseng.

**Live:** https://raff-bio-profile.vercel.app/

## Fitur

- **Name tag bisa ditarik** — tarik kartunya, talinya ikut meregang, lepas dan kartu mengayun balik dengan fisika pegas. Tarik jauh-jauh buat ledakan confetti.
- **Kartu dua sisi** — depan foto + nama Raff, belakang konten lucu-lucuan (statistik iseng, level akses "Teman nongkrong") plus QR code ke halaman ini.
- **Achievement tarikan** — 5× Pemanasan, 10× Atlet Tarik Kartu, 18× Legenda Lanyard.
- **Anti-gravitasi otomatis** — kartu melayang-layang sendiri sejak halaman dibuka.
- **Suara pegas "boing" otomatis** — bunyi pas kartu dilepas.
- **Dinding stiker buku tamu** — pengunjung menempel stiker di buku tamu, tersimpan di Supabase, tetap ada setelah refresh dan bisa dilihat semua pengunjung secara realtime. Publik hanya bisa melihat dan menambah stiker, tidak bisa menghapus punya orang lain.
- **Kode rahasia** — ketik R-A-F-F (atau tap "Edisi terbatas" 4× di HP) buat Edisi Emas.
- **Intro swarm** — kursor-kursor kecil membangun lanyard dan isi halaman mengikuti scroll.
- **Layar loading** — semua proses (font, foto, pemutar musik, buku tamu, stiker, QR) dibereskan dulu sebelum halaman dibuka.
- **Musik latar otomatis** — pemutar YouTube resmi "Cowok Red Flag" (DNA & QoryGore) mulai dari menit 1:50, menyala pada sentuhan pertama, segmennya di-loop.
- **Buku tamu bersama** — tinggalkan stempel nama + pesan dan stiker di dinding tamu; semuanya tersimpan di Supabase, awet setelah refresh, dan terlihat di semua device secara realtime.
- **Mood sesuai hari** — kartu berubah tag-nya mengikuti hari.
- **Tombol Sentil!** — buat yang tangannya gatal.
- **4 pilihan warna tali** — ganti sesuai mood.
- **Mode gelap / terang** — default-nya dark mode, bisa diganti lewat tombol di kanan atas.
- **Section "Tentang aku" & portofolio** — fakta tidak penting dan tempat project iseng (segera hadir).

## Thumbnail link

`og-image.jpg` (1200×630) adalah thumbnail pratinjau saat link dibagikan ke WhatsApp, Instagram, dan platform lain, dirujuk lewat meta Open Graph dan Twitter Card.

## Cara menjalankan

Cukup buka `index.html` di browser. Tidak perlu build, tidak perlu server — semua sudah jadi satu file.

## Teknologi

HTML, CSS, dan JavaScript murni dalam satu file `index.html`, termasuk foto yang sudah tertanam di dalamnya. Stiker dan buku tamu bersama disimpan di Supabase (tabel `stickers` dan `guestbook`, skemanya ada di `supabase-stickers.sql` dan `supabase-guestbook.sql`) dengan Row Level Security: publik hanya boleh membaca dan menambah.

---

© 2026 Raff — Edisi terbatas, cuma ada satu.
