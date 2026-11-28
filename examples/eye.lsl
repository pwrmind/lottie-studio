-- ============================================================================
-- 👁️ ART ABSTRACTION — ПОП-АРТ ПОСТЕР (LSL STUDIO)
-- Формат: 540x960 (9:16), 60 fps, длительность 14.0 с
-- Палитра: #FACC15 (жёлтый), #0284C7 (синий), #EF4444 (красный), #0B0D12 (тушь)
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 14.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. АБСТРАКТНЫЙ ЦВЕТНОЙ ФОН (КРАСНЫЙ, СИНИЙ, ЖЁЛТЫЙ)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bg_red', 'rect', 270, 480, 540, 960, '#EF4444', 0, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  -- Левая верхняя жёлтая волна и синяя полоса
  ('bg_yellow_tl', 'path', 95,  135, 190, 270, '#FACC15', 100, 'M0 0 L190 0 C135 95 65 185 0 270 Z'),
  ('bg_blue_tl',   'path', 135, 220, 270, 440, '#0284C7', 100, 'M115 0 L270 0 C220 145 125 290 0 440 L0 215 Z'),
  -- Большая жёлтая диагональная волна снизу слева
  ('bg_yellow_bot','path', 270, 690, 540, 540, '#FACC15', 100, 'M0 240 C95 115 195 35 285 0 C275 145 255 285 235 415 C345 355 445 315 540 305 L540 540 L0 540 Z'),
  -- Синий абстрактный всплеск справа под глазом
  ('bg_blue_mid',  'path', 375, 585, 330, 310, '#0284C7', 100, 'M45 65 C115 15 215 0 330 25 L330 165 C255 155 215 195 235 245 C165 225 95 255 0 310 C15 215 25 135 45 65 Z'),
  -- Красный острый клин слева снизу
  ('bg_red_wedge', 'path', 235, 680, 120, 260, '#EF4444', 100, 'M110 0 L120 140 L0 260 C35 165 75 75 110 0 Z');

-- ============================================================================
-- 2. ВЕРХНЯЯ ТИПОГРАФИКА "ART" И ДИАГОНАЛЬНАЯ ЛЕНТА "abstraction"
-- ============================================================================
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('txt_art_bg', 'text', 'ART', 'Montserrat', 108, 178, 118, '#0B0D12', 100);

-- Чёрная диагональная бровь-лента под углом -25°
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity, rotation) VALUES
  ('ribbon_ink', 'rect', 215, 205, 520, 58, '#0B0D12', 4, 100, -25);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('brow_tail', 'path', 445, 132, 185, 115, '#0B0D12', 100, 'M0 12 Q85 18 185 115 Q115 62 12 48 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity, rotation) VALUES
  ('txt_abstr', 'text', 'abstraction', 'JetBrains Mono', 162, 226, 26, '#FFFFFF', 100, -25);

-- ============================================================================
-- 3. ЦЕНТРАЛЬНЫЙ ГЛАЗ, МНОГОСЛОЙНАЯ РАДУЖКА И РЕСНИЦЫ
-- ============================================================================
-- Голубая дуга верхнего века и жёлтая световая полоса
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('lid_blue',   'path', 275, 315, 490, 225, '#38BDF8', 100, 'M0 195 C95 35 315 -15 490 95 L490 165 C325 55 115 85 15 225 Z'),
  ('lid_yellow', 'path', 265, 292, 425, 135, '#FACC15', 100, 'M10 125 C115 15 295 -5 420 75 L405 98 C285 25 120 42 25 135 Z');

-- Белок глаза и боковые голубые тени
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('eye_sclera', 'path', 272, 412, 456, 214, '#FFFFFF', 100, 'M0 112 C95 8 335 4 456 108 C335 212 95 214 0 112 Z'),
  ('sclera_sh_l','path', 135, 412, 72,  148, '#7DD3FC', 85,  'M58 0 C18 38 14 108 62 148 L72 136 C36 98 38 42 68 12 Z'),
  ('sclera_sh_r','path', 402, 412, 72,  148, '#7DD3FC', 85,  'M14 0 C54 38 58 108 10 148 L0 136 C36 98 34 42 4 12 Z');

-- Многослойная радужка, жёлтый сектор, зрачок и блики
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('iris_outer', 'ellipse', 268, 408, 174, 174, '#0284C7', 0, 100),
  ('iris_ring',  'ellipse', 268, 408, 134, 134, '#38BDF8', 0, 100),
  ('iris_mid',   'ellipse', 268, 408, 106, 106, '#0369A1', 0, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('iris_yellow_arc', 'path', 216, 414, 34, 88, '#FACC15', 100, 'M28 0 C6 24 6 64 34 88 L22 76 C6 56 6 32 20 12 Z');

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('pupil_core', 'ellipse', 272, 405, 62, 62, '#0B0D12', 0, 100),
  ('glint_big',  'ellipse', 238, 378, 36, 36, '#FFFFFF', 0, 100),
  ('glint_mid',  'ellipse', 256, 416, 14, 14, '#FFFFFF', 0, 100),
  ('glint_dot',  'ellipse', 284, 386, 7,  7,  '#FFFFFF', 0, 100);

-- Контур век, пышные верхние ресницы и верхняя дуга
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('eye_top_rim', 'path', 285, 365, 510, 165, '#0B0D12', 100, 'M0 128 C105 8 345 4 510 132 L510 165 C345 48 105 32 0 142 Z'),
  ('eye_bot_rim', 'path', 272, 488, 456, 68,  '#0B0D12', 100, 'M0 4 C115 62 335 62 456 0 C335 46 115 46 0 4 Z'),
  ('eye_brow_arc','path', 262, 232, 340, 62,  '#0B0D12', 100, 'M0 48 C105 -8 245 -6 340 42 L332 54 C242 12 108 10 8 60 Z'),
  ('lashes_fan',  'path', 315, 282, 245, 96,  '#0B0D12', 100, 'M10 72 Q28 24 44 4 Q34 38 26 76 Z M48 68 Q74 18 96 0 Q82 36 66 72 Z M88 68 Q122 18 148 4 Q128 38 108 74 Z M128 74 Q168 26 196 16 Q172 46 146 80 Z M166 82 Q208 42 238 36 Q210 62 182 88 Z');

-- ============================================================================
-- 4. СТЕКАЮЩИЕ ПОДТЁКИ КРАСКИ, ЗИГЗАГИ И ПРАВАЯ ВЁРСТКА
-- ============================================================================
-- Вертикальные чёрные подтёки туши из-под глаза и слева
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('drips_main', 'path', 292, 685, 76, 355, '#0B0D12', 100, 'M4 0 L14 0 L14 82 Q9 92 4 82 Z M24 12 L34 12 L34 265 L28 265 L28 355 L24 355 Z M42 8 L58 8 L58 215 L48 215 L48 315 L42 315 Z M66 4 L72 4 L72 285 L66 285 Z'),
  ('drips_left', 'path', 112, 625, 24, 95,  '#0B0D12', 100, 'M0 12 A8 8 0 1 1 16 12 L16 78 L11 78 L11 95 L7 95 L7 65 L0 65 Z'),
  ('drip_orb',   'path', 114, 865, 52, 185, '#0B0D12', 100, 'M26 0 A26 26 0 1 1 25.9 0 Z M14 44 L22 44 L22 185 L14 185 Z M32 42 L38 42 L38 145 L32 145 Z');

-- Геометрические зигзаги (белый вертикальный слева, чёрные сверху/снизу, белый справа)
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('zz_left_w', 'path', 54,  705, 52, 480, '#FFFFFF', 100, 'M26 0 L52 44 L24 88 L52 132 L24 176 L52 220 L24 264 L52 308 L24 352 L52 396 L24 440 L44 480 L18 480 L0 440 L28 396 L0 352 L28 308 L0 264 L28 220 L0 176 L28 132 L0 88 L28 44 L4 0 Z'),
  ('zz_top_b',  'path', 162, 64,  156, 32, '#0B0D12', 100, 'M0 10 L18 0 L36 10 L54 0 L72 10 L90 0 L108 10 L126 0 L144 10 L156 4 L156 12 L144 18 L126 8 L108 18 L90 8 L72 18 L54 8 L36 18 L18 8 L0 18 Z M0 24 L18 14 L36 24 L54 14 L72 24 L90 14 L108 24 L126 14 L144 24 L156 18 L156 26 L144 32 L126 22 L108 32 L90 22 L72 32 L54 22 L36 32 L18 22 L0 32 Z'),
  ('zz_bot_b',  'path', 432, 875, 172, 34, '#0B0D12', 100, 'M0 10 L20 0 L40 10 L60 0 L80 10 L100 0 L120 10 L140 0 L160 10 L172 4 L172 12 L160 18 L140 8 L120 18 L100 8 L80 18 L60 8 L40 18 L20 8 L0 18 Z M0 24 L20 14 L40 24 L60 14 L80 24 L100 14 L120 24 L140 14 L160 24 L172 18 L172 26 L160 32 L140 22 L120 32 L100 22 L80 32 L60 22 L40 32 L20 22 L0 32 Z'),
  ('zz_right_w','path', 466, 685, 22, 138, '#FFFFFF', 100, 'M4 0 L22 18 L4 36 L22 54 L4 72 L22 90 L4 108 L22 126 L10 138 L0 130 L12 118 L0 100 L12 82 L0 64 L12 46 L0 28 L12 10 L0 4 Z');

-- Декоративные кружки и вертикальный заголовок справа
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('dot_blue',  'ellipse', 186, 635, 48, 48, '#0284C7', 0, 100),
  ('dot_white', 'ellipse', 156, 688, 22, 22, '#FFFFFF', 0, 100),
  ('dot_red',   'ellipse', 216, 582, 16, 16, '#EF4444', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity, rotation) VALUES
  ('txt_poster', 'text', 'ART POSTER', 'Montserrat', 506, 685, 24, '#FFFFFF', 100, -90);

-- ============================================================================
-- 5. ЖИВАЯ КИНЕТИКА ЭЛЕМЕНТОВ И МОНТАЖ РАКУРСОВ КАМЕРЫ
-- ============================================================================
-- Дыхание радужки, бликов и лёгкий поворот взгляда
AT 0.0 UPDATE layers SET x = 276, scale = 104 WHERE id IN ('iris_outer', 'iris_ring', 'iris_mid') WITH (duration = 3.2, ease = 'inOut', repeat = 3, yoyo = true);
AT 0.0 UPDATE layers SET x = 280, scale = 108 WHERE id = 'pupil_core' WITH (duration = 3.2, ease = 'inOut', repeat = 3, yoyo = true);
AT 0.0 UPDATE layers SET x = 244, scale = 112 WHERE id = 'glint_big'  WITH (duration = 2.6, ease = 'inOut', repeat = 4, yoyo = true);

-- Колыхание зигзагов, пятен и стекающих капель с разным ритмом
AT 0.0 UPDATE layers SET y = 692, x = 58  WHERE id = 'zz_left_w'  WITH (duration = 3.8, ease = 'inOut', repeat = 3, yoyo = true);
AT 0.0 UPDATE layers SET x = 174          WHERE id = 'zz_top_b'   WITH (duration = 2.9, ease = 'inOut', repeat = 4, yoyo = true);
AT 0.0 UPDATE layers SET x = 420          WHERE id = 'zz_bot_b'   WITH (duration = 3.4, ease = 'inOut', repeat = 3, yoyo = true);
AT 0.0 UPDATE layers SET y = 672          WHERE id = 'zz_right_w' WITH (duration = 2.7, ease = 'inOut', repeat = 4, yoyo = true);
AT 0.0 UPDATE layers SET y = 696, height = 372 WHERE id = 'drips_main' WITH (duration = 4.2, ease = 'inOut', repeat = 2, yoyo = true);
AT 0.0 UPDATE layers SET scale = 115, x = 194 WHERE id = 'dot_blue'   WITH (duration = 3.1, ease = 'inOut', repeat = 4, yoyo = true);

-- Монтажный лист ракурсов камеры
-- 1) [0.0 — 2.4s] Общий план постера
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.06 WITH (duration = 2.3, ease = 'linear');

-- 2) [2.4 — 5.4s] Наезд на центральный глаз, радужку и ресницы

AT 2.4 UPDATE camera SET x = 270, y = 395, zoom = 2.05 WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);
AT 3.6 UPDATE camera SET x = 285, y = 380, zoom = 2.20 WITH (duration = 1.7, ease = 'inOut');
-- 3) [5.4 — 8.2s] Резкий кат на диагональную типографику ART abstraction
AT 5.4 UPDATE camera SET x = 185, y = 195, zoom = 1.95;
AT 5.45 UPDATE camera SET x = 215, y = 180, zoom = 2.10 WITH (duration = 2.6, ease = 'linear');
-- 4) [8.2 — 10.8s] Кат на стекающие подтёки краски и нижние зигзаги
AT 8.2 UPDATE camera SET x = 235, y = 710, zoom = 1.85;
AT 8.25 UPDATE camera SET x = 295, y = 735, zoom = 1.95 WITH (duration = 2.4, ease = 'inOut');
-- 5) [10.8 — 14.0s] Плавный отъезд на всю картину
AT 10.8 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.8, ease = [0.22, 1, 0.36, 1]);
