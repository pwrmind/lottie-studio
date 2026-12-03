-- ============================================================================
-- 🕯️ ДУХОВНЫЙ ДНЕВНИК РОЖДЕСТВЕНСКОГО ПОСТА (Журнал «Фома») — PRO EDITION
-- Формат: 540x960 (9:16), 60 fps, длительность 26.0 с
-- Улучшения:
--   • Все emoji заменены на чистые векторные SVG path (кувшин, рыба, чаша, капля)
--   • Точное выравнивание текста (align = 'left' / 'center' / 'right')
--   • Ровные векторные линейки для записей вместо текстовых точек
--   • Поэтапная подгрузка слоёв через AT t INSERT и очистка DOM
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 26.0;

-- Стартовая камера: общий план календаря
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. ОБЩИЙ ФОН И ШАПКА КАЛЕНДАРЯ (Сцена 1: x = 270)
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
  ('world_bg',     'rect',    false, 700, 480, 1600, 1100, '#FCFBF7', 0,  100, 100),
  ('s1_leaf_l',    'ellipse', false, 150, 35,  140,  46,   '#D4AF6A', 0,  35,  100),
  ('s1_leaf_r',    'ellipse', false, 390, 35,  140,  46,   '#D4AF6A', 0,  35,  100),
  ('s1_foma_bg',   'ellipse', false, 486, 54,  46,   46,   '#9E2A2B', 0,  100, 100);

-- Вифлеемская восьмилучевая звезда вверху по центру (вместо круга)
INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
  ('s1_star_top', 'path', false, 270, 36, 28, 28, '#D4AF6A', 95,
   'M14 0 L17 11 L28 14 L17 17 L14 28 L11 17 L0 14 L11 11 Z');

INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
  ('s1_foma_sub', 'text', false, 'ЖУРНАЛ',               'Montserrat',       'center', 486, 44,  7,  '#F3EFE6', 100, 100),
  ('s1_foma_txt', 'text', false, 'ФОМА',                 'Playfair Display', 'center', 486, 61,  13, '#FFFFFF', 100, 100),
  ('s1_kicker',   'text', false, 'календарь',            'Montserrat',       'center', 270, 92,  16, '#4A4741', 0,   100),
  ('s1_title',    'text', false, 'Рождественского поста','Playfair Display', 'center', 270, 134, 34, '#2A5699', 0,   100);

AT 0.2 UPDATE layers SET opacity = 100 WHERE id IN ('s1_kicker', 's1_title') WITH (duration = 0.5, ease = 'out');

-- ============================================================================
-- 2. СЕТКА КАЛЕНДАРЯ И ЗАГОЛОВКИ ДНЕЙ НЕДЕЛИ (7 колонок: x = 78..462, шаг 64)
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
  ('s1_grid_top', 'rect', false, 270, 168, 448, 2,   '#8C8881', 0, 100, 100),
  ('s1_grid_h0',  'rect', false, 270, 214, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h1',  'rect', false, 270, 304, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h2',  'rect', false, 270, 394, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h3',  'rect', false, 270, 484, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h4',  'rect', false, 270, 574, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h5',  'rect', false, 270, 664, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_h6',  'rect', false, 270, 754, 448, 1.5, '#8C8881', 0, 100, 100),
  ('s1_grid_bot', 'rect', false, 270, 844, 448, 2,   '#8C8881', 0, 100, 100);

INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
  ('s1_v0', 'rect', false, 46,  506, 1.5, 676, '#8C8881', 0, 100, 100),
  ('s1_v1', 'rect', false, 110, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v2', 'rect', false, 174, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v3', 'rect', false, 238, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v4', 'rect', false, 302, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v5', 'rect', false, 366, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v6', 'rect', false, 430, 506, 1,   676, '#B5B0A8', 0, 100, 100),
  ('s1_v7', 'rect', false, 494, 506, 1.5, 676, '#8C8881', 0, 100, 100);

INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
  ('s1_dow_1', 'text', false, 'ПН', 'Playfair Display', 'center', 78,  198, 22, '#6E6A63', 100, 100),
  ('s1_dow_2', 'text', false, 'ВТ', 'Playfair Display', 'center', 142, 198, 22, '#6E6A63', 100, 100),
  ('s1_dow_3', 'text', false, 'СР', 'Playfair Display', 'center', 206, 198, 22, '#6E6A63', 100, 100),
  ('s1_dow_4', 'text', false, 'ЧТ', 'Playfair Display', 'center', 270, 198, 22, '#6E6A63', 100, 100),
  ('s1_dow_5', 'text', false, 'ПТ', 'Playfair Display', 'center', 334, 198, 22, '#6E6A63', 100, 100),
  ('s1_dow_6', 'text', false, 'СБ', 'Playfair Display', 'center', 398, 198, 22, '#6E6A63', 100, 100),
  ('s1_dow_7', 'text', false, 'ВС', 'Playfair Display', 'center', 462, 198, 22, '#6E6A63', 100, 100);

-- ============================================================================
-- 3. ДАТЫ КАЛЕНДАРЯ И ВЕКТОРНЫЕ ИКОНКИ ТРАПЕЗЫ (SVG PATH вместо emoji)
-- ============================================================================
-- Формы иконок:
--   Кувшин (масло): M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z
--   Рыба:           M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z
--   Чаша (без м.):  M0 4 L20 4 C20 12 15 16 10 16 C5 16 0 12 0 4 Z
--   Капля (молоко): M6 0 C6 0 12 7 12 11 A6 6 0 1 1 0 11 C0 7 6 0 6 0 Z

-- Неделя 1: 28.11 — 29.11
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
  ('s1_d1', 'text', false, '28.11', 'Montserrat', 'center', 398, 286, 18, '#5A564E', 100, 100),
  ('s1_d2', 'text', false, '29.11', 'Montserrat', 'center', 462, 286, 18, '#5A564E', 100, 100);

INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
  ('s1_w1_o1', 'path', false, 389, 238, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w1_f1', 'path', false, 406, 239, 16, 9,  '#6B8CBE', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w1_o2', 'path', false, 453, 238, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w1_f2', 'path', false, 470, 239, 16, 9,  '#6B8CBE', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z');

-- Неделя 2: 30.11 — 6.12
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
  ('s1_praz_4', 'text', false, 'Введение во храм', 'Montserrat', 'center', 334, 344, 7, '#2A5699', 100, 100),
  ('s1_d3',     'text', false, '30.11',            'Montserrat', 'center', 78,  376, 18, '#5A564E', 100, 100),
  ('s1_d4',     'text', false, '1.12',             'Montserrat', 'center', 142, 376, 18, '#5A564E', 100, 100),
  ('s1_d5',     'text', false, '2.12',             'Montserrat', 'center', 206, 376, 18, '#5A564E', 100, 100),
  ('s1_d6',     'text', false, '3.12',             'Montserrat', 'center', 270, 376, 18, '#5A564E', 100, 100),
  ('s1_d7',     'text', false, '4.12',             'Montserrat', 'center', 334, 376, 18, '#2A5699', 100, 100),
  ('s1_d8',     'text', false, '5.12',             'Montserrat', 'center', 398, 376, 18, '#5A564E', 100, 100),
  ('s1_d9',     'text', false, '6.12',             'Montserrat', 'center', 462, 376, 18, '#5A564E', 100, 100);

INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
  ('s1_w2_o3', 'path', false, 69,  328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f3', 'path', false, 86,  329, 16, 9,  '#6B8CBE', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w2_o4', 'path', false, 133, 328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f4', 'path', false, 150, 329, 16, 9,  '#6B8CBE', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w2_o5', 'path', false, 206, 328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_o6', 'path', false, 261, 328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f6', 'path', false, 278, 329, 16, 9,  '#6B8CBE', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w2_o7', 'path', false, 325, 324, 10, 13, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f7', 'path', false, 342, 325, 15, 8,  '#2A5699', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w2_o8', 'path', false, 389, 328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f8', 'path', false, 406, 329, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
  ('s1_w2_o9', 'path', false, 453, 328, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
  ('s1_w2_f9', 'path', false, 470, 329, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z');

-- Неделя 3: 7.12 — 13.12 (даты сразу, а иконки трапезы подгружаем через AT 6.2 INSERT перед наездом камеры)
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
  ('s1_d10', 'text', false, '7.12',  'Montserrat', 'center', 78,  466, 18, '#5A564E', 100, 100),
  ('s1_d11', 'text', false, '8.12',  'Montserrat', 'center', 142, 466, 18, '#5A564E', 100, 100),
  ('s1_d12', 'text', false, '9.12',  'Montserrat', 'center', 206, 466, 18, '#5A564E', 100, 100),
  ('s1_d13', 'text', false, '10.12', 'Montserrat', 'center', 270, 466, 18, '#5A564E', 100, 100),
  ('s1_d14', 'text', false, '11.12', 'Montserrat', 'center', 334, 466, 18, '#5A564E', 100, 100),
  ('s1_d15', 'text', false, '12.12', 'Montserrat', 'center', 398, 466, 18, '#783324', 100, 100),
  ('s1_d16', 'text', false, '13.12', 'Montserrat', 'center', 462, 466, 18, '#5A564E', 100, 100);

AT 6.2 INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
('s1_w3_o10', 'path', false, 69,  418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_f10', 'path', false, 86,  419, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
('s1_w3_o11', 'path', false, 133, 418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_f11', 'path', false, 150, 419, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
('s1_w3_o12', 'path', false, 206, 418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_o13', 'path', false, 261, 418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_f13', 'path', false, 278, 419, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
('s1_w3_o14', 'path', false, 334, 418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_o15', 'path', false, 389, 418, 11, 14, '#783324', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_f15', 'path', false, 406, 419, 16, 9,  '#783324', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
('s1_w3_o16', 'path', false, 453, 418, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_w3_f16', 'path', false, 470, 419, 16, 9,  '#8E4A3B', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z');
-- Нижние недели календаря (выровнены строго по колонкам x = 78..462)
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
('s1_w4_1', 'text', false, '14.12', 'Montserrat', 'center', 78,  556, 17, '#78746C', 100, 100),
('s1_w4_2', 'text', false, '15.12', 'Montserrat', 'center', 142, 556, 17, '#78746C', 100, 100),
('s1_w4_3', 'text', false, '16.12', 'Montserrat', 'center', 206, 556, 17, '#78746C', 100, 100),
('s1_w4_4', 'text', false, '17.12', 'Montserrat', 'center', 270, 556, 17, '#78746C', 100, 100),
('s1_w4_5', 'text', false, '18.12', 'Montserrat', 'center', 334, 556, 17, '#78746C', 100, 100),
('s1_w4_6', 'text', false, '19.12', 'Montserrat', 'center', 398, 556, 17, '#78746C', 100, 100),
('s1_w4_7', 'text', false, '20.12', 'Montserrat', 'center', 462, 556, 17, '#78746C', 100, 100),
('s1_w5_1', 'text', false, '21.12', 'Montserrat', 'center', 78,  646, 17, '#78746C', 100, 100),
('s1_w5_2', 'text', false, '22.12', 'Montserrat', 'center', 142, 646, 17, '#78746C', 100, 100),
('s1_w5_3', 'text', false, '23.12', 'Montserrat', 'center', 206, 646, 17, '#78746C', 100, 100),
('s1_w5_4', 'text', false, '24.12', 'Montserrat', 'center', 270, 646, 17, '#78746C', 100, 100),
('s1_w5_5', 'text', false, '25.12', 'Montserrat', 'center', 334, 646, 17, '#78746C', 100, 100),
('s1_w5_6', 'text', false, '26.12', 'Montserrat', 'center', 398, 646, 17, '#78746C', 100, 100),
('s1_w5_7', 'text', false, '27.12', 'Montserrat', 'center', 462, 646, 17, '#78746C', 100, 100),
('s1_w6_1', 'text', false, '28.12', 'Montserrat', 'center', 78,  736, 17, '#78746C', 100, 100),
('s1_w6_2', 'text', false, '29.12', 'Montserrat', 'center', 142, 736, 17, '#78746C', 100, 100),
('s1_w6_3', 'text', false, '30.12', 'Montserrat', 'center', 206, 736, 17, '#78746C', 100, 100),
('s1_w6_4', 'text', false, '31.12', 'Montserrat', 'center', 270, 736, 17, '#78746C', 100, 100),
('s1_w6_5', 'text', false, '1.01',  'Montserrat', 'center', 334, 736, 17, '#78746C', 100, 100),
('s1_w6_6', 'text', false, '2.01',  'Montserrat', 'center', 398, 736, 17, '#78746C', 100, 100),
('s1_w6_7', 'text', false, '3.01',  'Montserrat', 'center', 462, 736, 17, '#78746C', 100, 100),
('s1_w7_1', 'text', false, '4.01',  'Montserrat', 'center', 78,  826, 17, '#78746C', 100, 100),
('s1_w7_2', 'text', false, '5.01',  'Montserrat', 'center', 142, 826, 17, '#78746C', 100, 100),
('s1_w7_3', 'text', false, '6.01',  'Montserrat', 'center', 206, 826, 17, '#78746C', 100, 100);
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
('s1_xmas_bg', 'rect', false, 270, 799, 64, 90, '#2A5699', 0, 100, 100);
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
('s1_xmas_t', 'text', false, 'Рождество', 'Montserrat', 'center', 270, 800, 9,  '#FFFFFF', 100, 100),
('s1_xmas_d', 'text', false, '7.01',      'Montserrat', 'center', 270, 826, 18, '#FFFFFF', 100, 100);
-- Векторная легенда трапезы внизу календаря (без emoji, выравнивание align = 'left')
INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
('s1_leg_i1', 'path', false, 58,  882, 11, 14, '#7A756D', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s1_leg_i2', 'path', false, 152, 883, 15, 11, '#7A756D', 100, 'M0 4 L20 4 C20 12 15 16 10 16 C5 16 0 12 0 4 Z'),
('s1_leg_i3', 'path', false, 256, 883, 17, 10, '#2A5699', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z'),
('s1_leg_i4', 'path', false, 326, 882, 10, 14, '#8E4A3B', 100, 'M6 0 C6 0 12 7 12 11 A6 6 0 1 1 0 11 C0 7 6 0 6 0 Z');
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
('s1_leg_t1', 'text', false, 'с маслом',    'Montserrat', 'left', 70,  886, 11, '#5A564E', 100, 100),
('s1_leg_t2', 'text', false, 'без масла',   'Montserrat', 'left', 166, 886, 11, '#5A564E', 100, 100),
('s1_leg_t3', 'text', false, 'рыба',        'Montserrat', 'left', 271, 886, 11, '#5A564E', 100, 100),
('s1_leg_t4', 'text', false, 'не вкушается','Montserrat', 'left', 337, 886, 11, '#5A564E', 100, 100);
-- Бары прогресса под каждым днём (растут слева направо внутри своей ячейки шириной 64 px)
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
('s1_bar_1',  'rect', false, 366, 301, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_2',  'rect', false, 430, 301, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_3',  'rect', false, 46,  391, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_4',  'rect', false, 110, 391, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_5',  'rect', false, 174, 391, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_6',  'rect', false, 238, 391, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_7',  'rect', false, 302, 391, 1, 6, '#6B8CBE', 0, 0, 100),
('s1_bar_8',  'rect', false, 366, 391, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_9',  'rect', false, 430, 391, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_10', 'rect', false, 46,  481, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_11', 'rect', false, 110, 481, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_12', 'rect', false, 174, 481, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_13', 'rect', false, 238, 481, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_14', 'rect', false, 302, 481, 1, 6, '#8E4A3B', 0, 0, 100),
('s1_bar_15', 'rect', false, 366, 481, 1, 6, '#8E4A3B', 0, 0, 100);
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
('s1_focus_12', 'rect', false, 398, 439, 64, 90, '#8E4A3B', 4, 0, 100);
AT 0.60 UPDATE layers SET opacity = 100, width = 64, x = 398 WHERE id = 's1_bar_1'  WITH (duration = 0.60, ease = 'out');
AT 1.25 UPDATE layers SET opacity = 100, width = 64, x = 462 WHERE id = 's1_bar_2'  WITH (duration = 0.60, ease = 'out');
AT 1.90 UPDATE layers SET opacity = 100, width = 64, x = 78  WHERE id = 's1_bar_3'  WITH (duration = 0.60, ease = 'out');
AT 2.55 UPDATE layers SET opacity = 100, width = 64, x = 142 WHERE id = 's1_bar_4'  WITH (duration = 0.60, ease = 'out');
AT 3.20 UPDATE layers SET opacity = 100, width = 64, x = 206 WHERE id = 's1_bar_5'  WITH (duration = 0.60, ease = 'out');
AT 3.85 UPDATE layers SET opacity = 100, width = 64, x = 270 WHERE id = 's1_bar_6'  WITH (duration = 0.60, ease = 'out');
AT 4.50 UPDATE layers SET opacity = 100, width = 64, x = 334 WHERE id = 's1_bar_7'  WITH (duration = 0.60, ease = 'out');
AT 5.15 UPDATE layers SET opacity = 100, width = 64, x = 398 WHERE id = 's1_bar_8'  WITH (duration = 0.60, ease = 'out');
AT 5.80 UPDATE layers SET opacity = 100, width = 64, x = 462 WHERE id = 's1_bar_9'  WITH (duration = 0.60, ease = 'out');
AT 6.45 UPDATE layers SET opacity = 100, width = 64, x = 78  WHERE id = 's1_bar_10' WITH (duration = 0.60, ease = 'out');
AT 7.10 UPDATE layers SET opacity = 100, width = 64, x = 142 WHERE id = 's1_bar_11' WITH (duration = 0.60, ease = 'out');
AT 7.75 UPDATE layers SET opacity = 100, width = 64, x = 206 WHERE id = 's1_bar_12' WITH (duration = 0.60, ease = 'out');
AT 8.40 UPDATE layers SET opacity = 100, width = 64, x = 270 WHERE id = 's1_bar_13' WITH (duration = 0.60, ease = 'out');
AT 9.05 UPDATE layers SET opacity = 100, width = 64, x = 334 WHERE id = 's1_bar_14' WITH (duration = 0.60, ease = 'out');
AT 9.70 UPDATE layers SET opacity = 100, width = 64, x = 398 WHERE id = 's1_bar_15' WITH (duration = 0.70, ease = 'out');
-- Движение камеры за заполняющимися днями
AT 0.5  UPDATE camera SET x = 410, y = 265, zoom = 1.65 WITH (duration = 1.1, ease = 'inOut');
AT 1.8  UPDATE camera SET x = 140, y = 355, zoom = 1.65 WITH (duration = 1.1, ease = 'inOut');
AT 2.9  UPDATE camera SET x = 410, y = 355, zoom = 1.65 WITH (duration = 3.2, ease = 'linear');
AT 6.3  UPDATE camera SET x = 140, y = 442, zoom = 1.65 WITH (duration = 1.1, ease = 'inOut');
AT 7.4  UPDATE camera SET x = 385, y = 442, zoom = 1.85 WITH (duration = 3.2, ease = 'inOut');
AT 10.6 UPDATE layers SET opacity = 22 WHERE id = 's1_focus_12' WITH (duration = 0.45, ease = 'out', repeat = 1, yoyo = true);
-- ============================================================================
-- 4. ПЛАВНЫЙ ПЕРЕЕЗД КАМЕРЫ НА ЭКРАН ДНЯ 12.12 (x = 1120) [12.4 — 26.0 с]
-- ============================================================================
AT 12.4 UPDATE camera SET x = 1120, y = 480, zoom = 1.0 WITH (duration = 1.5, ease = 'inOut');
AT 14.0 DELETE FROM layers WHERE id LIKE 's1_%';
-- Подгружаем разворот дня 15 (12 декабря) ровно к началу переезда камеры
AT 12.2 INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity, scale) VALUES
('s2_page',     'rect',    false, 1120, 480, 500, 900, '#FCFBF7', 16, 100, 100),
('s2_foma_bg',  'ellipse', false, 1330, 62,  46,  46,  '#9E2A2B', 0,  100, 100),
('s2_branch',   'ellipse', false, 1056, 118, 86,  20,  '#C99E57', 0,  45,  100),
('s2_div_v',    'rect',    false, 1188, 118, 1.5, 36,  '#8C8881', 0,  100, 100),
('s2_line_1',   'rect',    false, 1120, 246, 436, 1.5, '#8E4A3B', 0,  100, 100),
('s2_line_2',   'rect',    false, 1120, 304, 436, 1,   '#8C8881', 0,  100, 100),
('s2_line_3a',  'rect',    false, 956,  354, 104, 1,   '#8C8881', 0,  100, 100),
('s2_line_3b',  'rect',    false, 1284, 354, 104, 1,   '#8C8881', 0,  100, 100),
('s2_q_card',   'rect',    false, 1120, 436, 436, 112, '#F4EFE4', 12, 0,   96),
('s2_notes_bg', 'rect',    false, 1120, 626, 436, 224, '#FFFFFF', 12, 0,   98),
('s2_candle_g', 'ellipse', false, 1120, 818, 68,  68,  '#F5D076', 0,  35,  100),
('s2_candle_b', 'rect',    false, 1120, 846, 36,  30,  '#E8D9B5', 6,  100, 100),
('s2_flame',    'ellipse', false, 1120, 816, 10,  22,  '#F59E0B', 0,  100, 100);
-- Векторные иконки трапезы дня (кувшин с маслом и рыба) вместо emoji
AT 12.2 INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
('s2_food_oil',  'path', false, 1210, 118, 15, 20, '#783324', 100, 'M5 0 L11 0 L11 3 L15 7 L15 20 L1 20 L1 7 L5 3 Z'),
('s2_food_fish', 'path', false, 1234, 119, 22, 13, '#783324', 100, 'M0 5 C5 0 13 0 18 5 L23 1 L23 9 L18 5 C13 10 5 10 0 5 Z');
-- Векторные линейки в блоке заметок вместо многоточий
AT 12.2 INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
('s2_rule_1', 'rect', false, 1120, 550, 392, 1, '#C7C2B8', 0, 0),
('s2_rule_2', 'rect', false, 1120, 586, 392, 1, '#C7C2B8', 0, 0),
('s2_rule_3', 'rect', false, 1120, 622, 392, 1, '#C7C2B8', 0, 0),
('s2_rule_4', 'rect', false, 1120, 658, 392, 1, '#C7C2B8', 0, 0),
('s2_rule_5', 'rect', false, 1120, 694, 392, 1, '#C7C2B8', 0, 0);
-- Тексты разворота с точным левым, центральным и правым выравниванием (align)
AT 12.2 INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity, scale) VALUES
('s2_top_k',   'text', false, 'духовный дневник рождественского поста', 'Montserrat',       'left',   902,  58,  11, '#5A564E', 100, 100),
('s2_foma_s',  'text', false, 'ЖУРНАЛ',                                'Montserrat',       'center', 1330, 52,  7,  '#F3EFE6', 100, 100),
('s2_foma_t',  'text', false, 'ФОМА',                                  'Playfair Display', 'center', 1330, 69,  13, '#FFFFFF', 100, 100),
('s2_etap_l',  'text', false, 'этап 2',                                'Montserrat',       'left',   902,  108, 12, '#5A564E', 100, 100),
('s2_etap_n',  'text', false, 'Обетование',                            'Playfair Display', 'left',   902,  130, 18, '#783324', 100, 100),
('s2_day_n',   'text', false, 'день 15',                               'Montserrat',       'right',  1174, 108, 12, '#5A564E', 100, 100),
('s2_day_d',   'text', false, '12 декабря',                            'Montserrat',       'right',  1174, 130, 14, '#1C1B19', 100, 100),
('s2_food_t1', 'text', false, 'горячая пища',                          'Montserrat',       'left',   1254, 108, 12, '#3A3834', 100, 100),
('s2_food_t2', 'text', false, 'с маслом и рыба',                       'Montserrat',       'left',   1254, 128, 12, '#3A3834', 100, 100),
('s2_h1',      'text', false, 'Путешествие братьев',                   'Playfair Display', 'center', 1120, 184, 30, '#783324', 0,   96),
('s2_h2',      'text', false, 'Иосифа в Египет',                       'Playfair Display', 'center', 1120, 220, 30, '#783324', 0,   96),
('s2_read_l',  'text', false, 'чтение дня',                            'Montserrat',       'left',   902,  274, 13, '#783324', 0,   100),
('s2_read_v',  'text', false, 'Книга Бытия 28:10–22',                  'Playfair Display', 'right',  1338, 274, 16, '#783324', 0,   100),
('s2_m_lbl',   'text', false, 'главная мысль из чтения',               'Montserrat',       'center', 1120, 326, 13, '#3A3834', 0,   100),
('s2_q_lbl',   'text', false, 'вопрос для размышления',                'Montserrat',       'center', 1120, 358, 13, '#3A3834', 0,   100),
('s2_q_t1',    'text', false, 'Что обычно мешает мне сделать первый шаг', 'Playfair Display', 'center', 1120, 412, 17, '#3A3834', 0, 96),
('s2_q_t2',    'text', false, 'к примирению с человеком,',             'Playfair Display', 'center', 1120, 438, 17, '#3A3834', 0,   96),
('s2_q_t3',    'text', false, 'который меня обидел?',                  'Playfair Display', 'center', 1120, 464, 17, '#3A3834', 0,   96);
-- Поочерёдное проявление блоков разворота дневника [13.7 — 17.5 с]
AT 13.7 UPDATE layers SET opacity = 100, scale = 100 WHERE id IN ('s2_h1', 's2_h2') WITH (duration = 0.55, ease = 'out');
AT 14.1 UPDATE layers SET opacity = 100              WHERE id IN ('s2_read_l', 's2_read_v', 's2_m_lbl') WITH (duration = 0.45, ease = 'out');
AT 14.6 UPDATE layers SET opacity = 100, scale = 100 WHERE id IN ('s2_q_lbl', 's2_q_card', 's2_q_t1', 's2_q_t2', 's2_q_t3') WITH (duration = 0.6, ease = [0.22, 1, 0.36, 1]);
AT 15.2 UPDATE layers SET opacity = 100, scale = 100 WHERE id LIKE 's2_notes%' OR id LIKE 's2_rule_%' WITH (duration = 0.5, ease = 'out');
-- Живое мерцание свечи внизу страницы до конца ролика [14.0 — 25.0 с]
AT 14.0 UPDATE layers SET scale = 118, opacity = 55 WHERE id = 's2_candle_g' WITH (duration = 1.4, ease = 'inOut', repeat = 7, yoyo = true);
AT 14.0 UPDATE layers SET scale = 110               WHERE id = 's2_flame'    WITH (duration = 0.9, ease = 'inOut', repeat = 11, yoyo = true);
-- Мягкий акцентный наезд камеры на вопрос для размышления [17.0 — 23.5 с]
AT 17.0 UPDATE camera SET x = 1120, y = 415, zoom = 1.07 WITH (duration = 2.2, ease = 'inOut');
AT 22.0 UPDATE camera SET x = 1120, y = 480, zoom = 1.0  WITH (duration = 2.0, ease = 'inOut');
