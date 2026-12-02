-- Digital Theab V2.0 starter schema
create extension if not exists pgcrypto;
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  role text not null default 'customer' check (role in ('customer','admin')),
  created_at timestamptz not null default now()
);
create table if not exists public.templates (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  description text,
  preview_url text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);
create table if not exists public.invitations (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid references auth.users(id) on delete set null,
  template_id uuid references public.templates(id) on delete set null,
  slug text unique not null,
  groom_name text,
  bride_name text,
  event_date timestamptz,
  venue_name text,
  venue_address text,
  map_url text,
  cover_image_url text,
  video_url text,
  details jsonb not null default '{}'::jsonb,
  status text not null default 'pending' check (status in ('draft','pending','approved','rejected')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.templates enable row level security;
alter table public.invitations enable row level security;
create policy "profiles read own" on public.profiles for select using (auth.uid() = id);
create policy "profiles update own" on public.profiles for update using (auth.uid() = id);
create policy "templates visible active" on public.templates for select using (is_active = true);
create policy "customers read own invitations" on public.invitations for select using (auth.uid() = owner_id);
create policy "customers create own invitations" on public.invitations for insert with check (auth.uid() = owner_id);
create policy "customers update own drafts" on public.invitations for update using (auth.uid() = owner_id and status in ('draft','rejected'));
-- Admin-only policies and role provisioning must be configured securely before production launch.
