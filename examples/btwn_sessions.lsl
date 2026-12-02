-- ============================================================================
-- 📖 КОМИКС-ШАБЛОН FINAL: «МЕЖДУ ВСТРЕЧАМИ» — МНОГОСЛОЙНЫЕ СЦЕНЫ + GOOGLE FONTS
-- Формат: 540x960 (9:16), 60 fps, длительность 21.0 с
-- Шрифты Google Fonts: Oswald (заголовки), Rubik (текст бабблов), Caveat (акценты)
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 21.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- СЛОЙ 1: БУМАЖНЫЙ ЛИСТ И ЖУРНАЛЬНАЯ ШАПКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l1_paper',     'rect', 270, 480, 540, 960, '#F5F1E6', 0, 100),
  ('l1_brand_bg',  'rect', 118, 45,  196, 38,  '#0B0D12', 3, 100),
  ('l1_issue_bg',  'rect', 478, 45,  76,  38,  '#EF4444', 3, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('l1_brand_txt', 'text', 'МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 118, 53, 17, '#F5F1E6', 100),
  ('l1_topic_txt', 'text', 'ЛОВУШКА КОНТРОЛЯ', 'Oswald', 330, 53, 17, '#0B0D12', 100),
  ('l1_issue_txt', 'text', '#01',              'Oswald', 478, 53, 17, '#FFFFFF', 100);

-- ============================================================================
-- СЛОЙ 2: ТУШЕВАЯ ОСНОВА СЕТКИ (ФОРМИРУЕТ РАМКИ И КОСЫЕ РАЗДЕЛИТЕЛИ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l2_ink_grid', 'rect', 270, 506, 504, 872, '#0B0D12', 0, 100);

-- ============================================================================
-- СЛОЙ 3: PATH СЦЕН (6 СКОШЕННЫХ ПАНЕЛЕЙ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_bg', 'path', 94,  218, 140, 290, '#FDE68A', 100, 'M0 0 L140 0 L140 290 L0 282 Z'),
  ('s2_bg', 'path', 344, 227, 344, 308, '#BAE6FD', 100, 'M0 0 L344 0 L344 308 L0 290 Z'),
  ('s3_bg', 'path', 185, 510, 322, 292, '#FFFFFF', 100, 'M0 0 L322 18 L322 292 L0 292 Z'),
  ('s4_bg', 'path', 435, 522.5, 162, 267, '#E0F2FE', 100, 'M0 0 L162 8 L162 267 L0 267 Z'),
  ('s5_bg', 'path', 105, 800, 162, 272, '#FEF3C7', 100, 'M0 0 L162 0 L162 272 L0 272 Z'),
  ('s6_bg', 'path', 355, 800, 322, 272, '#0B0D12', 100, 'M0 0 L322 0 L322 272 L0 272 Z');

-- ============================================================================
-- СЛОЙ 4: МНОГОСЛОЙНЫЕ ИЛЛЮСТРАЦИИ ВНУТРИ КАДРОВ
-- ============================================================================

-- --- КАДР 1: СИЛУЭТ ГЕРОЯ И ВСПЫШКА ТРИГГЕРА (x: 24..164, y: 73..355) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s1_aura', 'ellipse', 94, 165, 92, 92, '#EF4444', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_hero', 'path', 88,  198, 96, 110, '#0B0D12', 0, 'M10 110 C12 78 24 68 42 64 L42 52 C32 46 30 26 42 14 C56 2 76 8 78 26 C80 38 74 48 66 54 L66 64 C84 68 92 80 94 110 Z'),
  ('s1_bolt', 'path', 118, 118, 36, 54,  '#FACC15', 0, 'M20 0 L2 28 L16 28 L10 54 L34 22 L18 22 Z');

-- --- КАДР 2: ПОП-АРТ ГЛАЗ ТРЕВОЖНОГО КОНТРОЛЯ (x: 172..516, y: 73..381) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s2_cloud_l', 'path', 240, 155, 90,  56,  '#7DD3FC', 0, 'M16 44 Q0 44 4 28 Q6 12 24 14 Q36 0 56 8 Q76 4 82 22 Q92 38 74 44 Z'),
  ('s2_cloud_r', 'path', 450, 145, 84,  52,  '#FACC15', 0, 'M14 40 Q0 40 4 24 Q8 10 26 12 Q40 0 58 10 Q78 8 80 26 Q84 40 66 40 Z'),
  ('s2_eye_rim', 'path', 344, 175, 210, 102, '#0B0D12', 0, 'M0 52 C48 2 162 2 210 52 C162 102 48 102 0 52 Z'),
  ('s2_sclera',  'path', 344, 175, 194, 86,  '#FFFFFF', 0, 'M0 44 C44 4 150 4 194 44 C150 84 44 84 0 44 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s2_iris_1',  'ellipse', 344, 175, 76, 76, '#0284C7', 0, 0),
  ('s2_iris_2',  'ellipse', 344, 175, 52, 52, '#38BDF8', 0, 0),
  ('s2_pupil',   'ellipse', 344, 175, 28, 28, '#0B0D12', 0, 0),
  ('s2_glint',   'ellipse', 332, 164, 12, 12, '#FFFFFF', 0, 0);

-- --- КАДР 3: НАРАСТАЮЩАЯ ВОЛНА НАПРЯЖЕНИЯ (x: 24..346, y: 364..656) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s3_wave_bg', 'path', 185, 480, 290, 95, '#FECACA', 0, 'M0 65 Q36 10 72 55 T144 45 T216 35 T290 20 L290 95 L0 95 Z'),
  ('s3_wave_fg', 'path', 185, 495, 290, 82, '#EF4444', 0, 'M0 55 Q36 15 72 48 T144 42 T216 30 T290 15 L290 82 L0 82 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_boat', 'ellipse', 145, 468, 26, 26, '#0B0D12', 0, 0);

-- --- КАДР 4: ПЕСОЧНЫЕ ЧАСЫ / ТОЧКА СТОП (x: 354..516, y: 382..656) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s4_circle', 'ellipse', 435, 472, 92, 92, '#BAE6FD', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s4_glass', 'path', 435, 472, 54, 74, '#0B0D12', 0, 'M4 0 L50 0 L50 8 L32 35 L50 66 L50 74 L4 74 L4 66 L22 35 L4 8 Z'),
  ('s4_sand',  'path', 435, 488, 36, 36, '#FACC15', 0, 'M18 0 L34 32 L2 32 Z');

-- --- КАДР 5: СТУПЕНИ ОПОРЫ К СВЕТУ (x: 24..186, y: 664..936) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s5_sun',    'ellipse', 138, 725, 44, 44, '#FACC15', 0, 0),
  ('s5_step_1', 'rect',    68,  812, 42, 24, '#0284C7', 2, 0),
  ('s5_step_2', 'rect',    102, 788, 42, 24, '#38BDF8', 2, 0),
  ('s5_step_3', 'rect',    136, 764, 42, 24, '#0B0D12', 2, 0);

-- ============================================================================
-- СЛОЙ 5: НОМЕРА КАДРОВ, БАББЛЫ И ТИПОГРАФИКА (GOOGLE FONTS)
-- ============================================================================

-- Угловые шильдики номеров кадров (01..05)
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

-- Бабблы (плашки с текстом внутри кадров)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('b1_box', 'rect', 94,  298, 124, 66, '#FFFFFF', 10, 0),
  ('b2_box', 'rect', 344, 296, 296, 68, '#FFFFFF', 12, 0),
  ('b3_box', 'rect', 185, 594, 286, 76, '#0B0D12', 12, 0),
  ('b4_box', 'rect', 435, 586, 136, 86, '#FFFFFF', 10, 0),
  ('b5_box', 'rect', 105, 882, 138, 68, '#FFFFFF', 10, 0);

-- Текст реплик (Rubik для читаемости + точная вертикальная центровка в бабблах)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('t1_txt', 'text', 'Резкий\nтриггер!', 'Rubik', 94, 292, 15, '#0B0D12', 0),
  ('t2_txt', 'text', 'Ум пытается просчитать\nвсе сценарии наперёд', 'Rubik', 344, 290, 16, '#0B0D12', 0),
  ('t3_txt', 'text', 'Тело готовится к шторму,\nхотя угрозы сейчас нет', 'Rubik', 185, 588, 16, '#FFFFFF', 0),
  ('t4_txt', 'text', 'СТОП.\nЭто факт\nили прогноз?', 'Rubik', 435, 570, 14, '#0B0D12', 0),
  ('t5_txt', 'text', 'Возвращаюсь\nв точку опоры', 'Rubik', 105, 876, 14, '#0B0D12', 0);

-- Кадр 6: Финальный вывод (откалиброванные размеры без обрезки по краям)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 712, 14, '#38BDF8', 0),
  ('t6_main', 'text', 'КОНТРОЛЬ — ЭТО ИЛЛЮЗИЯ.\nВЫБОР ДЕЙСТВИЯ —\nРЕАЛЬНОСТЬ.', 'Oswald', 355, 776, 18, '#FACC15', 0),
  ('t6_note', 'text', 'Сохрани, чтобы вспомнить в нужный момент →', 'Caveat', 355, 868, 16, '#FFFFFF', 0),
  ('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8', 0);

-- ============================================================================
-- ТАЙМЛАЙН: ПРОВОДКА КАМЕРЫ + ЖИВАЯ КИНЕТИКА ВНУТРИ СЦЕН
-- ============================================================================

-- [0.0 — 1.5s] Общий план страницы комикса
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.4, ease = 'linear');

-- [1.5 — 4.4s] Кадр 1: Наезд на героя и вспышку триггера
AT 1.5 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 1.8 UPDATE layers SET opacity = 100 WHERE id IN ('s1_aura', 's1_hero', 's1_bolt', 'b1_box', 't1_txt') WITH (duration = 0.35, ease = 'out');
AT 2.1 UPDATE layers SET scale = 118 WHERE id = 's1_bolt' WITH (duration = 0.3, ease = 'inOut', repeat = 3, yoyo = true);

-- [4.4 — 7.6s] Кадр 2: Панорама на поп-арт глаз контроля
AT 4.4 UPDATE camera SET x = 344, y = 227, zoom = 1.46 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 4.7 UPDATE layers SET opacity = 100 WHERE id LIKE 's2_%' OR id IN ('b2_box', 't2_txt') WITH (duration = 0.4, ease = 'out');
AT 5.1 UPDATE layers SET x = 356 WHERE id IN ('s2_iris_1', 's2_iris_2', 's2_pupil') WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);

-- [7.6 — 10.8s] Кадр 3: Диагональный перевод на волну напряжения
AT 7.6 UPDATE camera SET x = 185, y = 510, zoom = 1.52 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 7.9 UPDATE layers SET opacity = 100 WHERE id IN ('s3_wave_bg', 's3_wave_fg', 's3_boat', 'b3_box', 't3_txt') WITH (duration = 0.4, ease = 'out');
AT 8.2 UPDATE layers SET y = 456, x = 160 WHERE id = 's3_boat' WITH (duration = 0.6, ease = 'inOut', repeat = 2, yoyo = true);
-- [10.8 — 13.6s] Кадр 4: Сдвиг вправо на песочные часы (строго по центру панели без соседей)
AT 10.8 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 11.1 UPDATE layers SET opacity = 100 WHERE id IN ('s4_circle', 's4_glass', 's4_sand', 'b4_box', 't4_txt') WITH (duration = 0.35, ease = 'out');
-- [13.6 — 16.4s] Кадр 5: Переход вниз на ступени опоры
AT 13.6 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 13.9 UPDATE layers SET opacity = 100 WHERE id IN ('s5_sun', 's5_step_1', 's5_step_2', 's5_step_3', 'b5_box', 't5_txt') WITH (duration = 0.35, ease = 'out');
-- [16.4 — 19.0s] Кадр 6: Финальный поп-арт блок (комфортный охват рамки)
AT 16.4 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 16.7 UPDATE layers SET opacity = 100 WHERE id LIKE 't6_%' WITH (duration = 0.4, ease = 'out');
-- [19.0 — 21.0s] Плавный отъезд на всю страницу
AT 19.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);
