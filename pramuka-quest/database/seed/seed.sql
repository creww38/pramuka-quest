-- Seed Data Pramuka Quest

insert into article_categories (name) values
  ('Sejarah Pramuka'), ('Morse'), ('P3K'), ('Survival'),
  ('Navigasi'), ('Tali-temali'), ('Kepemimpinan'), ('Dasa Darma')
on conflict (name) do nothing;

insert into levels (level, name, min_xp) values
  (1, 'Pemula', 0),
  (2, 'Penjelajah', 200),
  (3, 'Pengembara', 500),
  (4, 'Petualang', 1000),
  (5, 'Pramuka Terampil', 1800),
  (6, 'Pramuka Tangguh', 3000),
  (7, 'Pramuka Ahli', 5000),
  (8, 'Pemimpin Muda', 7500),
  (9, 'Sang Penjelajah', 11000),
  (10, 'Master Kepramukaan', 16000)
on conflict (level) do nothing;

insert into achievements (code, name, description, icon, rarity, xp_reward) values
  ('FIRST_CAMP', 'First Camp', 'Menyelesaikan materi perkemahan pertama.', 'FC', 'common', 20),
  ('KNOT_MASTER', 'Knot Master', 'Menyelesaikan 10 materi tali-temali.', 'KM', 'rare', 50),
  ('NAVIGATOR', 'Navigator', 'Menyelesaikan materi navigasi.', 'NV', 'rare', 50),
  ('SURVIVAL_ROOKIE', 'Survival Rookie', 'Menyelesaikan 5 tantangan survival.', 'SR', 'uncommon', 40),
  ('BOOKWORM', 'Bookworm', 'Membaca 20 artikel.', 'BW', 'uncommon', 40),
  ('SKU_STARTER', 'SKU Starter', 'Menyelesaikan 5 SKU.', 'SS', 'rare', 60),
  ('SKU_MASTER', 'SKU Master', 'Menyelesaikan seluruh SKU.', 'SM', 'legendary', 200),
  ('STREAK_7', '7 Day Streak', 'Belajar 7 hari berturut-turut.', '7D', 'rare', 70),
  ('FAST_LEARNER', 'Fast Learner', 'Menyelesaikan 5 quest dalam satu hari.', 'FL', 'epic', 100),
  ('KNOWLEDGE_SCOUT', 'Knowledge Scout', 'Menyelesaikan 50 materi.', 'KS', 'epic', 120)
on conflict (code) do nothing;

insert into quests (type, title, description, xp_reward, target_count, action_key) values
  ('daily', 'Baca 1 artikel', 'Baca artikel apa saja hari ini', 10, 1, 'read_article'),
  ('daily', 'Pelajari 1 SKU', 'Buka dan pelajari 1 SKU', 20, 1, 'learn_sku'),
  ('daily', 'Jawab 5 soal', 'Kerjakan quiz minimal 5 soal', 30, 5, 'answer_quiz'),
  ('daily', 'Pelajari 1 teknik', 'Buka materi teknik Pramuka', 15, 1, 'learn_technique'),
  ('daily', 'Simpul hari ini', 'Latih 1 simpul baru', 15, 1, 'practice_knot'),
  ('weekly', 'Baca 5 artikel', 'Baca 5 artikel minggu ini', 100, 5, 'read_article'),
  ('weekly', 'Selesaikan 3 materi', 'Selesaikan 3 materi', 100, 3, 'complete_material'),
  ('weekly', 'Selesaikan 2 SKU', 'Tuntaskan 2 SKU minggu ini', 150, 2, 'complete_sku'),
  ('weekly', 'Ikuti 1 quiz', 'Kerjakan minimal 1 quiz', 80, 1, 'do_quiz'),
  ('weekly', 'Praktik lapangan', 'Lakukan 1 praktik kepramukaan', 120, 1, 'field_practice')
on conflict do nothing;
