-- Row Level Security

alter table profiles enable row level security;
alter table sku_progress enable row level security;
alter table skk_progress enable row level security;
alter table xp_transactions enable row level security;
alter table user_achievements enable row level security;
alter table user_quests enable row level security;
alter table comments enable row level security;
alter table notifications enable row level security;
alter table evidence enable row level security;
alter table verification enable row level security;

create policy "profiles_self_read" on profiles for select using (auth.uid() = user_id);
create policy "profiles_self_write" on profiles for update using (auth.uid() = user_id);
create policy "sku_progress_self" on sku_progress for all using (auth.uid() = user_id);
create policy "skk_progress_self" on skk_progress for all using (auth.uid() = user_id);
create policy "xp_self_read" on xp_transactions for select using (auth.uid() = user_id);
create policy "ach_self_read" on user_achievements for select using (auth.uid() = user_id);
create policy "quests_self" on user_quests for all using (auth.uid() = user_id);
create policy "notif_self" on notifications for all using (auth.uid() = user_id);
create policy "comments_read" on comments for select using (true);
create policy "comments_write" on comments for insert with check (auth.uid() = user_id);
create policy "evidence_self" on evidence for all using (auth.uid() = user_id);
