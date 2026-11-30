-- ============================================================================
-- 🌍 ПРОДОЛЖИТЕЛЬНОСТЬ ЖИЗНИ · 1950 VS 2026 (LIGHT EDITORIAL EDITION)
-- Формат: 540x960 (9:16), 60 fps, длительность 20.0 с
-- 15 стран, двойные шкалы (1950 синий -> 2026 зелёный), кружки прироста (+Δ)
-- Палитра: фон #F7F5F0, карточка #FFFFFF, полосы строк #F8FAFC,
--          1950 #1D63B8, 2026 #15803D, бейдж прироста #0F3D2E
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 20.0;

-- Стартовая позиция камеры: общий план
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. СВЕТЛЫЙ ХОЛСТ, КАРТОЧКА, ЗАГОЛОВОК И ЛЕГЕНДА 1950 VS 2026
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bg_paper',  'rect',    270, 480, 900, 1500, '#F7F5F0', 0,  100),
  ('card_rim',  'rect',    270, 480, 514, 934,  '#E5E0D8', 24, 100),
  ('card_bg',   'rect',    270, 480, 510, 930,  '#FFFFFF', 22, 100),
  -- Вертикальный акцент слева от заголовка
  ('hdr_bar',   'rect',    34,  68,  5,   68,   '#15803D', 2,  100),
  -- Индикаторы легенды 1950 VS 2026
  ('leg_1950',  'rect',    356, 92,  46,  4,    '#1D63B8', 2,  100),
  ('leg_2026',  'rect',    464, 92,  46,  4,    '#15803D', 2,  100),
  ('vs_ring',   'ellipse', 410, 68,  30,  30,   '#E2E8F0', 0,  100),
  ('vs_in',     'ellipse', 410, 68,  26,  26,   '#FFFFFF', 0,  100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('hdr_t1',   'text', 'ПРОДОЛЖИТЕЛЬНОСТЬ', 'Montserrat',     174, 52,  21, '#0F172A', 100),
  ('hdr_t2',   'text', 'ЖИЗНИ',             'Montserrat',     96,  82,  28, '#15803D', 100),
  ('yr_1950',  'text', '1950',              'JetBrains Mono', 356, 72,  18, '#1D63B8', 100),
  ('yr_vs',    'text', 'VS',                'Montserrat',     410, 71,  11, '#64748B', 100),
  ('yr_2026',  'text', '2026',              'JetBrains Mono', 464, 72,  18, '#15803D', 100),
  ('src_txt',  'text', 'Источник: World Population Prospects · 1950–2026', 'Montserrat', 270, 928, 11, '#64748B', 100);

-- ============================================================================
-- 2. ПОЛОСЫ СТРОК (15 СТРАН, y = 132 .. 888, шаг 54 px)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('row_01', 'rect', 270, 132, 486, 48, '#F8FAFC', 10, 100),
  ('row_02', 'rect', 270, 186, 486, 48, '#FFFFFF', 10, 100),
  ('row_03', 'rect', 270, 240, 486, 48, '#F8FAFC', 10, 100),
  ('row_04', 'rect', 270, 294, 486, 48, '#FFFFFF', 10, 100),
  ('row_05', 'rect', 270, 348, 486, 48, '#F8FAFC', 10, 100),
  ('row_06', 'rect', 270, 402, 486, 48, '#FFFFFF', 10, 100),
  ('row_07', 'rect', 270, 456, 486, 48, '#F8FAFC', 10, 100),
  ('row_08', 'rect', 270, 510, 486, 48, '#FFFFFF', 10, 100),
  ('row_09', 'rect', 270, 564, 486, 48, '#F8FAFC', 10, 100),
  ('row_10', 'rect', 270, 618, 486, 48, '#FFFFFF', 10, 100),
  ('row_11', 'rect', 270, 672, 486, 48, '#F8FAFC', 10, 100),
  ('row_12', 'rect', 270, 726, 486, 48, '#FFFFFF', 10, 100),
  ('row_13', 'rect', 270, 780, 486, 48, '#F8FAFC', 10, 100),
  ('row_14', 'rect', 270, 834, 486, 48, '#FFFFFF', 10, 100),
  ('row_15', 'rect', 270, 888, 486, 48, '#F8FAFC', 10, 100);

-- Круглые значки флагов слева (x = 46, диаметр 24 px) + названия стран (x = 122)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Внешние ободки для светлых флагов
  ('fl_01_r', 'ellipse', 46, 132, 24, 24, '#CBD5E1', 0, 100),
  ('fl_01_b', 'ellipse', 46, 132, 22, 22, '#0072CE', 0, 100),
  ('fl_01_m', 'rect',    46, 132, 20, 7,  '#0F172A', 0, 100),
  ('fl_02_b', 'ellipse', 46, 186, 24, 24, '#9E3039', 0, 100),
  ('fl_02_m', 'rect',    46, 186, 22, 5,  '#FFFFFF', 0, 100),
  ('fl_03_b', 'ellipse', 46, 240, 24, 24, '#006A44', 0, 100),
  ('fl_03_t', 'rect',    46, 234, 18, 5,  '#FDB913', 2, 100),
  ('fl_04_b', 'ellipse', 46, 294, 24, 24, '#0033A0', 0, 100),
  ('fl_04_t', 'rect',    46, 288, 18, 5,  '#D90012', 2, 100),
  ('fl_05_b', 'ellipse', 46, 348, 24, 24, '#0057B7', 0, 100),
  ('fl_05_d', 'rect',    46, 353, 18, 6,  '#FFD700', 2, 100),
  ('fl_06_r', 'ellipse', 46, 402, 24, 24, '#CBD5E1', 0, 100),
  ('fl_06_b', 'ellipse', 46, 402, 22, 22, '#FFFFFF', 0, 100),
  ('fl_06_v', 'rect',    46, 402, 5,  20, '#FF0000', 0, 100),
  ('fl_06_h', 'rect',    46, 402, 20, 5,  '#FF0000', 0, 100),
  ('fl_07_b', 'ellipse', 46, 456, 24, 24, '#CE1720', 0, 100),
  ('fl_07_d', 'rect',    46, 462, 18, 5,  '#007C30', 2, 100),
  ('fl_08_b', 'ellipse', 46, 510, 24, 24, '#ED2939', 0, 100),
  ('fl_08_t', 'rect',    46, 504, 18, 5,  '#00B5E2', 2, 100),
  ('fl_09_b', 'ellipse', 46, 564, 24, 24, '#00AFCA', 0, 100),
  ('fl_09_s', 'ellipse', 46, 564, 10, 10, '#FEC50C', 0, 100),
  ('fl_10_r', 'ellipse', 46, 618, 24, 24, '#CBD5E1', 0, 100),
  ('fl_10_b', 'ellipse', 46, 618, 22, 22, '#0039A6', 0, 100),
  ('fl_10_t', 'rect',    46, 612, 18, 5,  '#FFFFFF', 2, 100),
  ('fl_11_b', 'ellipse', 46, 672, 24, 24, '#0099B5', 0, 100),
  ('fl_11_m', 'rect',    46, 672, 22, 5,  '#FFFFFF', 0, 100),
  ('fl_12_r', 'ellipse', 46, 726, 24, 24, '#CBD5E1', 0, 100),
  ('fl_12_b', 'ellipse', 46, 726, 22, 22, '#FFFFFF', 0, 100),
  ('fl_12_t', 'rect',    46, 720, 18, 5,  '#CC0000', 2, 100),
  ('fl_13_b', 'ellipse', 46, 780, 24, 24, '#E8112D', 0, 100),
  ('fl_13_s', 'ellipse', 46, 780, 10, 10, '#FFEF00', 0, 100),
  ('fl_14_b', 'ellipse', 46, 834, 24, 24, '#FFD200', 0, 100),
  ('fl_14_l', 'rect',    40, 834, 6,  16, '#0046AE', 2, 100),
  ('fl_15_b', 'ellipse', 46, 888, 24, 24, '#00843D', 0, 100),
  ('fl_15_l', 'rect',    41, 888, 4,  18, '#D22630', 1, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('c_01', 'text', 'ЭСТОНИЯ',     'Montserrat', 120, 136, 13, '#1E293B', 100),
  ('c_02', 'text', 'ЛАТВИЯ',      'Montserrat', 120, 190, 13, '#1E293B', 100),
  ('c_03', 'text', 'ЛИТВА',       'Montserrat', 120, 244, 13, '#1E293B', 100),
  ('c_04', 'text', 'АРМЕНИЯ',     'Montserrat', 120, 298, 13, '#1E293B', 100),
  ('c_05', 'text', 'УКРАИНА',     'Montserrat', 120, 352, 13, '#1E293B', 100),
  ('c_06', 'text', 'ГРУЗИЯ',      'Montserrat', 120, 406, 13, '#1E293B', 100),
  ('c_07', 'text', 'БЕЛАРУСЬ',    'Montserrat', 120, 460, 13, '#1E293B', 100),
  ('c_08', 'text', 'АЗЕРБАЙДЖАН', 'Montserrat', 120, 514, 12, '#1E293B', 100),
  ('c_09', 'text', 'КАЗАХСТАН',   'Montserrat', 120, 568, 13, '#1E293B', 100),
  ('c_10', 'text', 'РОССИЯ',      'Montserrat', 120, 622, 13, '#1E293B', 100),
  ('c_11', 'text', 'УЗБЕКИСТАН',  'Montserrat', 120, 676, 12, '#1E293B', 100),
  ('c_12', 'text', 'ТАДЖИКИСТАН', 'Montserrat', 120, 730, 12, '#1E293B', 100),
  ('c_13', 'text', 'КЫРГЫЗСТАН',  'Montserrat', 120, 784, 12, '#1E293B', 100),
  ('c_14', 'text', 'МОЛДОВА',     'Montserrat', 120, 838, 13, '#1E293B', 100),
  ('c_15', 'text', 'ТУРКМЕНИСТАН','Montserrat', 120, 892, 12, '#1E293B', 100);

-- ============================================================================
-- 3. ДВОЙНЫЕ ШКАЛЫ ДАННЫХ (СТАРТ ОТ x = 182, МАКСИМУМ ДО x = 496, ШИРИНА 314)
-- Масштаб: 80 лет = 314 px (1 год ≈ 3.92 px).
--   Верхняя полоса (y - 7): 2026 год (#15803D)
--   Нижняя полоса  (y + 7): 1950 год (#1D63B8)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Треки-подложки (314 px, центр x = 339)
  ('tr_01', 'rect', 339, 132, 314, 28, '#E2E8F0', 6, 45),
  ('tr_02', 'rect', 339, 186, 314, 28, '#E2E8F0', 6, 45),
  ('tr_03', 'rect', 339, 240, 314, 28, '#E2E8F0', 6, 45),
  ('tr_04', 'rect', 339, 294, 314, 28, '#E2E8F0', 6, 45),
  ('tr_05', 'rect', 339, 348, 314, 28, '#E2E8F0', 6, 45),
  ('tr_06', 'rect', 339, 402, 314, 28, '#E2E8F0', 6, 45),
  ('tr_07', 'rect', 339, 456, 314, 28, '#E2E8F0', 6, 45),
  ('tr_08', 'rect', 339, 510, 314, 28, '#E2E8F0', 6, 45),
  ('tr_09', 'rect', 339, 564, 314, 28, '#E2E8F0', 6, 45),
  ('tr_10', 'rect', 339, 618, 314, 28, '#E2E8F0', 6, 45),
  ('tr_11', 'rect', 339, 672, 314, 28, '#E2E8F0', 6, 45),
  ('tr_12', 'rect', 339, 726, 314, 28, '#E2E8F0', 6, 45),
  ('tr_13', 'rect', 339, 780, 314, 28, '#E2E8F0', 6, 45),
  ('tr_14', 'rect', 339, 834, 314, 28, '#E2E8F0', 6, 45),
  ('tr_15', 'rect', 339, 888, 314, 28, '#E2E8F0', 6, 45),

  -- Полосы 2026 (зелёные, верхняя половина бара)
  ('b26_01', 'rect', 183, 125, 2, 13, '#15803D', 4, 0), -- 79.6 -> w=312, x=338
  ('b26_02', 'rect', 183, 179, 2, 13, '#15803D', 4, 0), -- 76.6 -> w=300, x=332
  ('b26_03', 'rect', 183, 233, 2, 13, '#15803D', 4, 0), -- 76.5 -> w=300, x=332
  ('b26_04', 'rect', 183, 287, 2, 13, '#15803D', 4, 0), -- 76.2 -> w=298, x=331
  ('b26_05', 'rect', 183, 341, 2, 13, '#15803D', 4, 0), -- 75.0 -> w=294, x=329
  ('b26_06', 'rect', 183, 395, 2, 13, '#15803D', 4, 0), -- 75.0 -> w=294, x=329
  ('b26_07', 'rect', 183, 449, 2, 13, '#15803D', 4, 0), -- 75.0 -> w=294, x=329
  ('b26_08', 'rect', 183, 503, 2, 13, '#15803D', 4, 0), -- 74.9 -> w=294, x=329
  ('b26_09', 'rect', 183, 557, 2, 13, '#15803D', 4, 0), -- 74.8 -> w=293, x=328.5
  ('b26_10', 'rect', 183, 611, 2, 13, '#15803D', 4, 0), -- 73.7 -> w=289, x=326.5
  ('b26_11', 'rect', 183, 665, 2, 13, '#15803D', 4, 0), -- 72.8 -> w=285, x=324.5
  ('b26_12', 'rect', 183, 719, 2, 13, '#15803D', 4, 0), -- 72.2 -> w=283, x=323.5
  ('b26_13', 'rect', 183, 773, 2, 13, '#15803D', 4, 0), -- 72.1 -> w=283, x=323.5
  ('b26_14', 'rect', 183, 827, 2, 13, '#15803D', 4, 0), -- 71.6 -> w=281, x=322.5
  ('b26_15', 'rect', 183, 881, 2, 13, '#15803D', 4, 0), -- 70.5 -> w=276, x=320

  -- Полосы 1950 (синие, нижняя половина бара)
  ('b50_01', 'rect', 183, 139, 2, 13, '#1D63B8', 4, 0), -- 66.4 -> w=260, x=312
  ('b50_02', 'rect', 183, 193, 2, 13, '#1D63B8', 4, 0), -- 64.6 -> w=253, x=308.5
('b50_03', 'rect', 183, 247, 2, 13, '#1D63B8', 4, 0), -- 66.1 -> w=259, x=311.5
('b50_04', 'rect', 183, 301, 2, 13, '#1D63B8', 4, 0), -- 54.6 -> w=214, x=289
('b50_05', 'rect', 183, 355, 2, 13, '#1D63B8', 4, 0), -- 61.2 -> w=240, x=302
('b50_06', 'rect', 183, 409, 2, 13, '#1D63B8', 4, 0), -- 57.7 -> w=226, x=295
('b50_07', 'rect', 183, 463, 2, 13, '#1D63B8', 4, 0), -- 58.6 -> w=230, x=297
('b50_08', 'rect', 183, 517, 2, 13, '#1D63B8', 4, 0), -- 46.3 -> w=182, x=273
('b50_09', 'rect', 183, 571, 2, 13, '#1D63B8', 4, 0), -- 55.6 -> w=218, x=291
('b50_10', 'rect', 183, 625, 2, 13, '#1D63B8', 4, 0), -- 55.5 -> w=218, x=291
('b50_11', 'rect', 183, 679, 2, 13, '#1D63B8', 4, 0), -- 53.3 -> w=209, x=286.5
('b50_12', 'rect', 183, 733, 2, 13, '#1D63B8', 4, 0), -- 49.3 -> w=193, x=278.5
('b50_13', 'rect', 183, 787, 2, 13, '#1D63B8', 4, 0), -- 52.1 -> w=204, x=284
('b50_14', 'rect', 183, 841, 2, 13, '#1D63B8', 4, 0), -- 54.0 -> w=212, x=288
('b50_15', 'rect', 183, 895, 2, 13, '#1D63B8', 4, 0); -- 48.1 -> w=189, x=276.5
-- Кружки прироста (+Δ) на стыке окончания синей полосы 1950
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
('d_01', 'ellipse', 442, 132, 34, 34, '#0F3D2E', 0),
('d_02', 'ellipse', 435, 186, 34, 34, '#0F3D2E', 0),
('d_03', 'ellipse', 441, 240, 34, 34, '#0F3D2E', 0),
('d_04', 'ellipse', 396, 294, 34, 34, '#0F3D2E', 0),
('d_05', 'ellipse', 422, 348, 34, 34, '#0F3D2E', 0),
('d_06', 'ellipse', 408, 402, 34, 34, '#0F3D2E', 0),
('d_07', 'ellipse', 412, 456, 34, 34, '#0F3D2E', 0),
('d_08', 'ellipse', 364, 510, 34, 34, '#0F3D2E', 0),
('d_09', 'ellipse', 400, 564, 34, 34, '#0F3D2E', 0),
('d_10', 'ellipse', 400, 618, 34, 34, '#0F3D2E', 0),
('d_11', 'ellipse', 391, 672, 34, 34, '#0F3D2E', 0),
('d_12', 'ellipse', 375, 726, 34, 34, '#0F3D2E', 0),
('d_13', 'ellipse', 386, 780, 34, 34, '#0F3D2E', 0),
('d_14', 'ellipse', 394, 834, 34, 34, '#0F3D2E', 0),
('d_15', 'ellipse', 371, 888, 34, 34, '#0F3D2E', 0);
-- Числовые подписи: слева от кружка (1950), внутри кружка (+Δ), справа на полосе (2026)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
-- 1950 (белые цифры внутри синей полосы)
('v50_01', 'text', '66,4', 'JetBrains Mono', 408, 142, 10, '#FFFFFF', 0),
('v50_02', 'text', '64,6', 'JetBrains Mono', 401, 196, 10, '#FFFFFF', 0),
('v50_03', 'text', '66,1', 'JetBrains Mono', 407, 250, 10, '#FFFFFF', 0),
('v50_04', 'text', '54,6', 'JetBrains Mono', 362, 304, 10, '#FFFFFF', 0),
('v50_05', 'text', '61,2', 'JetBrains Mono', 388, 358, 10, '#FFFFFF', 0),
('v50_06', 'text', '57,7', 'JetBrains Mono', 374, 412, 10, '#FFFFFF', 0),
('v50_07', 'text', '58,6', 'JetBrains Mono', 378, 466, 10, '#FFFFFF', 0),
('v50_08', 'text', '46,3', 'JetBrains Mono', 330, 520, 10, '#FFFFFF', 0),
('v50_09', 'text', '55,6', 'JetBrains Mono', 366, 574, 10, '#FFFFFF', 0),
('v50_10', 'text', '55,5', 'JetBrains Mono', 366, 628, 10, '#FFFFFF', 0),
('v50_11', 'text', '53,3', 'JetBrains Mono', 357, 682, 10, '#FFFFFF', 0),
('v50_12', 'text', '49,3', 'JetBrains Mono', 341, 736, 10, '#FFFFFF', 0),
('v50_13', 'text', '52,1', 'JetBrains Mono', 352, 790, 10, '#FFFFFF', 0),
('v50_14', 'text', '54',   'JetBrains Mono', 364, 844, 10, '#FFFFFF', 0),
('v50_15', 'text', '48,1', 'JetBrains Mono', 337, 898, 10, '#FFFFFF', 0),
-- Прирост (+Δ) внутри кружков
('vd_01', 'text', '+13,2', 'JetBrains Mono', 442, 135, 9,  '#FFFFFF', 0),
('vd_02', 'text', '+12',   'JetBrains Mono', 435, 189, 10, '#FFFFFF', 0),
('vd_03', 'text', '+10,4', 'JetBrains Mono', 441, 243, 9,  '#FFFFFF', 0),
('vd_04', 'text', '+21,6', 'JetBrains Mono', 396, 297, 9,  '#FFFFFF', 0),
('vd_05', 'text', '+13,8', 'JetBrains Mono', 422, 351, 9,  '#FFFFFF', 0),
('vd_06', 'text', '+17,3', 'JetBrains Mono', 408, 405, 9,  '#FFFFFF', 0),
('vd_07', 'text', '+16,4', 'JetBrains Mono', 412, 459, 9,  '#FFFFFF', 0),
('vd_08', 'text', '+28,6', 'JetBrains Mono', 364, 513, 9,  '#FFFFFF', 0),
('vd_09', 'text', '+19,2', 'JetBrains Mono', 400, 567, 9,  '#FFFFFF', 0),
('vd_10', 'text', '+18,2', 'JetBrains Mono', 400, 621, 9,  '#FFFFFF', 0),
('vd_11', 'text', '+19,5', 'JetBrains Mono', 391, 675, 9,  '#FFFFFF', 0),
('vd_12', 'text', '+22,9', 'JetBrains Mono', 375, 729, 9,  '#FFFFFF', 0),
('vd_13', 'text', '+20',   'JetBrains Mono', 386, 783, 10, '#FFFFFF', 0),
('vd_14', 'text', '+17,6', 'JetBrains Mono', 394, 837, 9,  '#FFFFFF', 0),
('vd_15', 'text', '+22,4', 'JetBrains Mono', 371, 891, 9,  '#FFFFFF', 0),
-- 2026 (белые цифры на конце зелёной полосы)
('v26_01', 'text', '79,6', 'JetBrains Mono', 478, 128, 10, '#FFFFFF', 0),
('v26_02', 'text', '76,6', 'JetBrains Mono', 466, 182, 10, '#FFFFFF', 0),
('v26_03', 'text', '76,5', 'JetBrains Mono', 466, 236, 10, '#FFFFFF', 0),
('v26_04', 'text', '76,2', 'JetBrains Mono', 464, 290, 10, '#FFFFFF', 0),
('v26_05', 'text', '75',   'JetBrains Mono', 464, 344, 10, '#FFFFFF', 0),
('v26_06', 'text', '75',   'JetBrains Mono', 464, 398, 10, '#FFFFFF', 0),
('v26_07', 'text', '75',   'JetBrains Mono', 464, 452, 10, '#FFFFFF', 0),
('v26_08', 'text', '74,9', 'JetBrains Mono', 460, 506, 10, '#FFFFFF', 0),
('v26_09', 'text', '74,8', 'JetBrains Mono', 459, 560, 10, '#FFFFFF', 0),
('v26_10', 'text', '73,7', 'JetBrains Mono', 455, 614, 10, '#FFFFFF', 0),
('v26_11', 'text', '72,8', 'JetBrains Mono', 451, 668, 10, '#FFFFFF', 0),
('v26_12', 'text', '72,2', 'JetBrains Mono', 449, 722, 10, '#FFFFFF', 0),
('v26_13', 'text', '72,1', 'JetBrains Mono', 449, 776, 10, '#FFFFFF', 0),
('v26_14', 'text', '71,6', 'JetBrains Mono', 447, 830, 10, '#FFFFFF', 0),
('v26_15', 'text', '70,5', 'JetBrains Mono', 442, 884, 10, '#FFFFFF', 0);
-- ============================================================================
-- 4. ТАЙМЛАЙН: ВОЛНА 1950 -> ВОЛНА 2026 + ПРОВОДКА КАМЕРОЙ -> ОБЩИЙ ПЛАН
-- ============================================================================
-- [1.2 — 4.8 с] ВОЛНА 1: заполнение синих полос 1950 года сверху вниз
AT 1.20 UPDATE layers SET opacity = 100, width = 260, x = 312.0 WHERE id = 'b50_01' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.32 UPDATE layers SET opacity = 100, width = 253, x = 308.5 WHERE id = 'b50_02' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.44 UPDATE layers SET opacity = 100, width = 259, x = 311.5 WHERE id = 'b50_03' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.56 UPDATE layers SET opacity = 100, width = 214, x = 289.0 WHERE id = 'b50_04' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.68 UPDATE layers SET opacity = 100, width = 240, x = 302.0 WHERE id = 'b50_05' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.80 UPDATE layers SET opacity = 100, width = 226, x = 295.0 WHERE id = 'b50_06' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 1.92 UPDATE layers SET opacity = 100, width = 230, x = 297.0 WHERE id = 'b50_07' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.04 UPDATE layers SET opacity = 100, width = 182, x = 273.0 WHERE id = 'b50_08' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.16 UPDATE layers SET opacity = 100, width = 218, x = 291.0 WHERE id = 'b50_09' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.28 UPDATE layers SET opacity = 100, width = 218, x = 291.0 WHERE id = 'b50_10' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.40 UPDATE layers SET opacity = 100, width = 209, x = 286.5 WHERE id = 'b50_11' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.52 UPDATE layers SET opacity = 100, width = 193, x = 278.5 WHERE id = 'b50_12' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.64 UPDATE layers SET opacity = 100, width = 204, x = 284.0 WHERE id = 'b50_13' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.76 UPDATE layers SET opacity = 100, width = 212, x = 288.0 WHERE id = 'b50_14' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 2.88 UPDATE layers SET opacity = 100, width = 189, x = 276.5 WHERE id = 'b50_15' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 3.2 UPDATE layers SET opacity = 100 WHERE id LIKE 'v50_%' WITH (duration = 0.4, ease = 'out');
-- [4.5 — 14.8 с] ВОЛНА 2: наезд камеры + заполнение зелёных полос 2026 + кружки прироста (+Δ)
AT 4.5 UPDATE camera SET x = 310, y = 260, zoom = 1.26 WITH (duration = 1.1, ease = [0.22, 1, 0.36, 1]);
AT 5.6 UPDATE camera SET x = 310, y = 720, zoom = 1.26 WITH (duration = 7.6, ease = 'linear');
-- 01 Эстония
AT 4.90 UPDATE layers SET opacity = 100, width = 312, x = 338.0 WHERE id = 'b26_01' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 5.25 UPDATE layers SET opacity = 100 WHERE id IN ('d_01', 'vd_01', 'v26_01') WITH (duration = 0.3, ease = 'out');
-- 02 Латвия
AT 5.35 UPDATE layers SET opacity = 100, width = 300, x = 332.0 WHERE id = 'b26_02' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 5.70 UPDATE layers SET opacity = 100 WHERE id IN ('d_02', 'vd_02', 'v26_02') WITH (duration = 0.3, ease = 'out');
-- 03 Литва
AT 5.80 UPDATE layers SET opacity = 100, width = 300, x = 332.0 WHERE id = 'b26_03' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 6.15 UPDATE layers SET opacity = 100 WHERE id IN ('d_03', 'vd_03', 'v26_03') WITH (duration = 0.3, ease = 'out');
-- 04 Армения
AT 6.25 UPDATE layers SET opacity = 100, width = 298, x = 331.0 WHERE id = 'b26_04' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 6.60 UPDATE layers SET opacity = 100 WHERE id IN ('d_04', 'vd_04', 'v26_04') WITH (duration = 0.3, ease = 'out');
-- 05 Украина
AT 6.70 UPDATE layers SET opacity = 100, width = 294, x = 329.0 WHERE id = 'b26_05' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 7.05 UPDATE layers SET opacity = 100 WHERE id IN ('d_05', 'vd_05', 'v26_05') WITH (duration = 0.3, ease = 'out');
-- 06 Грузия
AT 7.15 UPDATE layers SET opacity = 100, width = 294, x = 329.0 WHERE id = 'b26_06' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 7.50 UPDATE layers SET opacity = 100 WHERE id IN ('d_06', 'vd_06', 'v26_06') WITH (duration = 0.3, ease = 'out');
-- 07 Беларусь
AT 7.60 UPDATE layers SET opacity = 100, width = 294, x = 329.0 WHERE id = 'b26_07' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 7.95 UPDATE layers SET opacity = 100 WHERE id IN ('d_07', 'vd_07', 'v26_07') WITH (duration = 0.3, ease = 'out');
-- 08 Азербайджан (+28,6)
AT 8.05 UPDATE layers SET opacity = 100, width = 294, x = 329.0 WHERE id = 'b26_08' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 8.40 UPDATE layers SET opacity = 100 WHERE id IN ('d_08', 'vd_08', 'v26_08') WITH (duration = 0.3, ease = 'out');
-- 09 Казахстан
AT 8.50 UPDATE layers SET opacity = 100, width = 293, x = 328.5 WHERE id = 'b26_09' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 8.85 UPDATE layers SET opacity = 100 WHERE id IN ('d_09', 'vd_09', 'v26_09') WITH (duration = 0.3, ease = 'out');
-- 10 Россия
AT 8.95 UPDATE layers SET opacity = 100, width = 289, x = 326.5 WHERE id = 'b26_10' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 9.30 UPDATE layers SET opacity = 100 WHERE id IN ('d_10', 'vd_10', 'v26_10') WITH (duration = 0.3, ease = 'out');
-- 11 Узбекистан
AT 9.40 UPDATE layers SET opacity = 100, width = 285, x = 324.5 WHERE id = 'b26_11' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 9.75 UPDATE layers SET opacity = 100 WHERE id IN ('d_11', 'vd_11', 'v26_11') WITH (duration = 0.3, ease = 'out');
-- 12 Таджикистан
AT 9.85 UPDATE layers SET opacity = 100, width = 283, x = 323.5 WHERE id = 'b26_12' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 10.20 UPDATE layers SET opacity = 100 WHERE id IN ('d_12', 'vd_12', 'v26_12') WITH (duration = 0.3, ease = 'out');
-- 13 Кыргызстан
AT 10.30 UPDATE layers SET opacity = 100, width = 283, x = 323.5 WHERE id = 'b26_13' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 10.65 UPDATE layers SET opacity = 100 WHERE id IN ('d_13', 'vd_13', 'v26_13') WITH (duration = 0.3, ease = 'out');
-- 14 Молдова
AT 10.75 UPDATE layers SET opacity = 100, width = 281, x = 322.5 WHERE id = 'b26_14' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 11.10 UPDATE layers SET opacity = 100 WHERE id IN ('d_14', 'vd_14', 'v26_14') WITH (duration = 0.3, ease = 'out');
-- 15 Туркменистан
AT 11.20 UPDATE layers SET opacity = 100, width = 276, x = 320.0 WHERE id = 'b26_15' WITH (duration = 0.65, ease = [0.22, 1, 0.36, 1]);
AT 11.55 UPDATE layers SET opacity = 100 WHERE id IN ('d_15', 'vd_15', 'v26_15') WITH (duration = 0.3, ease = 'out');
-- [14.8 — 20.0 с] ПЛАВНЫЙ ВОЗВРАТ НА ПОЛНЫЙ ОБЩИЙ ПЛАН ИНФОГРАФИКИ
AT 14.8 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 2.0, ease = [0.22, 1, 0.36, 1]);
