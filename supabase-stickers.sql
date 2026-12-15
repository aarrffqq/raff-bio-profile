-- Stiker bersama untuk bio profile Raff
-- Jalankan di Supabase SQL Editor pada project raff-bio-profile

create table if not exists public.stickers (
  id uuid primary key default gen_random_uuid(),
  sticker text not null check (char_length(sticker) between 1 and 32),
  x numeric not null check (x >= 0 and x <= 100),
  y numeric not null check (y >= 0 and y <= 100),
  rotation numeric not null default 0 check (rotation >= -180 and rotation <= 180),
  created_at timestamptz not null default now()
);

alter table public.stickers enable row level security;

drop policy if exists "stickers are viewable by everyone" on public.stickers;
create policy "stickers are viewable by everyone"
  on public.stickers for select
  to anon, authenticated
  using (true);

drop policy if exists "anyone can add a sticker" on public.stickers;
create policy "anyone can add a sticker"
  on public.stickers for insert
  to anon, authenticated
  with check (true);

-- Tidak ada policy update/delete untuk publik:
-- pengunjung tidak bisa mengubah/menghapus stiker orang lain.
-- Moderasi (hapus stiker) dilakukan pemilik lewat dashboard Supabase.

-- Aktifkan realtime agar stiker baru langsung muncul di pengunjung lain
alter publication supabase_realtime add table public.stickers;
