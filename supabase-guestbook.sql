-- Buku tamu bersama untuk bio profile Raff
-- Jalankan di Supabase SQL Editor pada project raff-bio-profile

create table if not exists public.guestbook (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(btrim(name)) between 1 and 40),
  message text not null check (char_length(btrim(message)) between 1 and 140),
  created_at timestamptz not null default now()
);

alter table public.guestbook enable row level security;

drop policy if exists "guestbook is viewable by everyone" on public.guestbook;
create policy "guestbook is viewable by everyone"
  on public.guestbook for select
  to anon, authenticated
  using (true);

drop policy if exists "anyone can sign the guestbook" on public.guestbook;
create policy "anyone can sign the guestbook"
  on public.guestbook for insert
  to anon, authenticated
  with check (true);

-- Tidak ada policy update/delete untuk publik:
-- pengunjung tidak bisa mengubah/menghapus pesan orang lain.
-- Moderasi dilakukan pemilik lewat dashboard Supabase.

alter publication supabase_realtime add table public.guestbook;
