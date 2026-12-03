-- ============================================================================
-- 🦸 КОМИКС «МЕЖДУ ВСТРЕЧАМИ» — ПРЯМОЙ И ОБРАТНЫЙ ТРАНСТРАВ + ЧИСТЫЙ Z-ORDER
-- Формат: 540x960 (9:16), 60 fps, длительность 26.0 с
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 26.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- СЛОЙ 1: БАЗОВЫЕ ПОДЛОЖКИ 6 ПАНЕЛЕЙ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bg_1', 'rect', 94,  218, 160, 300, '#1E1B2E', 0, 100),
  ('bg_2', 'rect', 344, 227, 360, 320, '#BAE6FD', 0, 100),
  ('bg_3', 'rect', 185, 510, 340, 310, '#FECACA', 0, 100),
  ('bg_4', 'rect', 435, 522, 180, 290, '#1E293B', 0, 100),
  ('bg_5', 'rect', 105, 800, 180, 290, '#FDE68A', 0, 100),
  ('bg_6', 'rect', 355, 800, 340, 290, '#0B0D12', 0, 100);

-- ============================================================================
-- СЛОЙ 2: МИРЫ И ГЕРОИ (СТРОГИЙ ПОРЯДОК: БАЗА -> МАСКА -> ГЛАЗА -> БРОВИ/РОТ)
-- ============================================================================

-- --- КАДР 1: БДИТЕЛЬНОСТЬ (x=94, y=218) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w1_moon',  'ellipse', 142, 106, 36,  36,  '#FEF08A', 0,  100, 90),
  ('w1_bld_l', 'rect',    32,  210, 48,  130, '#0F172A', 0,  100, 100),
  ('w1_bld_r', 'rect',    156, 200, 52,  150, '#0F172A', 0,  100, 100),
  ('h1_cape',  'rect',    94,  242, 146, 54,  '#D32F2F', 26, 100, 100),
  ('h1_neck',  'rect',    94,  215, 28,  26,  '#E5B89B', 6,  100, 100),
  ('h1_ear_l', 'ellipse', 44,  172, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h1_ear_r', 'ellipse', 144, 172, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h1_head',  'rect',    94,  170, 98,  104, '#F6CCB0', 26, 100, 100),
  ('h1_hood',  'rect',    94,  136, 102, 40,  '#FBBF24', 20, 100, 100);
-- Маска рисуется ДО глаз!
INSERT INTO layers (id, type, x, y, width, height, color, scale, opacity, d) VALUES
  ('h1_mask', 'path', 94, 164, 102, 42, '#38BDF8', 100, 100, 'M0 0 L18 16 L51 22 L84 16 L102 0 L98 38 L70 42 L51 30 L32 42 L4 38 Z');
-- Глаза, зрачки, брови и рот поверх маски
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('h1_eye_l', 'ellipse', 74,  168, 26, 24, '#FFFFFF', 0, 100, 100),
  ('h1_eye_r', 'ellipse', 114, 168, 26, 24, '#FFFFFF', 0, 100, 100),
  ('h1_pup_l', 'ellipse', 71,  168, 10, 10, '#0B0D12', 0, 100, 100),
  ('h1_pup_r', 'ellipse', 111, 168, 10, 10, '#0B0D12', 0, 100, 100),
  ('h1_brow_l','rect',    74,  152, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h1_brow_r','rect',    114, 152, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h1_mouth', 'rect',    94,  202, 26, 5,  '#0B0D12', 3, 100, 100);

-- --- КАДР 2: ТРЕВОГА (x=344, y=227) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w2_aura',   'ellipse', 344, 185, 240, 240, '#7DD3FC', 0,  100, 50),
  ('w2_card_l', 'rect',    195, 160, 88,  54,  '#FFFFFF', 10, 100, 95),
  ('w2_card_r', 'rect',    495, 150, 84,  56,  '#FEF3C7', 10, 100, 95),
  ('h2_cape',   'rect',    344, 254, 174, 62,  '#D32F2F', 30, 100, 100),
  ('h2_neck',   'rect',    344, 224, 34,  30,  '#E5B89B', 8,  100, 100),
  ('h2_ear_l',  'ellipse', 284, 174, 20,  28,  '#E5B89B', 0,  100, 100),
  ('h2_ear_r',  'ellipse', 404, 174, 20,  28,  '#E5B89B', 0,  100, 100),
  ('h2_head',   'rect',    344, 172, 118, 124, '#F6CCB0', 30, 100, 100),
  ('h2_hood',   'rect',    344, 132, 122, 48,  '#FBBF24', 24, 100, 100);
INSERT INTO layers (id, type, x, y, width, height, color, scale, opacity, d) VALUES
  ('h2_mask', 'path', 344, 164, 122, 50, '#38BDF8', 100, 100, 'M0 0 L22 20 L61 26 L100 20 L122 0 L118 46 L84 50 L61 36 L38 50 L4 46 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('h2_eye_l',  'ellipse', 320, 170, 32, 32, '#FFFFFF', 0, 100, 100),
  ('h2_eye_r',  'ellipse', 368, 170, 32, 32, '#FFFFFF', 0, 100, 100),
  ('h2_pup_l',  'ellipse', 320, 168, 10, 10, '#0B0D12', 0, 100, 100),
  ('h2_pup_r',  'ellipse', 368, 168, 10, 10, '#0B0D12', 0, 100, 100),
  ('h2_brow_l', 'rect',    320, 148, 28, 7,  '#0B0D12', 3, 100, 100),
  ('h2_brow_r', 'rect',    368, 148, 28, 7,  '#0B0D12', 3, 100, 100),
  ('h2_mouth',  'rect',    344, 210, 22, 14, '#0B0D12', 7, 100, 100);

-- --- КАДР 3: РАЗДРАЖЕНИЕ (x=185, y=510) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w3_wall_l', 'rect',    40,  495, 96,  140, '#FCA5A5', 8,  100, 95),
  ('w3_wall_r', 'rect',    330, 495, 96,  140, '#FCA5A5', 8,  100, 95),
  ('h3_cape',   'rect',    185, 540, 180, 64,  '#D32F2F', 30, 100, 100),
  ('h3_neck',   'rect',    185, 510, 34,  30,  '#E5B89B', 8,  100, 100),
  ('h3_ear_l',  'ellipse', 124, 460, 20,  28,  '#E5B89B', 0,  100, 100),
  ('h3_ear_r',  'ellipse', 246, 460, 20,  28,  '#E5B89B', 0,  100, 100),
  ('h3_head',   'rect',    185, 458, 120, 124, '#F6CCB0', 28, 100, 100),
  ('h3_hood',   'rect',    185, 418, 124, 48,  '#FBBF24', 24, 100, 100);
INSERT INTO layers (id, type, x, y, width, height, color, scale, opacity, d) VALUES
  ('h3_mask', 'path', 185, 450, 124, 50, '#38BDF8', 100, 100, 'M0 0 L22 20 L62 26 L102 20 L124 0 L120 46 L86 50 L62 36 L38 50 L4 46 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('h3_eye_l',  'ellipse', 161, 456, 30, 18, '#FFFFFF', 0, 100, 100),
  ('h3_eye_r',  'ellipse', 209, 456, 30, 18, '#FFFFFF', 0, 100, 100),
  ('h3_pup_l',  'ellipse', 163, 456, 12, 12, '#0B0D12', 0, 100, 100),
  ('h3_pup_r',  'ellipse', 207, 456, 12, 12, '#0B0D12', 0, 100, 100),
  ('h3_brow_l', 'rect',    163, 442, 30, 8,  '#0B0D12', 4, 100, 100),
  ('h3_brow_r', 'rect',    207, 442, 30, 8,  '#0B0D12', 4, 100, 100),
  ('h3_mouth',  'rect',    185, 496, 40, 12, '#FFFFFF', 4, 100, 100);

-- --- КАДР 4: УСТАЛОСТЬ (x=435, y=510) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w4_win',    'rect',    494, 418, 66,  84,  '#334155', 4,  100, 100),
  ('h4_cape',   'rect',    435, 540, 144, 52,  '#D32F2F', 26, 100, 100),
  ('h4_neck',   'rect',    435, 514, 28,  26,  '#E5B89B', 6,  100, 100),
  ('h4_ear_l',  'ellipse', 384, 472, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h4_ear_r',  'ellipse', 486, 472, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h4_head',   'rect',    435, 470, 98,  104, '#F6CCB0', 26, 100, 100),
  ('h4_hood',   'rect',    435, 436, 102, 40,  '#FBBF24', 20, 100, 100);
INSERT INTO layers (id, type, x, y, width, height, color, scale, opacity, d) VALUES
  ('h4_mask', 'path', 435, 464, 102, 42, '#38BDF8', 100, 100, 'M0 0 L18 16 L51 22 L84 16 L102 0 L98 38 L70 42 L51 30 L32 42 L4 38 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('h4_eye_l',  'ellipse', 415, 470, 26, 18, '#FFFFFF', 0, 100, 100),
  ('h4_eye_r',  'ellipse', 455, 470, 26, 18, '#FFFFFF', 0, 100, 100),
  ('h4_pup_l',  'ellipse', 415, 472, 9,  9,  '#0B0D12', 0, 100, 100),
  ('h4_pup_r',  'ellipse', 455, 472, 9,  9,  '#0B0D12', 0, 100, 100),
  ('h4_brow_l', 'rect',    415, 454, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h4_brow_r', 'rect',    455, 454, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h4_mouth',  'rect',    435, 504, 22, 5,  '#0B0D12', 3, 100, 100);

-- --- КАДР 5: ПРИНЯТИЕ (x=105, y=800) ---
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w5_sun',    'ellipse', 156, 704, 72,  72,  '#F59E0B', 0,  100, 95),
  ('w5_hill',   'ellipse', 105, 855, 240, 92,  '#86EFAC', 0,  100, 100),
  ('h5_cape',   'rect',    105, 824, 144, 52,  '#D32F2F', 26, 100, 100),
  ('h5_neck',   'rect',    105, 798, 28,  26,  '#E5B89B', 6,  100, 100),
  ('h5_ear_l',  'ellipse', 54,  756, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h5_ear_r',  'ellipse', 156, 756, 16,  24,  '#E5B89B', 0,  100, 100),
  ('h5_head',   'rect',    105, 754, 98,  104, '#F6CCB0', 26, 100, 100),
  ('h5_hood',   'rect',    105, 720, 102, 40,  '#FBBF24', 20, 100, 100);
INSERT INTO layers (id, type, x, y, width, height, color, scale, opacity, d) VALUES
  ('h5_mask', 'path', 105, 748, 102, 42, '#38BDF8', 100, 100, 'M0 0 L18 16 L51 22 L84 16 L102 0 L98 38 L70 42 L51 30 L32 42 L4 38 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('h5_eye_l',  'ellipse', 85,  752, 26, 24, '#FFFFFF', 0, 100, 100),
  ('h5_eye_r',  'ellipse', 125, 752, 26, 24, '#FFFFFF', 0, 100, 100),
  ('h5_pup_l',  'ellipse', 85,  752, 10, 10, '#0B0D12', 0, 100, 100),
  ('h5_pup_r',  'ellipse', 125, 752, 10, 10, '#0B0D12', 0, 100, 100),
  ('h5_brow_l', 'rect',    85,  736, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h5_brow_r', 'rect',    125, 736, 24, 6,  '#0B0D12', 3, 100, 100),
  ('h5_mouth',  'rect',    105, 786, 26, 7,  '#0B0D12', 4, 100, 100);

-- Начальные углы бровей
UPDATE layers SET rotation =  4  WHERE id = 'h1_brow_l';
UPDATE layers SET rotation = -4  WHERE id = 'h1_brow_r';
UPDATE layers SET rotation = -16 WHERE id = 'h2_brow_l';
UPDATE layers SET rotation =  16 WHERE id = 'h2_brow_r';
UPDATE layers SET rotation =  20 WHERE id = 'h3_brow_l';
UPDATE layers SET rotation = -20 WHERE id = 'h3_brow_r';
UPDATE layers SET rotation = -16 WHERE id = 'h4_brow_l';
UPDATE layers SET rotation =  16 WHERE id = 'h4_brow_r';
UPDATE layers SET rotation = -6  WHERE id = 'h5_brow_l';
UPDATE layers SET rotation =  6  WHERE id = 'h5_brow_r';

-- ============================================================================
-- СЛОЙ 3: МАСКА-СЕТКА КОМИКСА И ЖУРНАЛЬНАЯ ШАПКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('m_top',    'rect', 270, 36,  900, 74,  '#F5F1E6', 0, 100),
('m_bottom', 'rect', 270, 948, 900, 24,  '#F5F1E6', 0, 100),
('m_left',   'rect', -9,  480, 54,  960, '#F5F1E6', 0, 100),
('m_right',  'rect', 549, 480, 54,  960, '#F5F1E6', 0, 100),
('m_rim_t',  'rect', 270, 71,  504, 6,   '#0B0D12', 0, 100),
('m_rim_b',  'rect', 270, 939, 504, 6,   '#0B0D12', 0, 100),
('m_rim_l',  'rect', 21,  505, 6,   874, '#0B0D12', 0, 100),
('m_rim_r',  'rect', 519, 505, 6,   874, '#0B0D12', 0, 100),
('m_div_v1', 'rect', 168, 222, 8,   304, '#0B0D12', 0, 100),
('m_div_v2', 'rect', 350, 514, 8,   296, '#0B0D12', 0, 100),
('m_div_v3', 'rect', 190, 800, 8,   280, '#0B0D12', 0, 100);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('m_div_h1', 'path', 270, 368, 504, 28, '#0B0D12', 100, 'M0 0 L504 18 L504 28 L0 10 Z'),
('m_div_h2', 'path', 270, 660, 504, 10, '#0B0D12', 100, 'M0 0 L504 0 L504 10 L0 10 Z');
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('l1_brand_bg', 'rect', 118, 45, 196, 38, '#0B0D12', 3, 100),
('l1_issue_bg', 'rect', 478, 45, 76,  38, '#D32F2F', 3, 100);
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('l1_brand_txt', 'text', 'МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 118, 53, 17, '#F5F1E6', 100),
('l1_topic_txt', 'text', 'ГЕРОЙ ПОД МАСКОЙ', 'Oswald', 330, 53, 17, '#0B0D12', 100),
('l1_issue_txt', 'text', '#05',               'Oswald', 478, 53, 17, '#FFFFFF', 100);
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
-- ТАЙМЛАЙН: ПРЯМОЙ И ОБРАТНЫЙ ТРАНСТРАВ НА КАЖДОЙ ПАНЕЛИ
-- ============================================================================
-- [0.0 — 1.4s] Общий план страницы комикса
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.3, ease = 'linear');
-- КАДР 1 [1.4 — 5.3s]: Наезд + Прямой транстрав -> Обратный транстрав при отъезде
AT 1.4 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 1.4 UPDATE layers SET scale = 60, x = 126, y = 132 WHERE id = 'w1_moon'  WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 1.4 UPDATE layers SET scale = 65, x = 52,  y = 216 WHERE id = 'w1_bld_l' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 1.4 UPDATE layers SET scale = 65, x = 136, y = 210 WHERE id = 'w1_bld_r' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 1.4 UPDATE layers SET scale = 82 WHERE id LIKE 'h1_%' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 1.9 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('d1_win1', 'rect', 48,  196, 5,   7,  '#FACC15', 1),
('d1_win2', 'rect', 132, 188, 5,   7,  '#38BDF8', 1),
('b1_box',  'rect', 96,  302, 120, 62, '#FFFFFF', 10);
AT 1.9 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t1_txt', 'text', 'Всегда начеку:\nошибаться нельзя', 'Rubik', 96, 296, 13, '#0B0D12');
AT 2.4 UPDATE layers SET x = 78 WHERE id = 'h1_pup_l' WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
AT 2.4 UPDATE layers SET x = 118 WHERE id = 'h1_pup_r' WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
-- Отъезд из Кадра 1 + ОБРАТНЫЙ ТРАНСТРАВ (мир и герой возвращаются к scale=100)
AT 4.75 UPDATE camera SET x = 185, y = 222, zoom = 1.25 WITH (duration = 0.6, ease = 'inOut');
AT 4.75 UPDATE layers SET scale = 100, x = 142, y = 106 WHERE id = 'w1_moon'  WITH (duration = 0.6, ease = 'inOut');
AT 4.75 UPDATE layers SET scale = 100, x = 32,  y = 210 WHERE id = 'w1_bld_l' WITH (duration = 0.6, ease = 'inOut');
AT 4.75 UPDATE layers SET scale = 100, x = 156, y = 200 WHERE id = 'w1_bld_r' WITH (duration = 0.6, ease = 'inOut');
AT 4.75 UPDATE layers SET scale = 100 WHERE id LIKE 'h1_%' WITH (duration = 0.6, ease = 'inOut');
-- КАДР 2 [5.35 — 9.5s]: Наезд + Прямой транстрав -> Обратный транстрав
AT 5.35 UPDATE camera SET x = 344, y = 227, zoom = 1.52 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 5.35 UPDATE layers SET scale = 68, x = 232, y = 166 WHERE id = 'w2_card_l' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 5.35 UPDATE layers SET scale = 68, x = 456, y = 158 WHERE id = 'w2_card_r' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 5.35 UPDATE layers SET scale = 65 WHERE id = 'w2_aura' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 5.35 UPDATE layers SET scale = 84 WHERE id LIKE 'h2_%' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 5.9 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('d2_l1', 'rect', 232, 162, 42,  5,  '#EF4444', 2),
('d2_r1', 'rect', 456, 154, 40,  5,  '#F59E0B', 2),
('b2_box','rect', 344, 304, 296, 64, '#FFFFFF', 12);
AT 5.9 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('d2_sweat', 'path', 402, 144, 11, 16, '#0284C7', 'M5.5 0 C5.5 0 11 7 11 11 A5.5 5.5 0 1 1 0 11 C0 7 5.5 0 5.5 0 Z');
AT 5.9 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t2_txt', 'text', 'Но под маской страшно:\n«А вдруг я не справлюсь?»', 'Rubik', 344, 298, 15, '#0B0D12');
AT 6.3 UPDATE layers SET y = 172 WHERE id = 'd2_sweat' WITH (duration = 1.8, ease = 'in');
AT 6.3 UPDATE layers SET x = 316 WHERE id = 'h2_pup_l' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 6.3 UPDATE layers SET x = 364 WHERE id = 'h2_pup_r' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
-- Отъезд из Кадра 2 + ОБРАТНЫЙ ТРАНСТРАВ
AT 8.95 UPDATE camera SET x = 270, y = 360, zoom = 1.05 WITH (duration = 0.65, ease = 'inOut');
AT 8.95 UPDATE layers SET scale = 100, x = 195, y = 160 WHERE id = 'w2_card_l' WITH (duration = 0.65, ease = 'inOut');
AT 8.95 UPDATE layers SET scale = 100, x = 495, y = 150 WHERE id = 'w2_card_r' WITH (duration = 0.65, ease = 'inOut');
AT 8.95 UPDATE layers SET scale = 100 WHERE id = 'w2_aura' WITH (duration = 0.65, ease = 'inOut');
AT 8.95 UPDATE layers SET scale = 100 WHERE id LIKE 'h2_%' WITH (duration = 0.65, ease = 'inOut');
-- КАДР 3 [9.6 — 13.9s]: Наезд + Прямой транстрав -> Обратный транстрав
AT 9.6 UPDATE camera SET x = 185, y = 510, zoom = 1.56 WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 9.6 UPDATE layers SET scale = 68, x = 74,  y = 495 WHERE id = 'w3_wall_l' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 9.6 UPDATE layers SET scale = 68, x = 296, y = 495 WHERE id = 'w3_wall_r' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 9.6 UPDATE layers SET scale = 84 WHERE id LIKE 'h3_%' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 10.2 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('d3_brk1', 'rect', 72,  482, 28,  10, '#F87171', 2),
('d3_brk2', 'rect', 298, 496, 28,  10, '#F87171', 2),
('b3_box',  'rect', 185, 598, 286, 72, '#0B0D12', 12);
AT 10.2 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('d3_spark', 'path', 252, 428, 24, 28, '#EF4444', 'M12 0 L0 16 L10 16 L6 28 L24 12 L12 12 Z');
AT 10.2 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t3_txt', 'text', 'Тревога превращается в злость\nи жёсткий контроль над всеми', 'Rubik', 185, 592, 15, '#FFFFFF');
AT 10.7 UPDATE layers SET scale = 124 WHERE id = 'd3_spark' WITH (duration = 0.35, ease = 'inOut', repeat = 4, yoyo = true);
AT 10.7 UPDATE layers SET y = 446 WHERE id IN ('h3_brow_l', 'h3_brow_r') WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
-- Отъезд из Кадра 3 + ОБРАТНЫЙ ТРАНСТРАВ
AT 13.35 UPDATE camera SET x = 310, y = 510, zoom = 1.25 WITH (duration = 0.6, ease = 'inOut');
AT 13.35 UPDATE layers SET scale = 100, x = 40,  y = 495 WHERE id = 'w3_wall_l' WITH (duration = 0.6, ease = 'inOut');
AT 13.35 UPDATE layers SET scale = 100, x = 330, y = 495 WHERE id = 'w3_wall_r' WITH (duration = 0.6, ease = 'inOut');
AT 13.35 UPDATE layers SET scale = 100 WHERE id LIKE 'h3_%' WITH (duration = 0.6, ease = 'inOut');
-- КАДР 4 [13.95 — 18.2s]: Наезд + Прямой транстрав -> Обратный транстрав
AT 13.95 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 13.95 UPDATE layers SET scale = 65, x = 486, y = 418 WHERE id = 'w4_win' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 13.95 UPDATE layers SET scale = 82 WHERE id LIKE 'h4_%' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 14.5 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('d4_win_h', 'rect',    486, 418, 42,  3,  '#0F172A', 0),
('d4_win_v', 'rect',    486, 418, 3,   54, '#0F172A', 0),
('d4_rain',  'rect',    478, 406, 3,   10, '#7DD3FC', 2),
('d4_tear',  'ellipse', 412, 480, 5,   8,  '#38BDF8', 0),
('b4_box',   'rect',    435, 592, 134, 78, '#FFFFFF', 10);
AT 14.5 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t4_txt', 'text', 'Но броня\nне лечит боль —\nона выматывает', 'Rubik', 435, 578, 13, '#0B0D12');
AT 15.0 UPDATE layers SET y = 502 WHERE id = 'd4_tear' WITH (duration = 1.8, ease = 'in');
AT 15.0 UPDATE layers SET y = 430 WHERE id = 'd4_rain' WITH (duration = 0.7, ease = 'linear', repeat = 2);
-- Отъезд из Кадра 4 + ОБРАТНЫЙ ТРАНСТРАВ
AT 17.65 UPDATE camera SET x = 270, y = 650, zoom = 1.08 WITH (duration = 0.65, ease = 'inOut');
AT 17.65 UPDATE layers SET scale = 100, x = 494, y = 418 WHERE id = 'w4_win' WITH (duration = 0.65, ease = 'inOut');
AT 17.65 UPDATE layers SET scale = 100 WHERE id LIKE 'h4_%' WITH (duration = 0.65, ease = 'inOut');
-- КАДР 5 [18.3 — 22.5s]: Наезд + Прямой транстрав -> Обратный транстрав
AT 18.3 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.3 UPDATE layers SET scale = 65, x = 148, y = 708 WHERE id = 'w5_sun'  WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.3 UPDATE layers SET scale = 72, x = 105, y = 838 WHERE id = 'w5_hill' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.3 UPDATE layers SET scale = 82 WHERE id LIKE 'h5_%' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.9 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('d5_sun_core', 'ellipse', 148, 708, 28,  28, '#FEF08A', 0),
('b5_box',      'rect',    107, 882, 134, 68, '#FFFFFF', 10);
AT 18.9 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t5_txt', 'text', 'Признать уязвимость —\nэто и есть смелость', 'Rubik', 107, 876, 13, '#0B0D12');
AT 19.4 UPDATE layers SET width = 32, height = 14, radius = 7 WHERE id = 'h5_mouth' WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 19.4 UPDATE layers SET scale = 115 WHERE id = 'd5_sun_core' WITH (duration = 1.0, ease = 'inOut', repeat = 1, yoyo = true);
-- Отъезд из Кадра 5 + ОБРАТНЫЙ ТРАНСТРАВ
AT 21.85 UPDATE camera SET x = 230, y = 800, zoom = 1.25 WITH (duration = 0.55, ease = 'inOut');
AT 21.85 UPDATE layers SET scale = 100, x = 156, y = 704 WHERE id = 'w5_sun'  WITH (duration = 0.55, ease = 'inOut');
AT 21.85 UPDATE layers SET scale = 100, x = 105, y = 855 WHERE id = 'w5_hill' WITH (duration = 0.55, ease = 'inOut');
AT 21.85 UPDATE layers SET scale = 100 WHERE id LIKE 'h5_%' WITH (duration = 0.55, ease = 'inOut');
-- КАДР 6 И ФИНАЛЬНЫЙ ОТЪЕЗД НА ВСЮ СТРАНИЦУ [22.4 — 26.0s]
AT 22.4 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 22.7 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 712, 14, '#38BDF8'),
('t6_main', 'text', 'НАСТОЯЩАЯ СИЛА —\nНЕ В ЖЕЛЕЗНОЙ МАСКЕ,\nА В ЧЕСТНОСТИ С СОБОЙ.', 'Oswald', 355, 776, 17, '#FACC15'),
('t6_note', 'text', 'Сохрани, чтобы вспомнить в трудный момент →', 'Caveat', 355, 868, 16, '#FFFFFF'),
('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8');
-- Финальный отъезд на всю собранную страницу комикса [24.4 — 26.0s]
AT 24.4 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
