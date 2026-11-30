-- ============================================================================
-- 📈 Т-БАНК · SMLT 1H — БИРЖЕВОЙ ГРАФИК И ИМПУЛЬС ВЫКУПА (LSL STUDIO)
-- Формат: 960x540 (16:9), 60 fps, длительность 16.0 с
-- Сюжет: общий план -> рост свечей слева направо -> наезд и ведение камеры
--        за последними барами -> импульс +5.56% и плашка -> отъезд на общий план
-- Палитра: фон #090E14, карточка #111922, сетка #1E293B, зелёный #16A34A,
--          красный #DC2626, акцент выкупа #FACC15
-- ============================================================================

UPDATE composition SET width = 960, height = 540, fps = 60, duration = 16.0;

-- Стартовая камера: полный общий план терминала
AT 0.0 UPDATE camera SET x = 480, y = 270, zoom = 1.0;

-- ============================================================================
-- 1. ТЁМНЫЙ ТЕРМИНАЛ, ДЕКОРАТИВНЫЕ СВЕЧИ НА ФОНЕ И КАРТОЧКА ГРАФИКА
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
  ('world_bg',     'rect', false, 480, 270, 1600, 1000, '#090E14', 0,  100),
  -- Фоновые полупрозрачные свечи за карточкой (как на референсе)
  ('bg_w1',        'rect', false, 64,  340, 2,    120,  '#334155', 1,  45),
  ('bg_b1',        'rect', false, 64,  365, 22,   54,   '#334155', 6,  45),
  ('bg_w2',        'rect', false, 725, 45,  2,    70,   '#334155', 1,  45),
  ('bg_b2',        'rect', false, 725, 38,  22,   44,   '#334155', 6,  45),
  ('bg_w3',        'rect', false, 896, 310, 2,    110,  '#334155', 1,  45),
  ('bg_b3',        'rect', false, 896, 305, 20,   52,   '#334155', 6,  45),
  -- Основная рамка и окно графика
  ('card_border',  'rect', false, 480, 270, 864,  468,  '#263342', 16, 100),
  ('card_bg',      'rect', false, 480, 270, 860,  464,  '#111A22', 15, 100),
  ('hdr_div',      'rect', false, 480, 102, 860,  1,    '#1E2A36', 0,  100),
  ('plot_bg',      'rect', false, 455, 286, 770,  338,  '#0E161E', 6,  100);

-- Кнопка тикера SMLT в левом верхнем углу карточки
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('tkr_btn', 'ellipse', 88, 70, 32, 32, '#1D74F5', 0, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('tkr_arr', 'path', 89, 70, 9, 14, '#FFFFFF', 100, 'M0 0 L9 7 L0 14 L0 10.5 L4.5 7 L0 3.5 Z');

-- Шапка терминала и строка OHLC
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('hdr_tkr',   'text', 'SMLT   1H   297,9 ₽',                          'Montserrat',     174, 62, 13, '#F8FAFC', 100),
  ('hdr_ohlc',  'text', 'O 282,2 ₽  H 301 ₽  L 280,8 ₽  C 297,9 ₽',     'JetBrains Mono', 238, 82, 11, '#22C55E', 100),
  ('hdr_brand', 'text', 'Т-БАНК',                                        'Montserrat',     856, 62, 14, '#F8FAFC', 100),
  ('hdr_date',  'text', '27 ноября 2026, 15:49 МСК',                    'Montserrat',     826, 82, 10, '#94A3B8', 100),
  ('sub_info',  'text', 'ГК Самолет, 1Ч, moex_mrng_evng_e_wknd_dlr  ОТКР 282.2  МАКС 301.0  МИН 280.8  ЗАКР 297.9 +15.7 (+5.56%)', 'JetBrains Mono', 392, 120, 10, '#22C55E', 100);

-- ============================================================================
-- 2. КООРДИНАТНАЯ СЕТКА, ЦЕНОВАЯ ШКАЛА СПРАВА И ВРЕМЕННАЯ ШКАЛА СНИЗУ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Горизонтальные линии сетки (шаг 30 px: 305.0 .. 255.0)
  ('g_h1', 'rect', 455, 136, 770, 1, '#192430', 0, 100),
  ('g_h2', 'rect', 455, 166, 770, 1, '#192430', 0, 100),
  ('g_h3', 'rect', 455, 196, 770, 1, '#192430', 0, 100),
  ('g_h4', 'rect', 455, 226, 770, 1, '#192430', 0, 100),
  ('g_h5', 'rect', 455, 256, 770, 1, '#192430', 0, 100),
  ('g_h6', 'rect', 455, 286, 770, 1, '#192430', 0, 100),
  ('g_h7', 'rect', 455, 316, 770, 1, '#192430', 0, 100),
  ('g_h8', 'rect', 455, 346, 770, 1, '#192430', 0, 100),
  ('g_h9', 'rect', 455, 376, 770, 1, '#192430', 0, 100),
  ('g_h10','rect', 455, 406, 770, 1, '#192430', 0, 100),
  ('g_h11','rect', 455, 436, 770, 1, '#192430', 0, 100),
  -- Вертикальные линии сетки
  ('g_v1', 'rect', 175, 286, 1, 338, '#192430', 0, 100),
  ('g_v2', 'rect', 285, 286, 1, 338, '#192430', 0, 100),
  ('g_v3', 'rect', 395, 286, 1, 338, '#192430', 0, 100),
  ('g_v4', 'rect', 505, 286, 1, 338, '#192430', 0, 100),
  ('g_v5', 'rect', 615, 286, 1, 338, '#192430', 0, 100),
  ('g_v6', 'rect', 725, 286, 1, 338, '#192430', 0, 100),
  -- Зелёный уровень текущей цены 297.9 (появится в момент пробоя)
  ('price_line', 'rect', 735, 180, 210, 1, '#16A34A', 0, 0),
  ('price_tag',  'rect', 858, 180, 76,  18, '#16A34A', 4, 0);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('p_305', 'text', '305.0', 'JetBrains Mono', 868, 139, 10, '#64748B', 100),
  ('p_300', 'text', '300.0', 'JetBrains Mono', 868, 169, 10, '#64748B', 100),
  ('p_295', 'text', '295.0', 'JetBrains Mono', 868, 199, 10, '#64748B', 100),
  ('p_290', 'text', '290.0', 'JetBrains Mono', 868, 229, 10, '#64748B', 100),
  ('p_285', 'text', '285.0', 'JetBrains Mono', 868, 259, 10, '#64748B', 100),
  ('p_280', 'text', '280.0', 'JetBrains Mono', 868, 289, 10, '#64748B', 100),
  ('p_275', 'text', '275.0', 'JetBrains Mono', 868, 319, 10, '#64748B', 100),
  ('p_270', 'text', '270.0', 'JetBrains Mono', 868, 349, 10, '#64748B', 100),
  ('p_265', 'text', '265.0', 'JetBrains Mono', 868, 379, 10, '#64748B', 100),
  ('p_260', 'text', '260.0', 'JetBrains Mono', 868, 409, 10, '#64748B', 100),
  ('p_255', 'text', '255.0', 'JetBrains Mono', 868, 439, 10, '#64748B', 100),
  ('p_cur', 'text', 'SMLT  297.9', 'JetBrains Mono', 854, 183, 10, '#FFFFFF', 0),
  -- Временная ось X
  ('t_1', 'text', '15:00', 'JetBrains Mono', 175, 474, 10, '#64748B', 100),
  ('t_2', 'text', '26',    'JetBrains Mono', 285, 474, 10, '#64748B', 100),
  ('t_3', 'text', '15:00', 'JetBrains Mono', 395, 474, 10, '#64748B', 100),
  ('t_4', 'text', '27',    'JetBrains Mono', 505, 474, 10, '#64748B', 100),
  ('t_5', 'text', '15:00', 'JetBrains Mono', 615, 474, 10, '#64748B', 100),
  ('t_6', 'text', '28',    'JetBrains Mono', 725, 474, 10, '#64748B', 100),
  ('t_7', 'text', '12:00', 'JetBrains Mono', 835, 474, 10, '#64748B', 100);

-- ============================================================================
-- 3. ЯПОНСКИЕ СВЕЧИ (24 БАРА: ТЕНИ + ТЕЛА СВЕЧЕЙ, СТАРТОВАЯ ВЫСОТА = 2 px)
-- Цвета: рост #16A34A (зелёный), падение #DC2626 (красный)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Тени (фитили) свечей
  ('w_01', 'rect', 84,  382, 2, 48, '#DC2626', 0, 0),
  ('w_02', 'rect', 96,  412, 2, 42, '#DC2626', 0, 0),
  ('w_03', 'rect', 108, 368, 2, 92, '#16A34A', 0, 0),
  ('w_04', 'rect', 120, 326, 2, 34, '#16A34A', 0, 0),
  ('w_05', 'rect', 132, 336, 2, 28, '#DC2626', 0, 0),
  ('w_06', 'rect', 144, 342, 2, 26, '#16A34A', 0, 0),
  ('w_07', 'rect', 156, 336, 2, 26, '#DC2626', 0, 0),
  ('w_08', 'rect', 168, 338, 2, 32, '#DC2626', 0, 0),
  ('w_09', 'rect', 180, 344, 2, 34, '#16A34A', 0, 0),
  ('w_10', 'rect', 192, 322, 2, 28, '#16A34A', 0, 0),
  ('w_11', 'rect', 204, 314, 2, 22, '#16A34A', 0, 0),
  ('w_12', 'rect', 216, 316, 2, 24, '#DC2626', 0, 0),
  ('w_13', 'rect', 228, 318, 2, 20, '#16A34A', 0, 0),
  ('w_14', 'rect', 240, 316, 2, 22, '#DC2626', 0, 0),
  ('w_15', 'rect', 252, 314, 2, 24, '#16A34A', 0, 0),
  -- Вторая волна свечей (сопровождение камерой)
  ('w_16', 'rect', 276, 316, 2, 22, '#DC2626', 0, 0),
  ('w_17', 'rect', 288, 318, 2, 24, '#16A34A', 0, 0),
  ('w_18', 'rect', 300, 314, 2, 26, '#DC2626', 0, 0),
  ('w_19', 'rect', 312, 326, 2, 32, '#DC2626', 0, 0),
  ('w_20', 'rect', 324, 346, 2, 34, '#DC2626', 0, 0),
  ('w_21', 'rect', 336, 354, 2, 36, '#16A34A', 0, 0),
  ('w_22', 'rect', 348, 336, 2, 28, '#16A34A', 0, 0),
  ('w_23', 'rect', 360, 316, 2, 26, '#16A34A', 0, 0),
  -- Консолидация и главный импульс выкупа (x = 576 .. 624)
  ('w_24', 'rect', 564, 282, 2, 22, '#16A34A', 0, 0),
  ('w_25', 'rect', 576, 280, 2, 20, '#DC2626', 0, 0),
  ('w_26', 'rect', 588, 276, 2, 22, '#16A34A', 0, 0),
  ('w_27', 'rect', 600, 268, 2, 24, '#16A34A', 0, 0),
  ('w_28', 'rect', 612, 272, 2, 22, '#DC2626', 0, 0),
  ('w_29', 'rect', 624, 220, 2, 136,'#16A34A', 0, 0);

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Тела свечей (изначально высота 2 px в точке открытия, вырастают по таймлайну)
  ('b_01', 'rect', 84,  366, 8, 2, '#DC2626', 1, 0),
  ('b_02', 'rect', 96,  396, 8, 2, '#DC2626', 1, 0),
  ('b_03', 'rect', 108, 412, 8, 2, '#16A34A', 1, 0),
  ('b_04', 'rect', 120, 332, 8, 2, '#16A34A', 1, 0),
  ('b_05', 'rect', 132, 326, 8, 2, '#DC2626', 1, 0),
  ('b_06', 'rect', 144, 342, 8, 2, '#16A34A', 1, 0),
  ('b_07', 'rect', 156, 334, 8, 2, '#DC2626', 1, 0),
  ('b_08', 'rect', 168, 342, 8, 2, '#DC2626', 1, 0),
  ('b_09', 'rect', 180, 354, 8, 2, '#16A34A', 1, 0),
  ('b_10', 'rect', 192, 336, 8, 2, '#16A34A', 1, 0),
  ('b_11', 'rect', 204, 320, 8, 2, '#16A34A', 1, 0),
  ('b_12', 'rect', 216, 314, 8, 2, '#DC2626', 1, 0),
  ('b_13', 'rect', 228, 322, 8, 2, '#16A34A', 1, 0),
  ('b_14', 'rect', 240, 316, 8, 2, '#DC2626', 1, 0),
  ('b_15', 'rect', 252, 322, 8, 2, '#16A34A', 1, 0),
  ('b_16', 'rect', 276, 314, 8, 2, '#DC2626', 1, 0),
  ('b_17', 'rect', 288, 322, 8, 2, '#16A34A', 1, 0),
  ('b_18', 'rect', 300, 316, 8, 2, '#DC2626', 1, 0),
  ('b_19', 'rect', 312, 322, 8, 2, '#DC2626', 1, 0),
  ('b_20', 'rect', 324, 338, 8, 2, '#DC2626', 1, 0),
  ('b_21', 'rect', 336, 366, 8, 2, '#16A34A', 1, 0),
  ('b_22', 'rect', 348, 352, 8, 2, '#16A34A', 1, 0),
  ('b_23', 'rect', 360, 332, 8, 2, '#16A34A', 1, 0),
  -- Последние бары перед импульсом и сама импульсная свеча b_29
  ('b_24', 'rect', 564, 286, 8, 2, '#16A34A', 1, 0),
  ('b_25', 'rect', 576, 282, 8, 2, '#DC2626', 1, 0),
('b_26', 'rect', 588, 286, 8, 2, '#16A34A', 1, 0),
('b_27', 'rect', 600, 276, 8, 2, '#16A34A', 1, 0),
('b_28', 'rect', 612, 268, 8, 2, '#DC2626', 1, 0),
('b_29', 'rect', 624, 278, 9, 2, '#16A34A', 1, 0);
-- ============================================================================
-- 4. АННОТАЦИЯ СОБЫТИЯ «ОБЪЯВЛЕНИЕ ЦЕНЫ ВЫКУПА АКЦИЙ» (ЖЁЛТАЯ ПЛАШКА + КОЛЬЦО)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('callout_line', 'rect',    598, 278, 44,  2,  '#FACC15', 1,  0),
('callout_ring', 'ellipse', 624, 278, 12,  12, '#FACC15', 0,  0),
('callout_core', 'ellipse', 624, 278, 7,   7,  '#111A22', 0,  0),
('callout_pill', 'rect',    448, 278, 256, 36, '#FACC15', 18, 0);
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('callout_txt', 'text', 'Объявление цены выкупа акций', 'Montserrat', 448, 282, 13, '#0F172A', 0);
-- ============================================================================
-- 5. ТАЙМЛАЙН ЗАПОЛНЕНИЯ СВЕЧЕЙ И СОПРОВОЖДЕНИЯ КАМЕРОЙ [0.0 — 16.0 с]
-- ============================================================================
-- [0.1 — 3.1 с] ОБЩИЙ ПЛАН: первые 15 свечей уже активно заполняются слева направо
AT 0.10 UPDATE layers SET opacity = 100, y = 381, height = 30 WHERE id = 'b_01' WITH (duration = 0.25, ease = 'out');
AT 0.15 UPDATE layers SET opacity = 100 WHERE id = 'w_01' WITH (duration = 0.2);
AT 0.30 UPDATE layers SET opacity = 100, y = 406, height = 20 WHERE id = 'b_02' WITH (duration = 0.25, ease = 'out');
AT 0.35 UPDATE layers SET opacity = 100 WHERE id = 'w_02' WITH (duration = 0.2);
AT 0.50 UPDATE layers SET opacity = 100, y = 374, height = 76 WHERE id = 'b_03' WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
AT 0.55 UPDATE layers SET opacity = 100 WHERE id = 'w_03' WITH (duration = 0.25);
AT 0.70 UPDATE layers SET opacity = 100, y = 328, height = 10 WHERE id = 'b_04' WITH (duration = 0.22, ease = 'out');
AT 0.75 UPDATE layers SET opacity = 100 WHERE id = 'w_04' WITH (duration = 0.2);
AT 0.90 UPDATE layers SET opacity = 100, y = 335, height = 18 WHERE id = 'b_05' WITH (duration = 0.22, ease = 'out');
AT 0.95 UPDATE layers SET opacity = 100 WHERE id = 'w_05' WITH (duration = 0.2);
AT 1.10 UPDATE layers SET opacity = 100, y = 338, height = 8  WHERE id = 'b_06' WITH (duration = 0.22, ease = 'out');
AT 1.15 UPDATE layers SET opacity = 100 WHERE id = 'w_06' WITH (duration = 0.2);
AT 1.30 UPDATE layers SET opacity = 100, y = 339, height = 10 WHERE id = 'b_07' WITH (duration = 0.22, ease = 'out');
AT 1.35 UPDATE layers SET opacity = 100 WHERE id = 'w_07' WITH (duration = 0.2);
AT 1.50 UPDATE layers SET opacity = 100, y = 349, height = 14 WHERE id = 'b_08' WITH (duration = 0.22, ease = 'out');
AT 1.55 UPDATE layers SET opacity = 100 WHERE id = 'w_08' WITH (duration = 0.2);
AT 1.70 UPDATE layers SET opacity = 100, y = 345, height = 18 WHERE id = 'b_09' WITH (duration = 0.22, ease = 'out');
AT 1.75 UPDATE layers SET opacity = 100 WHERE id = 'w_09' WITH (duration = 0.2);
AT 1.90 UPDATE layers SET opacity = 100, y = 328, height = 16 WHERE id = 'b_10' WITH (duration = 0.22, ease = 'out');
AT 1.95 UPDATE layers SET opacity = 100 WHERE id = 'w_10' WITH (duration = 0.2);
AT 2.10 UPDATE layers SET opacity = 100, y = 317, height = 6  WHERE id = 'b_11' WITH (duration = 0.22, ease = 'out');
AT 2.15 UPDATE layers SET opacity = 100 WHERE id = 'w_11' WITH (duration = 0.2);
AT 2.30 UPDATE layers SET opacity = 100, y = 318, height = 8  WHERE id = 'b_12' WITH (duration = 0.22, ease = 'out');
AT 2.35 UPDATE layers SET opacity = 100 WHERE id = 'w_12' WITH (duration = 0.2);
AT 2.50 UPDATE layers SET opacity = 100, y = 319, height = 6  WHERE id = 'b_13' WITH (duration = 0.22, ease = 'out');
AT 2.55 UPDATE layers SET opacity = 100 WHERE id = 'w_13' WITH (duration = 0.2);
AT 2.70 UPDATE layers SET opacity = 100, y = 319, height = 6  WHERE id = 'b_14' WITH (duration = 0.22, ease = 'out');
AT 2.75 UPDATE layers SET opacity = 100 WHERE id = 'w_14' WITH (duration = 0.2);
AT 2.90 UPDATE layers SET opacity = 100, y = 318, height = 8  WHERE id = 'b_15' WITH (duration = 0.22, ease = 'out');
AT 2.95 UPDATE layers SET opacity = 100 WHERE id = 'w_15' WITH (duration = 0.2);
-- [3.1 — 4.7 с] НАЕЗД КАМЕРЫ на зону активного формирования свечей (zoom 1.0 -> 1.95)
AT 3.1 UPDATE camera SET x = 320, y = 330, zoom = 1.95 WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
-- Свечи 16..23 заполняются во время наезда и начала сопровождения
AT 3.30 UPDATE layers SET opacity = 100, y = 318, height = 8  WHERE id = 'b_16' WITH (duration = 0.25, ease = 'out');
AT 3.35 UPDATE layers SET opacity = 100 WHERE id = 'w_16' WITH (duration = 0.2);
AT 3.65 UPDATE layers SET opacity = 100, y = 319, height = 6  WHERE id = 'b_17' WITH (duration = 0.25, ease = 'out');
AT 3.70 UPDATE layers SET opacity = 100 WHERE id = 'w_17' WITH (duration = 0.2);
AT 4.00 UPDATE layers SET opacity = 100, y = 319, height = 6  WHERE id = 'b_18' WITH (duration = 0.25, ease = 'out');
AT 4.05 UPDATE layers SET opacity = 100 WHERE id = 'w_18' WITH (duration = 0.2);
AT 4.35 UPDATE layers SET opacity = 100, y = 330, height = 16 WHERE id = 'b_19' WITH (duration = 0.25, ease = 'out');
AT 4.40 UPDATE layers SET opacity = 100 WHERE id = 'w_19' WITH (duration = 0.2);
AT 4.70 UPDATE layers SET opacity = 100, y = 352, height = 28 WHERE id = 'b_20' WITH (duration = 0.28, ease = 'out');
AT 4.75 UPDATE layers SET opacity = 100 WHERE id = 'w_20' WITH (duration = 0.2);
-- [4.7 — 9.2 с] ВЕДЕНИЕ КАМЕРЫ ЗА ПОСЛЕДНИМИ БАРАМИ ВПРАВО (x: 320 -> 585, y: 330 -> 265)
AT 4.7 UPDATE camera SET x = 585, y = 265, zoom = 2.08 WITH (duration = 4.5, ease = 'linear');
AT 5.10 UPDATE layers SET opacity = 100, y = 358, height = 16 WHERE id = 'b_21' WITH (duration = 0.28, ease = 'out');
AT 5.15 UPDATE layers SET opacity = 100 WHERE id = 'w_21' WITH (duration = 0.2);
AT 5.55 UPDATE layers SET opacity = 100, y = 342, height = 20 WHERE id = 'b_22' WITH (duration = 0.28, ease = 'out');
AT 5.60 UPDATE layers SET opacity = 100 WHERE id = 'w_22' WITH (duration = 0.2);
AT 6.00 UPDATE layers SET opacity = 100, y = 322, height = 20 WHERE id = 'b_23' WITH (duration = 0.28, ease = 'out');
AT 6.05 UPDATE layers SET opacity = 100 WHERE id = 'w_23' WITH (duration = 0.2);
-- Последние 5 баров консолидации перед выкупом (камера идёт точно за ними)
AT 6.55 UPDATE layers SET opacity = 100, y = 284, height = 6  WHERE id = 'b_24' WITH (duration = 0.28, ease = 'out');
AT 6.60 UPDATE layers SET opacity = 100 WHERE id = 'w_24' WITH (duration = 0.2);
AT 7.05 UPDATE layers SET opacity = 100, y = 284, height = 4  WHERE id = 'b_25' WITH (duration = 0.28, ease = 'out');
AT 7.10 UPDATE layers SET opacity = 100 WHERE id = 'w_25' WITH (duration = 0.2);
AT 7.55 UPDATE layers SET opacity = 100, y = 281, height = 10 WHERE id = 'b_26' WITH (duration = 0.28, ease = 'out');
AT 7.60 UPDATE layers SET opacity = 100 WHERE id = 'w_26' WITH (duration = 0.2);
AT 8.05 UPDATE layers SET opacity = 100, y = 272, height = 8  WHERE id = 'b_27' WITH (duration = 0.28, ease = 'out');
AT 8.10 UPDATE layers SET opacity = 100 WHERE id = 'w_27' WITH (duration = 0.2);
AT 8.55 UPDATE layers SET opacity = 100, y = 273, height = 10 WHERE id = 'b_28' WITH (duration = 0.28, ease = 'out');
AT 8.60 UPDATE layers SET opacity = 100 WHERE id = 'w_28' WITH (duration = 0.2);
-- [9.1 — 11.6 с] КУЛЬМИНАЦИЯ: ИМПУЛЬСНАЯ СВЕЧА ВЫКУПА + ЖЁЛТАЯ ПЛАШКА
AT 9.10 UPDATE layers SET opacity = 100 WHERE id IN ('callout_ring', 'callout_core', 'callout_line', 'callout_pill', 'callout_txt') WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
AT 9.25 UPDATE layers SET opacity = 100, y = 229, height = 98 WHERE id = 'b_29' WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 9.35 UPDATE layers SET opacity = 100 WHERE id = 'w_29' WITH (duration = 0.65, ease = 'out');
AT 9.85 UPDATE layers SET opacity = 100 WHERE id IN ('price_line', 'price_tag', 'p_cur') WITH (duration = 0.3, ease = 'out');
-- Небольшой акцентный довод камеры к вершине свечи и плашке
AT 9.2 UPDATE camera SET x = 560, y = 250, zoom = 2.12 WITH (duration = 1.2, ease = 'inOut');
-- [11.8 — 16.0 с] ПЛАВНЫЙ ВОЗВРАТ НА ОБЩИЙ ПЛАН ТЕРМИНАЛА
AT 11.8 UPDATE camera SET x = 480, y = 270, zoom = 1.0 WITH (duration = 2.0, ease = [0.22, 1, 0.36, 1]);
