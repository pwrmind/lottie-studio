-- ============================================================================
-- 📐 ОДНО УРАВНЕНИЕ ДЛЯ РАЗНЫХ ЗАДАЧ — AX = B (LIGHT EDITORIAL EDITION)
-- Формат: 540x960 (9:16), 60 fps, длительность 30.0 с
-- 5 экранов на холсте (шаг 700 px по X), плавные перелёты камеры
-- Палитра: фон #F7F5F0, карточка #FFFFFF, заголовок #DC2626,
--          Геометрия #0284C7, Экономика #EA580C, Механика #059669, Электротехника #7C3AED
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 30.0;

-- Стартовая позиция камеры (Экран 1)
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 0. ОБЩИЙ СВЕТЛЫЙ ХОЛСТ И ФИКСИРОВАННЫЙ HUD
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
  ('world_bg',   'rect', false, 1670, 480, 3600, 1200, '#F7F5F0', 0,  100),
  ('hud_pill',   'rect', true,  270,  58,  260,  32,   '#FFFFFF', 16, 95),
  ('prog_track', 'rect', true,  270,  926, 440,  6,    '#E5E0D8', 3,  100),
  ('prog_bar',   'rect', true,  50,   926, 1,    6,    '#DC2626', 3,  100);

INSERT INTO layers (id, type, fixed, text, font, x, y, size, color, opacity) VALUES
  ('hud_step', 'text', true, '01 / 05 · МАТРИЧНАЯ МОДЕЛЬ', 'JetBrains Mono', 270, 62, 12, '#DC2626', 100);

AT 0.0 UPDATE layers SET width = 440, x = 270 WHERE id = 'prog_bar' WITH (duration = 30.0, ease = 'linear');

-- ============================================================================
-- 1. ЭКРАН 1 (x = 270): САМО УРАВНЕНИЕ AX = B [0.0 — 6.0 с]
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s1_frame',    'rect', 270, 505, 484, 740, '#E5E0D8', 28, 100),
  ('s1_card',     'rect', 270, 505, 480, 736, '#FFFFFF', 26, 100),
  ('s1_eq_box',   'rect', 270, 445, 436, 290, '#F8FAFC', 20, 100),
  ('s1_sol_box',  'rect', 270, 720, 436, 145, '#FEF2F2', 18, 0);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('s1_title',   'text', 'ОДНО УРАВНЕНИЕ\nДЛЯ РАЗНЫХ ЗАДАЧ', 'Montserrat',     270, 195, 28, '#DC2626', 100),
  ('s1_sub',     'text', 'Математика в реальной жизни',       'Montserrat',     270, 280, 15, '#64748B', 100),
  ('s1_formula', 'text', 'A · X = B',                         'Montserrat',     270, 342, 34, '#0F172A', 100),
  -- Матрица A
  ('s1_a_lbl',   'text', 'A =', 'Montserrat',     86,  465, 22, '#0284C7', 0),
  ('s1_a_11',    'text', '3',   'JetBrains Mono', 136, 444, 24, '#0F172A', 0),
  ('s1_a_12',    'text', '2',   'JetBrains Mono', 174, 444, 24, '#0F172A', 0),
  ('s1_a_21',    'text', '2',   'JetBrains Mono', 136, 488, 24, '#0F172A', 0),
  ('s1_a_22',    'text', '3',   'JetBrains Mono', 174, 488, 24, '#0F172A', 0),
  -- Вектор X
  ('s1_x_lbl',   'text', 'X =', 'Montserrat',     236, 465, 22, '#EA580C', 0),
  ('s1_x_1',     'text', 'x',   'JetBrains Mono', 284, 444, 24, '#0F172A', 0),
  ('s1_x_2',     'text', 'y',   'JetBrains Mono', 284, 488, 24, '#0F172A', 0),
  -- Вектор B
  ('s1_b_lbl',   'text', 'B =', 'Montserrat',     344, 465, 22, '#059669', 0),
  ('s1_b_1',     'text', '26',  'JetBrains Mono', 402, 444, 24, '#0F172A', 0),
  ('s1_b_2',     'text', '29',  'JetBrains Mono', 402, 488, 24, '#0F172A', 0),
  -- Решение системы
  ('s1_sol_t1',  'text', 'Единое решение системы:',           'Montserrat',     270, 686, 15, '#991B1B', 0),
  ('s1_sol_t2',  'text', 'x = 4,   y = 7',                    'JetBrains Mono', 270, 724, 24, '#DC2626', 0),
  ('s1_sol_t3',  'text', '3·4 + 2·7 = 26   |   2·4 + 3·7 = 29', 'JetBrains Mono', 270, 762, 13, '#64748B', 0);

-- Векторные квадратные скобки матриц (SVG path)
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_br_a1', 'path', 114, 462, 12, 86, '#0284C7', 0, 'M12 0 H0 V86 H12 V80 H6 V6 H12 Z'),
  ('s1_br_a2', 'path', 196, 462, 12, 86, '#0284C7', 0, 'M0 0 H12 V86 H0 V80 H6 V6 H0 Z'),
  ('s1_br_x1', 'path', 264, 462, 12, 86, '#EA580C', 0, 'M12 0 H0 V86 H12 V80 H6 V6 H12 Z'),
  ('s1_br_x2', 'path', 304, 462, 12, 86, '#EA580C', 0, 'M0 0 H12 V86 H0 V80 H6 V6 H0 Z'),
  ('s1_br_b1', 'path', 374, 462, 12, 86, '#059669', 0, 'M12 0 H0 V86 H12 V80 H6 V6 H12 Z'),
  ('s1_br_b2', 'path', 430, 462, 12, 86, '#059669', 0, 'M0 0 H12 V86 H0 V80 H6 V6 H0 Z');

-- Анимация Экрана 1
AT 0.4 UPDATE layers SET opacity = 100 WHERE id IN ('s1_a_lbl', 's1_br_a1', 's1_br_a2', 's1_a_11', 's1_a_12', 's1_a_21', 's1_a_22') WITH (duration = 0.45, ease = 'out');
AT 1.0 UPDATE layers SET opacity = 100 WHERE id IN ('s1_x_lbl', 's1_br_x1', 's1_br_x2', 's1_x_1', 's1_x_2') WITH (duration = 0.45, ease = 'out');
AT 1.6 UPDATE layers SET opacity = 100 WHERE id IN ('s1_b_lbl', 's1_br_b1', 's1_br_b2', 's1_b_1', 's1_b_2') WITH (duration = 0.45, ease = 'out');
AT 2.4 UPDATE layers SET opacity = 100 WHERE id IN ('s1_sol_box', 's1_sol_t1', 's1_sol_t2', 's1_sol_t3') WITH (duration = 0.5, ease = [0.22, 1, 0.36, 1]);

-- ============================================================================
-- 2. ЭКРАН 2 (x = 970): ГЕОМЕТРИЯ [6.0 — 12.0 с]
-- ============================================================================
AT 5.3 UPDATE camera SET x = 970, y = 480, zoom = 1.0 WITH (duration = 0.9, ease = 'inOut');
AT 5.7 UPDATE layers SET text = '02 / 05 · ГЕОМЕТРИЯ', color = '#0284C7' WHERE id = 'hud_step';
AT 5.7 UPDATE layers SET color = '#0284C7' WHERE id = 'prog_bar';

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s2_frame',  'rect', 970, 505, 484, 740, '#E5E0D8', 28, 100),
  ('s2_card',   'rect', 970, 505, 480, 736, '#FFFFFF', 26, 100),
  ('s2_hdr',    'rect', 970, 174, 480, 74,  '#0284C7', 22, 100),
  ('s2_hdr_sq', 'rect', 970, 195, 480, 34,  '#0284C7', 0,  100),
  -- Координатная плоскость и сетка
  ('s2_plot',   'rect', 970, 390, 420, 300, '#F8FAFC', 18, 100),
  ('s2_ax_y',   'rect', 835, 390, 3,   240, '#94A3B8', 1,  100),
  ('s2_ax_x',   'rect', 975, 510, 280, 3,   '#94A3B8', 1,  100),
  ('s2_g_y1',   'rect', 975, 440, 280, 1,   '#E2E8F0', 0,  100),
  ('s2_g_y2',   'rect', 975, 370, 280, 1,   '#E2E8F0', 0,  100),
  ('s2_g_y3',   'rect', 975, 300, 280, 1,   '#E2E8F0', 0,  100),
  -- Плашки расшифровки A, X, B
  ('s2_row_a',  'rect', 970, 595, 420, 68,  '#E0F2FE', 14, 0),
  ('s2_row_x',  'rect', 970, 677, 420, 68,  '#E0F2FE', 14, 0),
  ('s2_row_b',  'rect', 970, 759, 420, 68,  '#E0F2FE', 14, 0);

-- Вектор X (синий) и вектор B (оранжевый) через SVG path
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s2_vec_x', 'path', 862, 478, 54,  64,  '#0284C7', 0, 'M0 60 L44 10 L36 6 L54 0 L50 18 L44 12 L4 64 Z'),
  ('s2_vec_b', 'path', 940, 412, 210, 196, '#EA580C', 0, 'M0 190 L194 12 L184 6 L210 0 L204 26 L196 18 L6 196 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('s2_htitle', 'text', 'ГЕОМЕТРИЯ', 'Montserrat',     970,  182, 24, '#FFFFFF', 100),
  ('s2_lbl_0',  'text', '0',         'JetBrains Mono', 822,  524, 12, '#64748B', 100),
  ('s2_lbl_10', 'text', '10',        'JetBrains Mono', 816,  444, 12, '#64748B', 100),
  ('s2_lbl_20', 'text', '20',        'JetBrains Mono', 816,  374, 12, '#64748B', 100),
  ('s2_lbl_30', 'text', '30',        'JetBrains Mono', 816,  304, 12, '#64748B', 100),
  ('s2_lbl_x',  'text', 'X',         'Montserrat',     896,  438, 18, '#0284C7', 0),
  ('s2_lbl_b',  'text', 'B',         'Montserrat',     1064, 306, 20, '#EA580C', 0),
  -- Тексты плашек
  ('s2_ka', 'text', 'A', 'Montserrat', 804, 599, 22, '#0284C7', 0),
  ('s2_ta', 'text', 'Матрица линейного\nпреобразования', 'Montserrat', 990, 595, 16, '#0F172A', 0),
  ('s2_kx', 'text', 'X', 'Montserrat', 804, 681, 22, '#0284C7', 0),
  ('s2_tx', 'text', 'Исходный вектор (4; 7)', 'Montserrat', 990, 681, 16, '#0F172A', 0),
  ('s2_kb', 'text', 'B', 'Montserrat', 804, 763, 22, '#0284C7', 0),
  ('s2_tb', 'text', 'Преобразованный вектор (26; 29)', 'Montserrat', 990, 763, 16, '#0F172A', 0);

-- Анимация Экрана 2
AT 6.3 UPDATE layers SET opacity = 100 WHERE id IN ('s2_vec_x', 's2_lbl_x') WITH (duration = 0.5, ease = 'out');
AT 7.1 UPDATE layers SET opacity = 100 WHERE id IN ('s2_vec_b', 's2_lbl_b') WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 8.0 UPDATE layers SET opacity = 100 WHERE id IN ('s2_row_a', 's2_ka', 's2_ta') WITH (duration = 0.35);
AT 8.5 UPDATE layers SET opacity = 100 WHERE id IN ('s2_row_x', 's2_kx', 's2_tx') WITH (duration = 0.35);
AT 9.0 UPDATE layers SET opacity = 100 WHERE id IN ('s2_row_b', 's2_kb', 's2_tb') WITH (duration = 0.35);

-- ============================================================================
-- 3. ЭКРАН 3 (x = 1670): ЭКОНОМИКА [12.0 — 18.0 с]
-- ============================================================================
AT 11.3 UPDATE camera SET x = 1670, y = 480, zoom = 1.0 WITH (duration = 0.9, ease = 'inOut');
AT 11.7 UPDATE layers SET text = '03 / 05 · ЭКОНОМИКА', color = '#EA580C' WHERE id = 'hud_step';
AT 11.7 UPDATE layers SET color = '#EA580C' WHERE id = 'prog_bar';

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_frame',  'rect', 1670, 505, 484, 740, '#E5E0D8', 28, 100),
  ('s3_card',   'rect', 1670, 505, 480, 736, '#FFFFFF', 26, 100),
  ('s3_hdr',    'rect', 1670, 174, 480, 74,  '#EA580C', 22, 100),
  ('s3_hdr_sq', 'rect', 1670, 195, 480, 34,  '#EA580C', 0,  100),
  -- Таблица межотраслевого баланса
  ('s3_tbl_bg', 'rect', 1670, 390, 420, 220, '#FFF7ED', 18, 100),
  ('s3_tbl_hd', 'rect', 1670, 312, 420, 56,  '#FFEDD5', 14, 100),
  ('s3_div_1',  'rect', 1670, 412, 390, 2,   '#FED7AA', 0,  100),
  -- Плашки расшифровки
  ('s3_row_a',  'rect', 1670, 595, 420, 68,  '#FFEDD5', 14, 0),
  ('s3_row_x',  'rect', 1670, 677, 420, 68,  '#FFEDD5', 14, 0),
('s3_row_b',  'rect', 1670, 759, 420, 68,  '#FFEDD5', 14, 0);
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s3_htitle', 'text', 'ЭКОНОМИКА', 'Montserrat',     1670, 182, 24, '#FFFFFF', 100),
('s3_th_1',   'text', 'Спрос 1',   'Montserrat',     1695, 316, 15, '#C2410C', 100),
('s3_th_2',   'text', 'Спрос 2',   'Montserrat',     1805, 316, 15, '#C2410C', 100),
('s3_r1_lbl', 'text', 'Выпуск 1',  'Montserrat',     1545, 385, 16, '#1E293B', 100),
('s3_r2_lbl', 'text', 'Выпуск 2',  'Montserrat',     1545, 462, 16, '#1E293B', 100),
('s3_c_11',   'text', '3',         'JetBrains Mono', 1695, 385, 26, '#EA580C', 0),
('s3_c_12',   'text', '2',         'JetBrains Mono', 1805, 385, 26, '#EA580C', 0),
('s3_c_21',   'text', '2',         'JetBrains Mono', 1695, 462, 26, '#EA580C', 0),
('s3_c_22',   'text', '3',         'JetBrains Mono', 1805, 462, 26, '#EA580C', 0),
-- Тексты плашек
('s3_ka', 'text', 'A', 'Montserrat', 1504, 605, 22, '#EA580C', 0),
('s3_ta', 'text', 'Связь конечного спроса\nи выпуска (Леонтьев)', 'Montserrat', 1690, 595, 16, '#0F172A', 0),
('s3_kx', 'text', 'X', 'Montserrat', 1504, 685, 22, '#EA580C', 0),
('s3_tx', 'text', 'Конечный спрос отраслей', 'Montserrat', 1690, 681, 16, '#0F172A', 0),
('s3_kb', 'text', 'B', 'Montserrat', 1504, 765, 22, '#EA580C', 0),
('s3_tb', 'text', 'Общий выпуск продукции', 'Montserrat', 1690, 763, 16, '#0F172A', 0);
-- Анимация Экрана 3
AT 12.3 UPDATE layers SET opacity = 100, scale = 115 WHERE id IN ('s3_c_11', 's3_c_12') WITH (duration = 0.4, ease = 'out');
AT 12.7 UPDATE layers SET scale = 100 WHERE id IN ('s3_c_11', 's3_c_12') WITH (duration = 0.25);
AT 12.8 UPDATE layers SET opacity = 100, scale = 115 WHERE id IN ('s3_c_21', 's3_c_22') WITH (duration = 0.4, ease = 'out');
AT 13.2 UPDATE layers SET scale = 100 WHERE id IN ('s3_c_21', 's3_c_22') WITH (duration = 0.25);
AT 13.8 UPDATE layers SET opacity = 100 WHERE id IN ('s3_row_a', 's3_ka', 's3_ta') WITH (duration = 0.35);
AT 14.3 UPDATE layers SET opacity = 100 WHERE id IN ('s3_row_x', 's3_kx', 's3_tx') WITH (duration = 0.35);
AT 14.8 UPDATE layers SET opacity = 100 WHERE id IN ('s3_row_b', 's3_kb', 's3_tb') WITH (duration = 0.35);
-- ============================================================================
-- 4. ЭКРАН 4 (x = 2370): МЕХАНИКА [18.0 — 24.0 с]
-- ============================================================================
AT 17.3 UPDATE camera SET x = 2370, y = 480, zoom = 1.0 WITH (duration = 0.9, ease = 'inOut');
AT 17.7 UPDATE layers SET text = '04 / 05 · МЕХАНИКА', color = '#059669' WHERE id = 'hud_step';
AT 17.7 UPDATE layers SET color = '#059669' WHERE id = 'prog_bar';
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('s4_frame',  'rect', 2370, 505, 484, 740, '#E5E0D8', 28, 100),
('s4_card',   'rect', 2370, 505, 480, 736, '#FFFFFF', 26, 100),
('s4_hdr',    'rect', 2370, 174, 480, 74,  '#059669', 22, 100),
('s4_hdr_sq', 'rect', 2370, 195, 480, 34,  '#059669', 0,  100),
-- Схема пружин и грузов (точные координаты без наложения)
('s4_mech_bg','rect', 2370, 390, 420, 260, '#F8FAFC', 18, 100),
-- Стены: левый край 2191, правый край 2549
('s4_wall_l', 'rect', 2188, 395, 6,   100, '#64748B', 2,  100),
('s4_wall_r', 'rect', 2552, 395, 6,   100, '#64748B', 2,  100),
-- Грузы 1 и 2 (ширина 46 px): стартовые позиции x=2292 (2269..2315) и x=2428 (2405..2451)
('s4_mass_1', 'rect', 2292, 395, 46,  46,  '#059669', 10, 100),
('s4_mass_2', 'rect', 2428, 395, 46,  46,  '#059669', 10, 100),
-- Плашки расшифровки
('s4_row_a',  'rect', 2370, 595, 420, 68,  '#D1FAE5', 14, 0),
('s4_row_x',  'rect', 2370, 677, 420, 68,  '#D1FAE5', 14, 0),
('s4_row_b',  'rect', 2370, 759, 420, 68,  '#D1FAE5', 14, 0);
-- Пружины стоят ровно в зазорах между стенами и грузами:
-- Зазор 1: 2191..2269 -> центр 2230, ширина 78
-- Зазор 2: 2315..2405 -> центр 2360, ширина 90
-- Зазор 3: 2451..2549 -> центр 2500, ширина 98
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s4_spr_1', 'path', 2230, 395, 78, 22, '#334155', 100, 'M0 11 L8 0 L16 22 L24 0 L32 22 L40 0 L48 22 L56 0 L64 22 L72 0 L80 22 L84 11 L84 15 L80 26 L72 4 L64 26 L56 4 L48 26 L40 4 L32 26 L24 4 L16 26 L8 4 L0 15 Z'),
('s4_spr_2', 'path', 2360, 395, 90, 22, '#334155', 100, 'M0 11 L8 0 L16 22 L24 0 L32 22 L40 0 L48 22 L56 0 L64 22 L72 0 L80 22 L84 11 L84 15 L80 26 L72 4 L64 26 L56 4 L48 26 L40 4 L32 26 L24 4 L16 26 L8 4 L0 15 Z'),
('s4_spr_3', 'path', 2500, 395, 98, 22, '#334155', 100, 'M0 11 L8 0 L16 22 L24 0 L32 22 L40 0 L48 22 L56 0 L64 22 L72 0 L80 22 L84 11 L84 15 L80 26 L72 4 L64 26 L56 4 L48 26 L40 4 L32 26 L24 4 L16 26 L8 4 L0 15 Z'),
('s4_arr_f1','path', 2300, 344, 52, 12, '#059669', 0,   'M0 4 H40 V0 L52 6 L40 12 V8 H0 Z'),
('s4_arr_f2','path', 2436, 344, 52, 12, '#059669', 0,   'M0 4 H40 V0 L52 6 L40 12 V8 H0 Z'),
('s4_arr_d1','path', 2301, 446, 52, 12, '#0284C7', 0,   'M0 4 H40 V0 L52 6 L40 12 V8 H0 Z'),
('s4_arr_d2','path', 2439, 446, 52, 12, '#0284C7', 0,   'M0 4 H40 V0 L52 6 L40 12 V8 H0 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s4_htitle', 'text', 'МЕХАНИКА',  'Montserrat',     2370, 182, 24, '#FFFFFF', 100),
('s4_m1_t',   'text', '1',         'Montserrat',     2292, 401, 20, '#FFFFFF', 100),
('s4_m2_t',   'text', '2',         'Montserrat',     2428, 401, 20, '#FFFFFF', 100),
('s4_f1_t',   'text', 'F₁',        'JetBrains Mono', 2300, 322, 15, '#047857', 0),
('s4_f2_t',   'text', 'F₂',        'JetBrains Mono', 2436, 322, 15, '#047857', 0),
('s4_d1_t',   'text', '26 мм',     'JetBrains Mono', 2301, 474, 14, '#0284C7', 0),
('s4_d2_t',   'text', '29 мм',     'JetBrains Mono', 2439, 474, 14, '#0284C7', 0),
-- Тексты плашек
('s4_ka', 'text', 'A', 'Montserrat', 2204, 605, 22, '#059669', 0),
('s4_ta', 'text', 'Зависимость смещений\nот жёсткости и сил', 'Montserrat', 2390, 595, 16, '#0F172A', 0),
('s4_kx', 'text', 'X', 'Montserrat', 2204, 685, 22, '#059669', 0),
('s4_tx', 'text', 'Приложенные силы (F₁; F₂)', 'Montserrat', 2390, 681, 16, '#0F172A', 0),
('s4_kb', 'text', 'B', 'Montserrat', 2204, 765, 22, '#059669', 0),
('s4_tb', 'text', 'Перемещения двух тел (26; 29 мм)', 'Montserrat', 2390, 763, 16, '#0F172A', 0);
-- Анимация Экрана 4:
-- Груз 1 сдвигается на +18 px (2292 -> 2310, края 2287..2333)
-- Груз 2 сдвигается на +22 px (2428 -> 2450, края 2427..2473)
-- Пружины синхронно меняют ширину и центр строго по новым краям:
--   Пружина 1 (2191..2287): центр 2239, ширина 96
--   Пружина 2 (2333..2427): центр 2380, ширина 94
--   Пружина 3 (2473..2549): центр 2511, ширина 76
AT 18.3 UPDATE layers SET opacity = 100 WHERE id IN ('s4_arr_f1', 's4_arr_f2', 's4_f1_t', 's4_f2_t') WITH (duration = 0.3);
AT 18.7 UPDATE layers SET x = 2310 WHERE id IN ('s4_mass_1', 's4_m1_t') WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.7 UPDATE layers SET x = 2450 WHERE id IN ('s4_mass_2', 's4_m2_t') WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.7 UPDATE layers SET width = 96, x = 2239 WHERE id = 's4_spr_1' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.7 UPDATE layers SET width = 94, x = 2380 WHERE id = 's4_spr_2' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 18.7 UPDATE layers SET width = 76, x = 2511 WHERE id = 's4_spr_3' WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 19.3 UPDATE layers SET opacity = 100 WHERE id IN ('s4_arr_d1', 's4_arr_d2', 's4_d1_t', 's4_d2_t') WITH (duration = 0.35);
AT 19.8 UPDATE layers SET opacity = 100 WHERE id IN ('s4_row_a', 's4_ka', 's4_ta') WITH (duration = 0.35);
AT 20.3 UPDATE layers SET opacity = 100 WHERE id IN ('s4_row_x', 's4_kx', 's4_tx') WITH (duration = 0.35);
AT 20.8 UPDATE layers SET opacity = 100 WHERE id IN ('s4_row_b', 's4_kb', 's4_tb') WITH (duration = 0.35);
-- ============================================================================
-- 5. ЭКРАН 5 (x = 3070): ЭЛЕКТРОТЕХНИКА (БОНУСНЫЙ ПРИМЕР) [24.0 — 30.0 с]
-- ============================================================================
AT 23.3 UPDATE camera SET x = 3070, y = 480, zoom = 1.0 WITH (duration = 0.9, ease = 'inOut');
AT 23.7 UPDATE layers SET text = '05 / 05 · ЭЛЕКТРОТЕХНИКА (ПРИМЕР)', color = '#7C3AED' WHERE id = 'hud_step';
AT 23.7 UPDATE layers SET color = '#7C3AED' WHERE id = 'prog_bar';
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('s5_frame',  'rect',    3070, 505, 484, 740, '#E5E0D8', 28, 100),
('s5_card',   'rect',    3070, 505, 480, 736, '#FFFFFF', 26, 100),
('s5_hdr',    'rect',    3070, 174, 480, 74,  '#7C3AED', 22, 100),
('s5_hdr_sq', 'rect',    3070, 195, 480, 34,  '#7C3AED', 0,  100),
-- Двухконтурная электрическая схема
('s5_circ_bg','rect',    3070, 390, 420, 260, '#F8FAFC', 18, 100),
('s5_w_top',  'rect',    3070, 315, 300, 4,   '#334155', 2,  100),
('s5_w_bot',  'rect',    3070, 465, 300, 4,   '#334155', 2,  100),
('s5_w_l',    'rect',    2920, 390, 4,   154, '#334155', 2,  100),
('s5_w_mid',  'rect',    3070, 390, 4,   154, '#334155', 2,  100),
('s5_w_r',    'rect',    3220, 390, 4,   154, '#334155', 2,  100),
-- Резисторы (R = 3 Ом, 2 Ом)
('s5_res_1',  'rect',    2995, 315, 54,  22,  '#DDD6FE', 6,  100),
('s5_res_2',  'rect',    3145, 315, 54,  22,  '#DDD6FE', 6,  100),
('s5_res_m',  'rect',    3070, 390, 22,  54,  '#DDD6FE', 6,  100),
-- Источники ЭДС U1 = 26 В, U2 = 29 В
('s5_emf_1',  'ellipse', 2920, 390, 40,  40,  '#7C3AED', 0,  100),
('s5_emf_2',  'ellipse', 3220, 390, 40,  40,  '#7C3AED', 0,  100),
-- Плашки расшифровки
('s5_row_a',  'rect',    3070, 595, 420, 68,  '#F3E8FF', 14, 0),
('s5_row_x',  'rect',    3070, 677, 420, 68,  '#F3E8FF', 14, 0),
('s5_row_b',  'rect',    3070, 759, 420, 68,  '#F3E8FF', 14, 0);
-- Контурные токи I1, I2 (круговые индикаторы)
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s5_loop_1', 'path', 2995, 395, 44, 44, '#7C3AED', 0, 'M22 0 A22 22 0 1 1 6 14 L0 10 L14 4 L12 20 L8 16 A16 16 0 1 0 22 6 Z'),
('s5_loop_2', 'path', 3145, 395, 44, 44, '#7C3AED', 0, 'M22 0 A22 22 0 1 1 6 14 L0 10 L14 4 L12 20 L8 16 A16 16 0 1 0 22 6 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s5_htitle', 'text', 'ЭЛЕКТРОТЕХНИКА', 'Montserrat',     3070, 182, 24, '#FFFFFF', 100),
('s5_u1_t',   'text', '26В',            'JetBrains Mono', 2920, 394, 12, '#FFFFFF', 100),
('s5_u2_t',   'text', '29В',            'JetBrains Mono', 3220, 394, 12, '#FFFFFF', 100),
('s5_r1_t',   'text', '1 Ом',           'JetBrains Mono', 2995, 290, 12, '#6D28D9', 100),
('s5_r2_t',   'text', '1 Ом',           'JetBrains Mono', 3145, 290, 12, '#6D28D9', 100),
('s5_rm_t',   'text', '2 Ом',           'JetBrains Mono', 3106, 394, 12, '#6D28D9', 100),
('s5_i1_t',   'text', 'I₁',             'JetBrains Mono', 2995, 399, 15, '#7C3AED', 0),
('s5_i2_t',   'text', 'I₂',             'JetBrains Mono', 3145, 399, 15, '#7C3AED', 0),
-- Тексты плашек
('s5_ka', 'text', 'A', 'Montserrat', 2904, 605, 22, '#7C3AED', 0),
('s5_ta', 'text', 'Матрица сопротивлений\nконтуров цепи (Ом)', 'Montserrat', 3090, 595, 16, '#0F172A', 0),
('s5_kx', 'text', 'X', 'Montserrat', 2904, 685, 22, '#7C3AED', 0),
('s5_tx', 'text', 'Контурные токи (I₁ = 4А; I₂ = 7А)', 'Montserrat', 3090, 681, 16, '#0F172A', 0),
('s5_kb', 'text', 'B', 'Montserrat', 2904, 765, 22, '#7C3AED', 0),
('s5_tb', 'text', 'Напряжения источников (26В; 29В)', 'Montserrat', 3090, 763, 16, '#0F172A', 0);
-- Анимация Экрана 5: вращение и появление контурных токов I1 и I2
AT 24.3 UPDATE layers SET opacity = 100, rotation = 180 WHERE id IN ('s5_loop_1', 's5_loop_2') WITH (duration = 1.2, ease = [0.22, 1, 0.36, 1]);
AT 24.5 UPDATE layers SET opacity = 100 WHERE id IN ('s5_i1_t', 's5_i2_t') WITH (duration = 0.4);
AT 25.4 UPDATE layers SET opacity = 100 WHERE id IN ('s5_row_a', 's5_ka', 's5_ta') WITH (duration = 0.35);
AT 25.9 UPDATE layers SET opacity = 100 WHERE id IN ('s5_row_x', 's5_kx', 's5_tx') WITH (duration = 0.35);
AT 26.4 UPDATE layers SET opacity = 100 WHERE id IN ('s5_row_b', 's5_kb', 's5_tb') WITH (duration = 0.35);
