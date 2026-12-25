-- Pramuka Quest - Initial Schema

create extension if not exists "pgcrypto";

create table if not exists users (
  id uuid primary key default gen_random_uuid(),
  email text unique not null,
  username text unique not null,
  full_name text,
  avatar_url text,
  role text not null default 'user',
  created_at timestamptz default now()
);

create table if not exists profiles (
  user_id uuid primary key references users(id) on delete cascade,
  golongan text not null default 'siaga',
  gugus_depan text,
  bio text,
  xp integer not null default 0,
  level integer not null default 1,
  streak_days integer not null default 0,
  last_active_at timestamptz
);

create table if not exists article_categories (
  id uuid primary key default gen_random_uuid(),
  name text unique not null
);

create table if not exists articles (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  excerpt text,
  content text not null,
  cover_url text,
  author_id uuid references users(id),
  category_id uuid references article_categories(id),
  tags text[] default '{}',
  read_time_minutes integer default 5,
  view_count integer default 0,
  published_at timestamptz default now()
);

create table if not exists article_bookmarks (
  user_id uuid references users(id) on delete cascade,
  article_id uuid references articles(id) on delete cascade,
  created_at timestamptz default now(),
  primary key (user_id, article_id)
);

create table if not exists sku (
  id uuid primary key default gen_random_uuid(),
  golongan text not null,
  number integer not null,
  title text not null,
  description text,
  xp_reward integer default 50
);

create table if not exists sku_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  sku_id uuid references sku(id) on delete cascade,
  status text not null default 'locked',
  progress integer default 0,
  evidence_url text,
  pembina_note text,
  updated_at timestamptz default now(),
  unique (user_id, sku_id)
);

create table if not exists skk (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  name text not null,
  description text,
  level text,
  xp_reward integer default 100
);

create table if not exists skk_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  skk_id uuid references skk(id) on delete cascade,
  status text not null default 'locked',
  progress integer default 0,
  updated_at timestamptz default now(),
  unique (user_id, skk_id)
);

create table if not exists saku_items (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  title text not null,
  content text not null,
  tags text[] default '{}'
);

create table if not exists quiz (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text,
  description text
);

create table if not exists quiz_questions (
  id uuid primary key default gen_random_uuid(),
  quiz_id uuid references quiz(id) on delete cascade,
  question text not null,
  type text not null default 'multiple_choice',
  options jsonb default '[]',
  correct_answer text,
  explanation text
);

create table if not exists quiz_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  quiz_id uuid references quiz(id),
  score integer,
  total integer,
  xp_earned integer default 0,
  created_at timestamptz default now()
);

create table if not exists quests (
  id uuid primary key default gen_random_uuid(),
  type text not null,
  title text not null,
  description text,
  xp_reward integer not null,
  target_count integer default 1,
  action_key text not null
);

create table if not exists user_quests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  quest_id uuid references quests(id) on delete cascade,
  progress integer default 0,
  completed_at timestamptz
);

create table if not exists achievements (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  description text,
  icon text,
  rarity text not null default 'common',
  xp_reward integer default 0
);

create table if not exists user_achievements (
  user_id uuid references users(id) on delete cascade,
  achievement_id uuid references achievements(id) on delete cascade,
  unlocked_at timestamptz default now(),
  primary key (user_id, achievement_id)
);

create table if not exists badges (
  id uuid primary key default gen_random_uuid(),
  code text unique not null,
  name text not null,
  rarity text not null default 'common'
);

create table if not exists levels (
  level integer primary key,
  name text not null,
  min_xp integer not null
);

create table if not exists xp_transactions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  action text not null,
  reference_id uuid,
  amount integer not null,
  reason text,
  created_at timestamptz default now()
);

create table if not exists streaks (
  user_id uuid primary key references users(id) on delete cascade,
  current_days integer default 0,
  best_days integer default 0,
  last_date date,
  rest_days_used integer default 0
);

create table if not exists comments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  article_id uuid references articles(id) on delete cascade,
  content text not null,
  created_at timestamptz default now()
);

create table if not exists notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  title text not null,
  body text,
  read boolean default false,
  created_at timestamptz default now()
);

create table if not exists verification (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  status text not null default 'waiting',
  pembina_id uuid references users(id),
  note text,
  created_at timestamptz default now()
);

create table if not exists evidence (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  target_type text not null,
  target_id uuid not null,
  url text not null,
  note text,
  created_at timestamptz default now()
);

create table if not exists activity_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  action text not null,
  metadata jsonb default '{}',
  created_at timestamptz default now()
);

create table if not exists sync_queue (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references users(id) on delete cascade,
  doc_id text not null,
  payload jsonb not null,
  status text not null default 'pending',
  created_at timestamptz default now()
);

create index if not exists idx_articles_slug on articles(slug);
create index if not exists idx_sku_progress_user on sku_progress(user_id);
create index if not exists idx_skk_progress_user on skk_progress(user_id);
create index if not exists idx_xp_user on xp_transactions(user_id);
create index if not exists idx_activity_user on activity_logs(user_id);
