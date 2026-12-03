-- ============================================================================
-- 🦸 КОМИКС «МЕЖДУ ВСТРЕЧАМИ» — МОДУЛЬНЫЙ ГЕРОЙ В МАСКЕ (6 СЦЕН)
-- Формат: 540x960 (9:16), 60 fps, длительность 22.0 с
-- Архитектура: Бумага -> Тушевая сетка -> 6 панелей -> AT <t> INSERT героев и реплик
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 22.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. БУМАЖНЫЙ ЛИСТ, ЖУРНАЛЬНАЯ ШАПКА И ТУШЕВАЯ СЕТКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l1_paper',    'rect', 270, 480, 540, 960, '#F5F1E6', 0, 100),
  ('l1_brand_bg', 'rect', 118, 45,  196, 38,  '#0B0D12', 3, 100),
  ('l1_issue_bg', 'rect', 478, 45,  76,  38,  '#D32F2F', 3, 100),
  ('l2_ink_grid', 'rect', 270, 506, 504, 872, '#0B0D12', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('l1_brand_txt', 'text', 'МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 118, 53, 17, '#F5F1E6', 100),
  ('l1_topic_txt', 'text', 'ГЕРОЙ ПОД МАСКОЙ', 'Oswald', 330, 53, 17, '#0B0D12', 100),
  ('l1_issue_txt', 'text', '#05',               'Oswald', 478, 53, 17, '#FFFFFF', 100);

-- 6 скошенных панелей комикса
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_bg', 'path', 94,  218,   140, 290, '#27242C', 100, 'M0 0 L140 0 L140 290 L0 282 Z'),
  ('s2_bg', 'path', 344, 227,   344, 308, '#BAE6FD', 100, 'M0 0 L344 0 L344 308 L0 290 Z'),
  ('s3_bg', 'path', 185, 510,   322, 292, '#FECACA', 100, 'M0 0 L322 18 L322 292 L0 292 Z'),
  ('s4_bg', 'path', 435, 522.5, 162, 267, '#E0F2FE', 100, 'M0 0 L162 8 L162 267 L0 267 Z'),
  ('s5_bg', 'path', 105, 800,   162, 272, '#FDE68A', 100, 'M0 0 L162 0 L162 272 L0 272 Z'),
  ('s6_bg', 'path', 355, 800,   322, 272, '#0B0D12', 100, 'M0 0 L322 0 L322 272 L0 272 Z');

-- Угловые номера кадров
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

-- ============================================================================
-- ТАЙМЛАЙН: СКОЛЬЖЕНИЕ КАМЕРЫ + AT <t> INSERT ГЕРОЯ В МАСКЕ В КАЖДОМ КАДРЕ
-- ============================================================================

-- [0.0 — 1.4s] Общий план страницы комикса
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.3, ease = 'linear');

-- ============================================================================
-- КАДР 1 [1.4 — 4.8s]: БДИТЕЛЬНОСТЬ (Герой в маске сканирует обстановку)
-- ============================================================================
AT 1.4 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);

AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s1_cape',   'rect',    94,  234, 118, 44, '#D32F2F', 22),
  ('s1_neck',   'rect',    94,  212, 24,  22, '#E5B89B', 6),
  ('s1_ear_l',  'ellipse', 52,  174, 14,  20, '#E5B89B', 0),
  ('s1_ear_r',  'ellipse', 136, 174, 14,  20, '#E5B89B', 0),
  ('s1_head',   'rect',    94,  172, 82,  88, '#F6CCB0', 22),
  ('s1_hood',   'rect',    94,  144, 86,  34, '#FBBF24', 18),
  ('s1_b1_box', 'rect',    94,  302, 126, 62, '#FFFFFF', 10);

AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s1_mask', 'path', 94, 166, 86, 36, '#38BDF8', 'M0 0 L16 14 L43 18 L70 14 L86 0 L82 32 L58 36 L43 26 L28 36 L4 32 Z'),
  ('s1_nose', 'path', 94, 182, 10, 14, '#D49A7A', 'M3 0 L10 11 L0 14 L2 11 L6 9 L1 0 Z');

AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color) VALUES
  ('s1_eye_l', 'ellipse', 77,  170, 22, 20, '#FFFFFF'),
  ('s1_eye_r', 'ellipse', 111, 170, 22, 20, '#FFFFFF'),
  ('s1_pup_l', 'ellipse', 74,  170, 9,  9,  '#0B0D12'),
  ('s1_pup_r', 'ellipse', 108, 170, 9,  9,  '#0B0D12');

AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
  ('s1_brow_l', 'rect', 77,  156, 20, 5, '#0B0D12', 2,  4),
  ('s1_brow_r', 'rect', 111, 156, 20, 5, '#0B0D12', 2, -4),
  ('s1_mouth',  'rect', 94,  200, 22, 4, '#0B0D12', 2,  0);

AT 1.7 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s1_txt', 'text', 'Всегда начеку:\nошибаться нельзя', 'Rubik', 94, 296, 13, '#0B0D12');

-- Микро-движение строго в фокусе камеры (2.2 -> 4.3s): взгляд влево-вправо
AT 2.2 UPDATE layers SET x = 80 WHERE id = 's1_pup_l' WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);
AT 2.2 UPDATE layers SET x = 114 WHERE id = 's1_pup_r' WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);

-- ============================================================================
-- КАДР 2 [4.8 — 8.4s]: ТРЕВОГА ПОД МАСКОЙ (Зрачки сжимаются, капля пота)
-- ============================================================================
AT 4.8 UPDATE camera SET x = 344, y = 227, zoom = 1.46 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);

AT 5.1 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s2_cape',   'rect',    344, 248, 146, 52,  '#D32F2F', 26),
  ('s2_neck',   'rect',    344, 222, 28,  26,  '#E5B89B', 6),
  ('s2_ear_l',  'ellipse', 294, 178, 16,  24,  '#E5B89B', 0),
  ('s2_ear_r',  'ellipse', 394, 178, 16,  24,  '#E5B89B', 0),
  ('s2_head',   'rect',    344, 176, 98,  104, '#F6CCB0', 26),
  ('s2_hood',   'rect',    344, 142, 102, 40,  '#FBBF24', 20),
  ('s2_b2_box', 'rect',    344, 304, 296, 64,  '#FFFFFF', 12);

AT 5.1 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s2_mask',  'path', 344, 168, 102, 42, '#38BDF8', 'M0 0 L18 16 L51 22 L84 16 L102 0 L98 38 L70 42 L51 30 L32 42 L4 38 Z'),
  ('s2_nose',  'path', 344, 186, 12,  16, '#D49A7A', 'M4 0 L12 13 L0 16 L3 13 L7 11 L1 0 Z'),
  ('s2_sweat', 'path', 406, 144, 12,  18, '#0284C7', 'M6 0 C6 0 12 8 12 12 A6 6 0 1 1 0 12 C0 8 6 0 6 0 Z');

AT 5.1 INSERT INTO layers (id, type, x, y, width, height, color) VALUES
  ('s2_eye_l', 'ellipse', 324, 174, 26, 26, '#FFFFFF'),
  ('s2_eye_r', 'ellipse', 364, 174, 26, 26, '#FFFFFF'),
  ('s2_pup_l', 'ellipse', 324, 172, 8,  8,  '#0B0D12'),
  ('s2_pup_r', 'ellipse', 364, 172, 8,  8,  '#0B0D12');

AT 5.1 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
  ('s2_brow_l', 'rect', 324, 156, 24, 6,  '#0B0D12', 3, -16),
  ('s2_brow_r', 'rect', 364, 156, 24, 6,  '#0B0D12', 3,  16),
  ('s2_mouth',  'rect', 344, 208, 18, 11, '#0B0D12', 6,  0);

AT 5.1 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s2_txt', 'text', 'Но под маской страшно:\n«А вдруг я не справлюсь?»', 'Rubik', 344, 298, 15, '#0B0D12');

-- Микро-движение строго в фокусе (5.6 -> 7.9s): сползает пот и бегают зрачки
AT 5.6 UPDATE layers SET y = 172 WHERE id = 's2_sweat' WITH (duration = 1.8, ease = 'in');
AT 5.6 UPDATE layers SET x = 320 WHERE id = 's2_pup_l' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 5.6 UPDATE layers SET x = 360 WHERE id = 's2_pup_r' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);

-- ============================================================================
-- КАДР 3 [8.4 — 12.0s]: РАЗДРАЖЕНИЕ И СВЕРХКОНТРОЛЬ (Нависшие брови + искра)
-- ============================================================================
AT 8.4 UPDATE camera SET x = 185, y = 510, zoom = 1.52 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);

AT 8.7 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s3_cape',   'rect',    185, 534, 154, 54,  '#D32F2F', 27),
  ('s3_neck',   'rect',    185, 508, 30,  26,  '#E5B89B', 6),
  ('s3_ear_l',  'ellipse', 133, 464, 16,  24,  '#E5B89B', 0),
  ('s3_ear_r',  'ellipse', 237, 464, 16,  24,  '#E5B89B', 0),
  ('s3_head',   'rect',    185, 462, 102, 104, '#F6CCB0', 24),
  ('s3_hood',   'rect',    185, 428, 106, 40,  '#FBBF24', 20),
  ('s3_b3_box', 'rect',    185, 598, 286, 72,  '#0B0D12', 12);

AT 8.7 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s3_mask',  'path', 185, 454, 106, 42, '#38BDF8', 'M0 0 L18 16 L53 22 L88 16 L106 0 L102 38 L72 42 L53 30 L34 42 L4 38 Z'),
  ('s3_nose',  'path', 185, 472, 12,  16, '#D49A7A', 'M4 0 L12 13 L0 16 L3 13 L7 11 L1 0 Z'),
  ('s3_spark', 'path', 252, 426, 26,  30, '#EF4444', 'M13 0 L0 17 L11 17 L7 30 L26 13 L13 13 Z');

AT 8.7 INSERT INTO layers (id, type, x, y, width, height, color) VALUES
  ('s3_eye_l', 'ellipse', 165, 460, 26, 16, '#FFFFFF'),
  ('s3_eye_r', 'ellipse', 205, 460, 26, 16, '#FFFFFF'),
  ('s3_pup_l', 'ellipse', 167, 460, 10, 10, '#0B0D12'),
  ('s3_pup_r', 'ellipse', 203, 460, 10, 10, '#0B0D12');

AT 8.7 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
  ('s3_brow_l', 'rect', 167, 448, 26, 7,  '#0B0D12', 3,  20),
  ('s3_brow_r', 'rect', 203, 448, 26, 7,  '#0B0D12', 3, -20),
  ('s3_mouth',  'rect', 185, 494, 34, 10, '#FFFFFF', 3,  0);

AT 8.7 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s3_txt', 'text', 'Тревога превращается в злость\nи жёсткий контроль над всеми', 'Rubik', 185, 592, 15, '#FFFFFF');

-- Микро-движение строго в фокусе (9.2 -> 11.5s): пульсация искры и сдвиг бровей
AT 9.2 UPDATE layers SET scale = 124 WHERE id = 's3_spark' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 9.2 UPDATE layers SET y = 451 WHERE id IN ('s3_brow_l', 's3_brow_r') WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
-- ============================================================================
-- КАДР 4 [12.0 — 15.6s]: УСТАЛОСТЬ (Опущенные веки и слеза)
-- ============================================================================
AT 12.0 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 12.3 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('s4_cape',   'rect',    435, 534, 122, 44, '#D32F2F', 22),
('s4_neck',   'rect',    435, 512, 24,  22, '#E5B89B', 6),
('s4_ear_l',  'ellipse', 392, 474, 14,  20, '#E5B89B', 0),
('s4_ear_r',  'ellipse', 478, 474, 14,  20, '#E5B89B', 0),
('s4_head',   'rect',    435, 472, 84,  88, '#F6CCB0', 22),
('s4_hood',   'rect',    435, 444, 88,  34, '#FBBF24', 18),
('s4_b4_box', 'rect',    435, 592, 138, 78, '#FFFFFF', 10);
AT 12.3 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('s4_mask', 'path', 435, 466, 88, 36, '#38BDF8', 'M0 0 L16 14 L44 18 L72 14 L88 0 L84 32 L60 36 L44 26 L28 36 L4 32 Z'),
('s4_nose', 'path', 435, 482, 10, 14, '#D49A7A', 'M3 0 L10 11 L0 14 L2 11 L6 9 L1 0 Z');
AT 12.3 INSERT INTO layers (id, type, x, y, width, height, color) VALUES
('s4_eye_l', 'ellipse', 418, 472, 22, 16, '#FFFFFF'),
('s4_eye_r', 'ellipse', 452, 472, 22, 16, '#FFFFFF'),
('s4_pup_l', 'ellipse', 418, 474, 8,  8,  '#0B0D12'),
('s4_pup_r', 'ellipse', 452, 474, 8,  8,  '#0B0D12'),
('s4_tear',  'ellipse', 410, 480, 6,  9,  '#0284C7');
AT 12.3 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
('s4_brow_l', 'rect', 418, 458, 20, 5, '#0B0D12', 2, -16),
('s4_brow_r', 'rect', 452, 458, 20, 5, '#0B0D12', 2,  16),
('s4_mouth',  'rect', 435, 502, 18, 4, '#0B0D12', 2,  0);
AT 12.3 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s4_txt', 'text', 'Но броня\nне лечит боль —\nона выматывает', 'Rubik', 435, 578, 13, '#0B0D12');
-- Микро-движение строго в фокусе (12.8 -> 15.1s): катится слеза, плечи опускаются
AT 12.8 UPDATE layers SET y = 502 WHERE id = 's4_tear' WITH (duration = 1.9, ease = 'in');
AT 12.8 UPDATE layers SET y = 538 WHERE id = 's4_cape' WITH (duration = 1.1, ease = 'inOut', repeat = 1, yoyo = true);
-- ============================================================================
-- КАДР 5 [15.6 — 19.0s]: ПРИНЯТИЕ (Мягкий взгляд и спокойная улыбка)
-- ============================================================================
AT 15.6 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 15.9 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('s5_cape',   'rect',    105, 818, 122, 44, '#D32F2F', 22),
('s5_neck',   'rect',    105, 796, 24,  22, '#E5B89B', 6),
('s5_ear_l',  'ellipse', 62,  758, 14,  20, '#E5B89B', 0),
('s5_ear_r',  'ellipse', 148, 758, 14,  20, '#E5B89B', 0),
('s5_head',   'rect',    105, 756, 84,  88, '#F6CCB0', 22),
('s5_hood',   'rect',    105, 728, 88,  34, '#FBBF24', 18),
('s5_b5_box', 'rect',    105, 882, 140, 68, '#FFFFFF', 10);
AT 15.9 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('s5_mask', 'path', 105, 750, 88, 36, '#38BDF8', 'M0 0 L16 14 L44 18 L72 14 L88 0 L84 32 L60 36 L44 26 L28 36 L4 32 Z'),
('s5_nose', 'path', 105, 766, 10, 14, '#D49A7A', 'M3 0 L10 11 L0 14 L2 11 L6 9 L1 0 Z');
AT 15.9 INSERT INTO layers (id, type, x, y, width, height, color) VALUES
('s5_eye_l', 'ellipse', 88,  754, 22, 20, '#FFFFFF'),
('s5_eye_r', 'ellipse', 122, 754, 22, 20, '#FFFFFF'),
('s5_pup_l', 'ellipse', 88,  754, 9,  9,  '#0B0D12'),
('s5_pup_r', 'ellipse', 122, 754, 9,  9,  '#0B0D12');
AT 15.9 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
('s5_brow_l', 'rect', 88,  740, 20, 5, '#0B0D12', 2, -6),
('s5_brow_r', 'rect', 122, 740, 20, 5, '#0B0D12', 2,  6),
('s5_mouth',  'rect', 105, 784, 22, 6, '#0B0D12', 3,  0);
AT 15.9 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s5_txt', 'text', 'Признать уязвимость —\nэто и есть смелость', 'Rubik', 105, 876, 13, '#0B0D12');
-- Микро-движение строго в фокусе (16.4 -> 18.5s): рот раскрывается в тёплую улыбку, вдох плечами
AT 16.4 UPDATE layers SET width = 28, height = 13, radius = 7 WHERE id = 's5_mouth' WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 16.4 UPDATE layers SET y = 814 WHERE id = 's5_cape' WITH (duration = 1.0, ease = 'inOut', repeat = 1, yoyo = true);
-- ============================================================================
-- КАДР 6 [19.0 — 22.0s]: ФИНАЛЬНЫЙ ВЫВОД И ОТЪЕЗД НА ВСЮ СТРАНИЦУ
-- ============================================================================
AT 19.0 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 19.2 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 712, 14, '#38BDF8'),
('t6_main', 'text', 'НАСТОЯЩАЯ СИЛА —\nНЕ В ЖЕЛЕЗНОЙ МАСКЕ,\nА В ЧЕСТНОСТИ С СОБОЙ.', 'Oswald', 355, 776, 17, '#FACC15'),
('t6_note', 'text', 'Сохрани, чтобы вспомнить в трудный момент →', 'Caveat', 355, 868, 16, '#FFFFFF'),
('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8');
AT 19.8 UPDATE layers SET scale = 104 WHERE id = 't6_main' WITH (duration = 0.5, ease = 'inOut', repeat = 1, yoyo = true);
-- Финальный отъезд на всю собранную страницу комикса [20.7 — 22.0s]
AT 20.7 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);

---
