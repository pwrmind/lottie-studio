-- ============================================================================
-- 📖 КОМИКС-ШАБЛОН: «МЕЖДУ ВСТРЕЧАМИ» — КАРТА 5 ЭМОЦИЙ (GOOGLE FONTS)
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
  ('l1_topic_txt', 'text', 'КАРТА ЭМОЦИЙ',    'Oswald', 330, 53, 17, '#0B0D12', 100),
  ('l1_issue_txt', 'text', '#02',             'Oswald', 478, 53, 17, '#FFFFFF', 100);

-- ============================================================================
-- СЛОЙ 2: ТУШЕВАЯ ОСНОВА СЕТКИ (ФОРМИРУЕТ РАМКИ И КОСЫЕ РАЗДЕЛИТЕЛИ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l2_ink_grid', 'rect', 270, 506, 504, 872, '#0B0D12', 0, 100);

-- ============================================================================
-- СЛОЙ 3: PATH СЦЕН (6 СКОШЕННЫХ ПАНЕЛЕЙ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_bg', 'path', 94,  218,   140, 290, '#FDE68A', 100, 'M0 0 L140 0 L140 290 L0 282 Z'),
  ('s2_bg', 'path', 344, 227,   344, 308, '#FECACA', 100, 'M0 0 L344 0 L344 308 L0 290 Z'),
  ('s3_bg', 'path', 185, 510,   322, 292, '#BAE6FD', 100, 'M0 0 L322 18 L322 292 L0 292 Z'),
  ('s4_bg', 'path', 435, 522.5, 162, 267, '#D1FAE5', 100, 'M0 0 L162 8 L162 267 L0 267 Z'),
  ('s5_bg', 'path', 105, 800,   162, 272, '#EDE9FE', 100, 'M0 0 L162 0 L162 272 L0 272 Z'),
  ('s6_bg', 'path', 355, 800,   322, 272, '#0B0D12', 100, 'M0 0 L322 0 L322 272 L0 272 Z');

-- ============================================================================
-- СЛОЙ 4: МНОГОСЛОЙНЫЕ ИЛЛЮСТРАЦИИ ВНУТРИ КАДРОВ
-- ============================================================================

-- --- КАДР 1: ТРЕВОГА — КОМПАС «ЗДЕСЬ И СЕЙЧАС» (x: 24..164, y: 73..355) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s1_ring',   'ellipse', 94, 162, 86, 86, '#0B0D12', 0, 0),
  ('s1_dial',   'ellipse', 94, 162, 74, 74, '#FFFFFF', 0, 0),
  ('s1_center', 'ellipse', 94, 162, 12, 12, '#0B0D12', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_needle', 'path', 94, 162, 16, 56, '#EF4444', 0, 'M8 0 L15 28 L8 56 L1 28 Z');

-- --- КАДР 2: ГНЕВ — ЩИТ ЗАЩИТЫ ГРАНИЦ И ИСКРЫ (x: 172..516, y: 73..381) ---
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s2_spark_l',  'path', 238, 160, 42, 46, '#FACC15', 0, 'M22 0 L0 26 L18 26 L12 46 L42 20 L22 20 Z'),
  ('s2_spark_r',  'path', 450, 160, 42, 46, '#FACC15', 0, 'M20 0 L42 26 L24 26 L30 46 L0 20 L20 20 Z'),
  ('s2_shield_r', 'path', 344, 168, 92, 104,'#0B0D12', 0, 'M46 0 L92 18 V52 C92 78 68 96 46 104 C24 96 0 78 0 52 V18 Z'),
  ('s2_shield_i', 'path', 344, 168, 78, 90, '#EF4444', 0, 'M39 0 L78 15 V45 C78 68 58 83 39 90 C20 83 0 68 0 45 V15 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s2_bar_h', 'rect', 344, 166, 38, 10, '#FFFFFF', 2, 0),
  ('s2_bar_v', 'rect', 344, 166, 10, 38, '#FFFFFF', 2, 0);

-- --- КАДР 3: ГРУСТЬ — ТУЧА И ЛУЧИ ПОДДЕРЖКИ БЛИЗКИХ (x: 24..346, y: 364..656) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_sun',   'ellipse', 265, 436, 56, 56, '#FACC15', 0, 0),
  ('s3_drop1', 'ellipse', 142, 514, 10, 14, '#0284C7', 0, 0),
  ('s3_drop2', 'ellipse', 175, 522, 10, 14, '#0284C7', 0, 0),
  ('s3_drop3', 'ellipse', 208, 514, 10, 14, '#0284C7', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s3_cloud', 'path', 165, 464, 146, 76, '#0B0D12', 0, 'M24 72 Q0 72 4 48 Q8 24 34 26 Q52 2 82 14 Q112 6 124 32 Q146 42 138 64 Q134 72 116 72 Z'),
  ('s3_cloud_i','path', 165, 466, 134, 66, '#FFFFFF', 0, 'M22 64 Q2 64 6 44 Q10 22 32 24 Q48 4 76 14 Q104 8 114 30 Q134 38 126 58 Q122 64 106 64 Z');

-- --- КАДР 4: ВИНА — КРУГ ОТВЕТСТВЕННОСТИ И ЧЕК-МАРК (x: 354..516, y: 382..656) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s4_ring', 'ellipse', 435, 466, 86, 86, '#0B0D12', 0, 0),
  ('s4_disc', 'ellipse', 435, 466, 74, 74, '#10B981', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s4_check', 'path', 435, 466, 44, 34, '#FFFFFF', 0, 'M0 18 L15 34 L44 5 L38 0 L15 23 L6 13 Z');

-- --- КАДР 5: СТЫД — ОТКРЫТАЯ ДВЕРЬ ПРИНЯТИЯ (x: 24..186, y: 664..936) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s5_door_bg', 'rect',    105, 764, 68, 96, '#0B0D12', 4, 0),
  ('s5_light',   'rect',    105, 764, 56, 84, '#FACC15', 2, 0),
  ('s5_knob',    'ellipse', 116, 768, 7,  7,  '#FACC15', 0, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s5_leaf', 'path', 92, 764, 34, 84, '#7C3AED', 0, 'M0 0 L34 10 L34 74 L0 84 Z');

-- ============================================================================
-- СЛОЙ 5: НОМЕРА КАДРОВ, БАББЛЫ И ТИПОГРАФИКА (GOOGLE FONTS)
-- ============================================================================

-- Угловые шильдики номеров кадров с названием эмоции
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('n1_bg', 'rect', 66,  91,  84,  26, '#0B0D12', 0, 100),
  ('n2_bg', 'rect', 214, 91,  84,  26, '#0B0D12', 0, 100),
  ('n3_bg', 'rect', 68,  386, 88,  26, '#0B0D12', 0, 100),
  ('n4_bg', 'rect', 394, 402, 80,  26, '#0B0D12', 0, 100),
  ('n5_bg', 'rect', 64,  677, 80,  26, '#0B0D12', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('n1_txt', 'text', '01 · ТРЕВОГА', 'Oswald', 66,  98,  13, '#FACC15', 100),
  ('n2_txt', 'text', '02 · ГНЕВ',    'Oswald', 214, 98,  13, '#F87171', 100),
  ('n3_txt', 'text', '03 · ГРУСТЬ',  'Oswald', 68,  393, 13, '#38BDF8', 100),
  ('n4_txt', 'text', '04 · ВИНА',    'Oswald', 394, 409, 13, '#34D399', 100),
  ('n5_txt', 'text', '05 · СТЫД',    'Oswald', 64,  684, 13, '#C084FC', 100);

-- Бабблы (плашки с текстом внутри кадров: Реакция + Потребность / Помощь)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('b1_box', 'rect', 94,  278, 126, 98, '#FFFFFF', 10, 0),
  ('b2_box', 'rect', 344, 286, 304, 88, '#FFFFFF', 12, 0),
  ('b3_box', 'rect', 185, 592, 290, 82, '#0B0D12', 12, 0),
  ('b4_box', 'rect', 435, 580, 142, 98, '#FFFFFF', 10, 0),
  ('b5_box', 'rect', 105, 874, 142, 84, '#FFFFFF', 10, 0);

-- Текст реплик (Rubik для читаемости + точная вертикальная центровка в бабблах)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('t1_txt', 'text', 'Избегание.\nНужна опора:\n«здесь и сейчас»',               'Rubik', 94,  272, 13, '#0B0D12', 0),
  ('t2_txt', 'text', 'Реакция — нападение. Потребность —\nзащита границ. Поможет говорить прямо', 'Rubik', 344, 280, 15, '#0B0D12', 0),
  ('t3_txt', 'text', 'Уйти в себя — естественная реакция.\nПомогут утешение и поддержка близких',   'Rubik', 185, 586, 15, '#FFFFFF', 0),
  ('t4_txt', 'text', 'Критика себя.\nВернуть баланс\nи извиниться',               'Rubik', 435, 574, 13, '#0B0D12', 0),
  ('t5_txt', 'text', 'Хочется спрятаться.\nПомогут принятие\nи голос чувств',     'Rubik', 105, 868, 13, '#0B0D12', 0);

-- Кадр 6: Финальный вывод (откалиброванные размеры без обрезки по краям)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 712, 14, '#38BDF8', 0),
  ('t6_main', 'text', 'ЗА КАЖДОЙ РЕАКЦИЕЙ\nСТОИТ ПОТРЕБНОСТЬ —\nУСЛЫШЬ ЕЁ.', 'Oswald', 355, 776, 18, '#FACC15', 0),
  ('t6_note', 'text', 'Сохрани карту эмоций в нужный момент →', 'Caveat', 355, 868, 16, '#FFFFFF', 0),
  ('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8', 0);

-- ============================================================================
-- ТАЙМЛАЙН: ПРОВОДКА КАМЕРЫ + ЖИВАЯ КИНЕТИКА ВНУТРИ СЦЕН
-- ============================================================================

-- [0.0 — 1.5s] Общий план страницы комикса
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.4, ease = 'linear');

-- [1.5 — 4.4s] Кадр 1: ТРЕВОГА (компас «здесь и сейчас»)
AT 1.5 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 1.8 UPDATE layers SET opacity = 100 WHERE id IN ('s1_ring', 's1_dial', 's1_needle', 's1_center', 'b1_box', 't1_txt') WITH (duration = 0.35, ease = 'out');
AT 2.1 UPDATE layers SET rotation = 28 WHERE id = 's1_needle' WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);

-- [4.4 — 7.6s] Кадр 2: ГНЕВ (щит защиты границ)
AT 4.4 UPDATE camera SET x = 344, y = 227, zoom = 1.46 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 4.7 UPDATE layers SET opacity = 100 WHERE id LIKE 's2_%' OR id IN ('b2_box', 't2_txt') WITH (duration = 0.4, ease = 'out');
AT 5.1 UPDATE layers SET scale = 116 WHERE id IN ('s2_spark_l', 's2_spark_r') WITH (duration = 0.35, ease = 'inOut', repeat = 3, yoyo = true);

-- [7.6 — 10.8s] Кадр 3: ГРУСТЬ (туча и солнце поддержки)
AT 7.6 UPDATE camera SET x = 185, y = 510, zoom = 1.52 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 7.9 UPDATE layers SET opacity = 100 WHERE id IN ('s3_sun', 's3_cloud', 's3_cloud_i', 's3_drop1', 's3_drop2', 's3_drop3', 'b3_box', 't3_txt') WITH (duration = 0.4, ease = 'out');
AT 8.3 UPDATE layers SET x = 282, y = 424, scale = 112 WHERE id = 's3_sun' WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);
-- [10.8 — 13.6s] Кадр 4: ВИНА (круг ответственности и исправление)
AT 10.8 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 11.1 UPDATE layers SET opacity = 100 WHERE id IN ('s4_ring', 's4_disc', 's4_check', 'b4_box', 't4_txt') WITH (duration = 0.35, ease = 'out');
AT 11.5 UPDATE layers SET scale = 115 WHERE id = 's4_check' WITH (duration = 0.35, ease = 'out');
AT 11.85 UPDATE layers SET scale = 100 WHERE id = 's4_check' WITH (duration = 0.25);
-- [13.6 — 16.4s] Кадр 5: СТЫД (открытая дверь принятия)
AT 13.6 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 13.9 UPDATE layers SET opacity = 100 WHERE id IN ('s5_door_bg', 's5_light', 's5_leaf', 's5_knob', 'b5_box', 't5_txt') WITH (duration = 0.35, ease = 'out');
AT 14.3 UPDATE layers SET width = 18, x = 84 WHERE id = 's5_leaf' WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
-- [16.4 — 19.0s] Кадр 6: Финальный поп-арт блок
AT 16.4 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 16.7 UPDATE layers SET opacity = 100 WHERE id LIKE 't6_%' WITH (duration = 0.4, ease = 'out');
-- [19.0 — 21.0s] Плавный отъезд на всю страницу
AT 19.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);
