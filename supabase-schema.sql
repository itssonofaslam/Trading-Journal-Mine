-- ============================================
-- NQ Journal - Supabase Database Schema
-- Run this in Supabase SQL Editor
-- ============================================

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- ============================================
-- TRADES TABLE
-- ============================================
create table trades (
  id uuid default uuid_generate_v4() primary key,
  user_id uuid references auth.users(id) on delete cascade not null,

  -- Core trade info
  symbol text not null default 'NQ',
  direction text check (direction in ('long', 'short')) not null,
  status text check (status in ('open', 'closed', 'be')) not null default 'closed',
  contracts integer default 1,

  -- Time
  entry_time timestamptz,
  exit_time timestamptz,
  session text,

  -- Price levels
  entry_price numeric,
  exit_price numeric,
  stop_loss numeric,
  take_profit numeric,

  -- Performance
  pnl numeric,
  rr_planned numeric,
  rr_actual numeric,

  -- ICT Analysis
  setup text,
  confluences text[] default '{}',
  htf_bias text check (htf_bias in ('bullish', 'bearish', 'neutral', '')),
  grade text check (grade in ('A+', 'A', 'B', 'C', 'D', '')),

  -- Psychology
  emotion_entry text,
  emotion_exit text,
  mistakes text[] default '{}',

  -- Notes
  notes text,
  lesson text,
  screenshot_url text,
  tags text[] default '{}',

  -- Metadata
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

-- ============================================
-- ROW LEVEL SECURITY
-- ============================================
alter table trades enable row level security;

-- Users can only see and modify their own trades
create policy "Users can view own trades"
  on trades for select
  using (auth.uid() = user_id);

create policy "Users can insert own trades"
  on trades for insert
  with check (auth.uid() = user_id);

create policy "Users can update own trades"
  on trades for update
  using (auth.uid() = user_id);

create policy "Users can delete own trades"
  on trades for delete
  using (auth.uid() = user_id);

-- ============================================
-- AUTO-UPDATE updated_at
-- ============================================
create or replace function update_updated_at()
returns trigger as $$
begin
  new.updated_at = now();
  return new;
end;
$$ language plpgsql;

create trigger trades_updated_at
  before update on trades
  for each row execute function update_updated_at();

-- ============================================
-- INDEXES for performance
-- ============================================
create index trades_user_id_idx on trades(user_id);
create index trades_entry_time_idx on trades(entry_time desc);
create index trades_symbol_idx on trades(symbol);
create index trades_status_idx on trades(status);
