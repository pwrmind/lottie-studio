-- ============================================================================
-- 🦸 КОМИКС «МЕЖДУ ВСТРЕЧАМИ» — СУПЕРГЕРОЙСКИЙ ПОРТРЕТ В 6 КАДРАХ
-- Формат: 540x960 (9:16), 60 fps, длительность 24.0 с
-- Логика: Общий план -> Скольжение камеры по 6 панелям -> Анимация строго в фокусе
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 24.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- СЛОЙ 1: БУМАЖНЫЙ ЛИСТ И ЖУРНАЛЬНАЯ ШАПКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l1_paper',    'rect', 270, 480, 540, 960, '#F5F1E6', 0, 100),
  ('l1_brand_bg', 'rect', 118, 45,  196, 38,  '#0B0D12', 3, 100),
  ('l1_issue_bg', 'rect', 478, 45,  76,  38,  '#D32F2F', 3, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('l1_brand_txt', 'text', 'МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 118, 53, 17, '#F5F1E6', 100),
  ('l1_topic_txt', 'text', 'МАСКА СИЛЫ',      'Oswald', 330, 53, 17, '#0B0D12', 100),
  ('l1_issue_txt', 'text', '#04',             'Oswald', 478, 53, 17, '#FFFFFF', 100);

-- ============================================================================
-- СЛОЙ 2: ТУШЕВАЯ ОСНОВА СЕТКИ (КОСЫЕ РАЗДЕЛИТЕЛИ КАДРОВ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l2_ink_grid', 'rect', 270, 506, 504, 872, '#0B0D12', 0, 100);

-- ============================================================================
-- СЛОЙ 3: 6 СКОШЕННЫХ ПАНЕЛЕЙ КОМИКСА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_bg', 'path', 94,  218,   140, 290, '#27242C', 100, 'M0 0 L140 0 L140 290 L0 282 Z'),
  ('s2_bg', 'path', 344, 227,   344, 308, '#BAE6FD', 100, 'M0 0 L344 0 L344 308 L0 290 Z'),
  ('s3_bg', 'path', 185, 510,   322, 292, '#FECACA', 100, 'M0 0 L322 18 L322 292 L0 292 Z'),
  ('s4_bg', 'path', 435, 522.5, 162, 267, '#E0F2FE', 100, 'M0 0 L162 8 L162 267 L0 267 Z'),
  ('s5_bg', 'path', 105, 800,   162, 272, '#FDE68A', 100, 'M0 0 L162 0 L162 272 L0 272 Z'),
  ('s6_bg', 'path', 355, 800,   322, 272, '#0B0D12', 100, 'M0 0 L322 0 L322 272 L0 272 Z');

-- ============================================================================
-- СЛОЙ 4: ПОСЛОЙНЫЕ ПОРТРЕТЫ ГЕРОЯ В КАЖДОЙ СЦЕНЕ
-- ============================================================================

-- --- КАДР 1: НАСТОРОЖЕННОСТЬ (x: 94, y: 175) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_cape',  'path', 94, 222, 128, 44, '#D32F2F', 100, 'M0 24 Q34 0 64 14 Q94 0 128 24 L128 44 L0 44 Z'),
  ('s1_hood',  'path', 94, 174, 76,  92, '#FBBF24', 100, 'M38 0 C64 0 74 22 72 52 C70 76 56 92 38 92 C20 92 6 76 4 52 C2 22 12 0 38 0 Z'),
  ('s1_mask',  'path', 94, 162, 78,  52, '#67E8F9', 100, 'M2 0 L14 26 L39 34 L64 26 L76 0 L74 38 L58 50 L39 44 L20 50 L4 38 Z'),
  ('s1_face',  'path', 94, 194, 44,  44, '#F3C6A5', 100, 'M4 4 L40 4 L36 34 L22 44 L8 34 Z'),
  ('s1_brow',  'path', 94, 172, 62,  24, '#18181B', 100, 'M2 6 L31 16 L60 6 L56 22 L31 24 L6 22 Z');
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('s1_eye_l', 'ellipse', 81,  176, 15, 9, '#FFFFFF', 100),
  ('s1_eye_r', 'ellipse', 107, 176, 15, 9, '#FFFFFF', 100),
  ('s1_pup_l', 'ellipse', 79,  176, 6,  6, '#0B0D12', 100),
  ('s1_pup_r', 'ellipse', 105, 176, 6,  6, '#0B0D12', 100);
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s1_mouth', 'rect', 94, 206, 20, 4, '#18181B', 2, 100);

-- --- КАДР 2: ТРЕВОГА ПОД МАСКОЙ (x: 344, y: 185) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s2_cape',  'path', 344, 236, 176, 52,  '#D32F2F', 100, 'M0 28 Q48 0 88 18 Q128 0 176 28 L176 52 L0 52 Z'),
  ('s2_hood',  'path', 344, 180, 92,  110, '#FBBF24', 100, 'M46 0 C78 0 90 26 88 62 C86 90 68 110 46 110 C24 110 6 90 4 62 C2 26 14 0 46 0 Z'),
  ('s2_mask',  'path', 344, 166, 94,  62,  '#67E8F9', 100, 'M2 0 L18 32 L47 40 L76 32 L92 0 L90 46 L70 60 L47 52 L24 60 L4 46 Z'),
  ('s2_face',  'path', 344, 204, 52,  52,  '#F3C6A5', 100, 'M4 4 L48 4 L44 40 L26 52 L8 40 Z'),
  ('s2_brow',  'path', 344, 176, 74,  28,  '#18181B', 100, 'M4 16 L37 6 L70 16 L66 26 L37 18 L8 26 Z'),
  ('s2_sweat', 'path', 398, 152, 14,  22,  '#0284C7', 100, 'M7 0 C7 0 14 9 14 15 A7 7 0 1 1 0 15 C0 9 7 0 7 0 Z');
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('s2_eye_l', 'ellipse', 328, 184, 18, 14, '#FFFFFF', 100),
  ('s2_eye_r', 'ellipse', 360, 184, 18, 14, '#FFFFFF', 100),
  ('s2_pup_l', 'ellipse', 328, 184, 6,  6,  '#0B0D12', 100),
  ('s2_pup_r', 'ellipse', 360, 184, 6,  6,  '#0B0D12', 100);
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s2_mouth', 'rect', 344, 218, 22, 11, '#18181B', 6, 100);

-- --- КАДР 3: ГНЕВ И НАПРЯЖЕНИЕ (x: 185, y: 472) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s3_cape',  'path', 185, 524, 184, 54,  '#D32F2F', 100, 'M0 28 Q50 0 92 18 Q134 0 184 28 L184 54 L0 54 Z'),
  ('s3_hood',  'path', 185, 466, 94,  112, '#FBBF24', 100, 'M47 0 C80 0 92 26 90 64 C88 92 70 112 47 112 C24 112 6 92 4 64 C2 26 14 0 47 0 Z'),
  ('s3_mask',  'path', 185, 452, 96,  64,  '#67E8F9', 100, 'M2 0 L18 32 L48 42 L78 32 L94 0 L92 48 L72 62 L48 54 L24 62 L4 48 Z'),
  ('s3_face',  'path', 185, 490, 54,  54,  '#F3C6A5', 100, 'M4 4 L50 4 L46 42 L27 54 L8 42 Z'),
  ('s3_brow',  'path', 185, 464, 76,  30,  '#18181B', 100, 'M2 4 L38 22 L74 4 L70 26 L38 30 L6 26 Z'),
  ('s3_spark', 'path', 248, 434, 28,  32,  '#EF4444', 100, 'M14 0 L0 18 L12 18 L8 32 L28 14 L14 14 Z');
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('s3_eye_l', 'ellipse', 169, 470, 18, 9,  '#FFFFFF', 100),
  ('s3_eye_r', 'ellipse', 201, 470, 18, 9,  '#FFFFFF', 100),
  ('s3_pup_l', 'ellipse', 171, 470, 7,  7,  '#0B0D12', 100),
  ('s3_pup_r', 'ellipse', 199, 470, 7,  7,  '#0B0D12', 100);
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_mouth', 'rect', 185, 504, 32, 11, '#FFFFFF', 3, 100);

-- --- КАДР 4: УСТАЛОСТЬ И УЯЗВИМОСТЬ (x: 435, y: 478) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s4_cape',  'path', 435, 526, 134, 44, '#D32F2F', 100, 'M0 24 Q36 0 67 14 Q98 0 134 24 L134 44 L0 44 Z'),
  ('s4_hood',  'path', 435, 476, 80,  96, '#FBBF24', 100, 'M40 0 C68 0 78 22 76 54 C74 78 58 96 40 96 C22 96 6 78 4 54 C2 22 12 0 40 0 Z'),
  ('s4_mask',  'path', 435, 464, 82,  54, '#67E8F9', 100, 'M2 0 L15 26 L41 34 L67 26 L80 0 L78 40 L60 52 L41 46 L22 52 L4 40 Z'),
  ('s4_face',  'path', 435, 496, 46,  46, '#F3C6A5', 100, 'M4 4 L42 4 L38 36 L23 46 L8 36 Z'),
  ('s4_brow',  'path', 435, 474, 66,  24, '#18181B', 100, 'M4 16 L33 6 L62 16 L58 24 L33 16 L8 24 Z');
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('s4_eye_l', 'ellipse', 421, 480, 16, 10, '#FFFFFF', 100),
  ('s4_eye_r', 'ellipse', 449, 480, 16, 10, '#FFFFFF', 100),
  ('s4_pup_l', 'ellipse', 421, 482, 6,  6,  '#0B0D12', 100),
  ('s4_pup_r', 'ellipse', 449, 482, 6,  6,  '#0B0D12', 100),
  ('s4_tear',  'ellipse', 415, 488, 6,  9,  '#0284C7', 100);
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s4_mouth', 'rect', 435, 510, 18, 4, '#18181B', 2, 100);

-- --- КАДР 5: ПРИНЯТИЕ И СПОКОЙСТВИЕ (x: 105, y: 760) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s5_cape',  'path', 105, 810, 136, 46, '#D32F2F', 100, 'M0 24 Q36 0 68 14 Q100 0 136 24 L136 46 L0 46 Z'),
  ('s5_hood',  'path', 105, 760, 80,  96, '#FBBF24', 100, 'M40 0 C68 0 78 22 76 54 C74 78 58 96 40 96 C22 96 6 78 4 54 C2 22 12 0 40 0 Z'),
  ('s5_mask',  'path', 105, 748, 82,  54, '#67E8F9', 100, 'M2 0 L15 26 L41 34 L67 26 L80 0 L78 40 L60 52 L41 46 L22 52 L4 40 Z'),
  ('s5_face',  'path', 105, 780, 46,  46, '#F3C6A5', 100, 'M4 4 L42 4 L38 36 L23 46 L8 36 Z'),
  ('s5_brow',  'path', 105, 756, 66,  22, '#18181B', 100, 'M4 10 L33 10 L62 10 L58 20 L33 20 L8 20 Z');
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('s5_eye_l', 'ellipse', 91,  764, 16, 11, '#FFFFFF', 100),
  ('s5_eye_r', 'ellipse', 119, 764, 16, 11, '#FFFFFF', 100),
  ('s5_pup_l', 'ellipse', 91,  764, 7,  7,  '#0B0D12', 100),
  ('s5_pup_r', 'ellipse', 119, 764, 7,  7,  '#0B0D12', 100);
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s5_mouth', 'rect', 105, 792, 24, 9, '#18181B', 5, 100);

-- ============================================================================
-- СЛОЙ 5: НОМЕРА КАДРОВ, БАББЛЫ И ТИПОГРАФИКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('n1_bg', 'rect', 42,  91,  36, 26, '#0B0D12', 0, 100),
  ('n2_bg', 'rect', 190, 91,  36, 26, '#0B0D12', 0, 100),
  ('n3_bg', 'rect', 42,  386, 36, 26, '#0B0D12', 0, 100),
  ('n4_bg', 'rect', 372, 402, 36, 26, '#0B0D12', 0, 100),
  ('n5_bg', 'rect', 42,  677, 36, 26, '#0B0D12', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('n1_txt', 'text', '01', 'Oswald', 42,  98,  15, '#FACC15', 100),
  ('n2_txt', 'text', '02', 'Oswald', 190, 98,  15, '#38BDF8', 100),
  ('n3_txt', 'text', '03', 'Oswald', 42,  393, 15, '#EF4444', 100),
  ('n4_txt', 'text', '04', 'Oswald', 372, 409, 15, '#38BDF8', 100),
  ('n5_txt', 'text', '05', 'Oswald', 42,  684, 15, '#FACC15', 100);

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('b1_box', 'rect', 94,  302, 126, 62, '#FFFFFF', 10, 100),
('b2_box', 'rect', 344, 304, 296, 64, '#FFFFFF', 12, 100),
('b3_box', 'rect', 185, 598, 286, 72, '#0B0D12', 12, 100),
('b4_box', 'rect', 435, 592, 138, 78, '#FFFFFF', 10, 100),
('b5_box', 'rect', 105, 882, 140, 68, '#FFFFFF', 10, 100);
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('t1_txt', 'text', 'Держу лицо,\nвсё под контролем',           'Rubik', 94,  296, 13, '#0B0D12', 100),
('t2_txt', 'text', 'Но внутри нарастает тревога\nи страх не справиться', 'Rubik', 344, 298, 15, '#0B0D12', 100),
('t3_txt', 'text', 'Напряжение бьёт через край:\nхочется всё контролировать', 'Rubik', 185, 592, 15, '#FFFFFF', 100),
('t4_txt', 'text', 'Даже герою\nбывает тяжело\nи одиноко',    'Rubik', 435, 578, 13, '#0B0D12', 100),
('t5_txt', 'text', 'Снимаю броню\nи слышу себя',               'Rubik', 105, 876, 13, '#0B0D12', 100);
-- Кадр 6: Финальный вывод
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 712, 14, '#38BDF8', 100),
('t6_main', 'text', 'СИЛА НЕ В ТОМ,\nЧТОБЫ НЕ ЧУВСТВОВАТЬ,\nА ЧТОБЫ ПРИЗНАТЬ.', 'Oswald', 355, 776, 17, '#FACC15', 100),
('t6_note', 'text', 'Сохрани, если устал быть «железным» →', 'Caveat', 355, 868, 16, '#FFFFFF', 100),
('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8', 100);
-- ============================================================================
-- ТАЙМЛАЙН: КАМЕРА СКОЛЬЗИТ ПО КАДРАМ, АНИМАЦИЯ ТОЛЬКО КОГДА КАМЕРА НА СЦЕНЕ
-- ============================================================================
-- [0.0 — 1.8s] Общий план страницы комикса (объекты статичны)
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.6, ease = 'linear');
-- [1.8 — 5.2s] КАДР 1: НАСТОРОЖЕННОСТЬ
-- Камера едет: 1.8 -> 2.55s
AT 1.8 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
-- Анимация строго в фокусе (2.6 -> 4.8s): герой сканирует взглядом влево-вправо
AT 2.6 UPDATE layers SET x = 83 WHERE id = 's1_pup_l' WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);
AT 2.6 UPDATE layers SET x = 109 WHERE id = 's1_pup_r' WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);
-- [5.2 — 8.8s] КАДР 2: ТРЕВОГА
-- Камера едет: 5.2 -> 6.0s
AT 5.2 UPDATE camera SET x = 344, y = 227, zoom = 1.46 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
-- Анимация строго в фокусе (6.1 -> 8.4s): сползает капля пота и подрагивают зрачки
AT 6.1 UPDATE layers SET y = 176 WHERE id = 's2_sweat' WITH (duration = 1.8, ease = 'in');
AT 6.1 UPDATE layers SET x = 325 WHERE id = 's2_pup_l' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 6.1 UPDATE layers SET x = 357 WHERE id = 's2_pup_r' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
-- [8.8 — 12.4s] КАДР 3: ГНЕВ И НАПРЯЖЕНИЕ
-- Камера едет: 8.8 -> 9.65s
AT 8.8 UPDATE camera SET x = 185, y = 510, zoom = 1.52 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
-- Анимация строго в фокусе (9.7 -> 12.0s): пульсирует искра гнева и сжимаются брови
AT 9.7 UPDATE layers SET scale = 122 WHERE id = 's3_spark' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 9.7 UPDATE layers SET y = 468 WHERE id = 's3_brow' WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
-- [12.4 — 16.0s] КАДР 4: УСТАЛОСТЬ И УЯЗВИМОСТЬ
-- Камера едет: 12.4 -> 13.1s
AT 12.4 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
-- Анимация строго в фокусе (13.2 -> 15.6s): медленно катится слеза и опускаются плечи
AT 13.2 UPDATE layers SET y = 512 WHERE id = 's4_tear' WITH (duration = 2.0, ease = 'in');
AT 13.2 UPDATE layers SET y = 529 WHERE id = 's4_cape' WITH (duration = 1.2, ease = 'inOut', repeat = 1, yoyo = true);
-- [16.0 — 19.6s] КАДР 5: ПРИНЯТИЕ И СПОКОЙСТВИЕ
-- Камера едет: 16.0 -> 16.8s
AT 16.0 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
-- Анимация строго в фокусе (16.9 -> 19.2s): глубокий вдох плечами и мягкая улыбка
AT 16.9 UPDATE layers SET y = 805 WHERE id = 's5_cape' WITH (duration = 1.1, ease = 'inOut', repeat = 1, yoyo = true);
AT 16.9 UPDATE layers SET width = 28, height = 12, radius = 6 WHERE id = 's5_mouth' WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
-- [19.6 — 22.0s] КАДР 6: Финальный поп-арт блок
AT 19.6 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 20.4 UPDATE layers SET scale = 104 WHERE id = 't6_main' WITH (duration = 0.6, ease = 'inOut', repeat = 1, yoyo = true);
-- [22.0 — 24.0s] Плавный отъезд на всю страницу
AT 22.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);

---