-- ============================================================================
-- 📱 CPU RUMBLE · APPLE IPHONE 17 PRO MAX — ЧЕСТНЫЕ ПРОПОРЦИИ IPHONE (LSL STUDIO)
-- Формат: 960x540 (16:9), 60 fps, длительность 13.0 с
-- Корпус iPhone: 390x844 (соотношение 1:2.16, выходит за нижний край кадра как на референсе)
-- Палитра: фон #0B1120 / #372E5C / #5B8FD9, экран #090A0E, карточка #16181F,
--          оранжевый акцент #EA7E22, фиолетовый #7C3AED
-- ============================================================================

UPDATE composition SET width = 960, height = 540, fps = 60, duration = 13.0;

-- Стартовая позиция камеры: верхняя половина iPhone в кадре (как на фото-референсе)
AT 0.0 UPDATE camera SET x = 480, y = 290, zoom = 1.0;

-- ============================================================================
-- 1. ЗАДНИЙ ФОН С ДИАГОНАЛЬНЫМИ ПОЛОСАМИ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity, rotation) VALUES
  ('bg_base',   'rect', 480, 420, 1800, 1400, '#0B1120', 0, 100, 0),
  ('bg_band_1', 'rect', 170, 380, 460,  1400, '#1B2538', 0, 85,  -32),
  ('bg_band_2', 'rect', 540, 420, 420,  1400, '#372E5C', 0, 75,  -32),
  ('bg_band_3', 'rect', 870, 460, 380,  1400, '#5B8FD9', 0, 65,  -32);

-- Плавный дрейф диагональных полос фона
AT 0.0 UPDATE layers SET x = 210 WHERE id = 'bg_band_1' WITH (duration = 13.0, ease = 'inOut');
AT 0.0 UPDATE layers SET x = 510 WHERE id = 'bg_band_2' WITH (duration = 13.0, ease = 'inOut');
AT 0.0 UPDATE layers SET x = 830 WHERE id = 'bg_band_3' WITH (duration = 13.0, ease = 'inOut');

-- ============================================================================
-- 2. КОРПУС IPHONE 17 PRO MAX (390x844) И ЭКРАН (362x816)
-- Верхний край корпуса y = 64, центр y = 486, нижний край y = 908
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Внешняя титановая грань и чёрная рамка
  ('phone_rim',   'rect', 480, 486, 390, 844, '#525E70', 60, 100),
  ('phone_body',  'rect', 480, 486, 382, 836, '#05070B', 56, 100),
  -- Боковые кнопки корпуса
  ('btn_mute',    'rect', 282, 182, 4,   22,  '#334155', 2,  100),
  ('btn_vol_1',   'rect', 282, 226, 4,   38,  '#334155', 2,  100),
  ('btn_vol_2',   'rect', 282, 276, 4,   38,  '#334155', 2,  100),
  ('btn_pwr',     'rect', 678, 250, 4,   58,  '#334155', 2,  100),
  -- Экран смартфона и Dynamic Island
  ('screen_bg',   'rect', 480, 486, 362, 816, '#090A0E', 48, 100),
  ('dyn_island',  'rect', 480, 102, 96,  25,  '#000000', 12, 100),
  ('dyn_cam',     'ellipse', 512, 102, 9, 9,  '#111B2E', 0,  100);

-- Статус-бар iOS (18:53, сеть, Wi-Fi, батарея 89)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('sig_1',    'rect', 582, 106, 2.5, 4,  '#FFFFFF', 1, 100),
  ('sig_2',    'rect', 586, 104, 2.5, 6,  '#FFFFFF', 1, 100),
  ('sig_3',    'rect', 590, 102, 2.5, 8,  '#FFFFFF', 1, 100),
  ('sig_4',    'rect', 594, 100, 2.5, 10, '#64748B', 1, 100),
  ('bat_body', 'rect', 626, 102, 24,  12, '#FFFFFF', 3, 100),
  ('bat_tip',  'rect', 639, 102, 2,   5,  '#94A3B8', 1, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('ios_time', 'text', '18:53', 'Montserrat', 348, 105, 12, '#FFFFFF', 100),
  ('bat_num',  'text', '89',    'Montserrat', 626, 105, 9,  '#090A0E', 100);

-- Кнопки навигации (< и Share) + заголовок экрана CPU Rumble
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('nav_back_bg',  'ellipse', 332, 150, 32, 32, '#1A1C23', 0, 100),
  ('nav_share_bg', 'ellipse', 628, 150, 32, 32, '#1A1C23', 0, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('ico_back',  'path', 331, 150, 8,  14, '#E2E8F0', 100, 'M8 0 L0 7 L8 14 L8 11 L3.2 7 L8 3 Z'),
  ('ico_share', 'path', 628, 149, 12, 16, '#E2E8F0', 100, 'M6 0 L10 4 L8.4 5.4 L7 4 V11 H5 V4 L3.6 5.4 L2 4 Z M0 7 H3.4 V9 H2 V14 H10 V9 H8.6 V7 H12 V16 H0 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('app_title', 'text', 'CPU Rumble', 'Montserrat', 396, 198, 25, '#FFFFFF', 100);

-- ============================================================================
-- 3. КАРТОЧКА РЕЗУЛЬТАТОВ ТЕСТА И ДИНАМИЧЕСКИЕ БАРЫ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('card_main', 'rect', 480, 468, 336, 480, '#16181F', 18, 100),
  ('card_div1', 'rect', 480, 286, 310, 1,   '#262934', 0,  100),
  ('card_div2', 'rect', 480, 568, 310, 1,   '#262934', 0,  100),
  ('home_bar',  'rect', 480, 880, 134, 5,   '#FFFFFF', 2,  80);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('dev_name', 'text', 'Apple iPhone 17 Pro Max', 'Montserrat', 420, 252, 14, '#F8FAFC', 100),
  ('dev_date', 'text', 'Nov 25 2026 18:48',       'Montserrat', 372, 272, 10, '#71717A', 100),
  ('tot_lbl',  'text', 'Общая оценка',            'Montserrat', 376, 318, 13, '#E4E4E7', 100),
  ('tot_val',  'text', '2716',                    'Montserrat', 604, 320, 25, '#EA7E22', 0);

-- Треки (подложки шириной 310 px: x от 325 до 635, центр x = 480)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('trk_1', 'rect', 480, 370, 310, 5, '#272A35', 2.5, 100),
  ('trk_2', 'rect', 480, 416, 310, 5, '#272A35', 2.5, 100),
  ('trk_3', 'rect', 480, 462, 310, 5, '#272A35', 2.5, 100),
  ('trk_4', 'rect', 480, 508, 310, 5, '#272A35', 2.5, 100),
  ('trk_5', 'rect', 480, 554, 310, 5, '#272A35', 2.5, 100);

-- Заполняющиеся полосы (старт от левого края x = 325, width = 2)
-- Целевые ширины (пропорционально баллам относительно 5716 -> 296 px):
--   1) 1919 -> width = 100, центр x = 325 + 50  = 375 (#EA7E22)
--   2) 3011 -> width = 156, центр x = 325 + 78  = 403 (#EA7E22)
--   3) 4478 -> width = 232, центр x = 325 + 116 = 441 (#EA7E22)
--   4) 5716 -> width = 296, центр x = 325 + 148 = 473 (#EA7E22)
--   5) 989  -> width = 52,  центр x = 325 + 26  = 351 (#7C3AED)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bar_1', 'rect', 326, 370, 2, 5, '#EA7E22', 2.5, 0),
  ('bar_2', 'rect', 326, 416, 2, 5, '#EA7E22', 2.5, 0),
  ('bar_3', 'rect', 326, 462, 2, 5, '#EA7E22', 2.5, 0),
  ('bar_4', 'rect', 326, 508, 2, 5, '#EA7E22', 2.5, 0),
  ('bar_5', 'rect', 326, 554, 2, 5, '#7C3AED', 2.5, 0);

-- Подписи строк и числовые показатели справа
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('lbl_1', 'text', '1 поток',           'Montserrat', 352, 354, 12, '#D4D4D8', 100),
  ('val_1', 'text', '1919',              'Montserrat', 620, 354, 12, '#F4F4F5', 0),
  ('lbl_2', 'text', '2 потока',          'Montserrat', 356, 400, 12, '#D4D4D8', 100),
  ('val_2', 'text', '3011',              'Montserrat', 620, 400, 12, '#F4F4F5', 0),
  ('lbl_3', 'text', '4 потока',          'Montserrat', 356, 446, 12, '#D4D4D8', 100),
  ('val_3', 'text', '4478',              'Montserrat', 618, 446, 12, '#F4F4F5', 0),
  ('lbl_4', 'text', 'до 8 потоков',      'Montserrat', 370, 492, 12, '#D4D4D8', 100),
  ('val_4', 'text', '5716',              'Montserrat', 620, 492, 12, '#F4F4F5', 0),
  ('lbl_5', 'text', 'макс. к-во потоков','Montserrat', 392, 538, 12, '#D4D4D8', 100),
  ('val_5', 'text', '989',               'Montserrat', 622, 538, 12, '#F4F4F5', 0),
  -- Полный пояснительный текст в нижней части карточки
  ('foot_1','text', 'Оценка представляет собой взвешенное\nгеометрическое среднее, отдающее\nпредпочтение результатам с 1, 2 и 4 потоками\nЦП. Четыре из пяти подтестов используют 2\nи более потока для полной нагрузки ядер.', 'Montserrat', 478, 608, 11, '#A1A1AA', 100);

-- ============================================================================
-- 4. ТАЙМЛАЙН ЗАПОЛНЕНИЯ БАРОВ И ПАНОРАМИРОВАНИЯ КАМЕРЫ [0.0 — 13.0 с]
-- ============================================================================

-- Мягкий наезд камеры на шкалы результатов [0.8 — 6.8 с]
AT 0.8 UPDATE camera SET x = 480, y = 365, zoom = 1.18 WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);

-- Появление общей оценки 2716
AT 1.0 UPDATE layers SET opacity = 100, scale = 108 WHERE id = 'tot_val' WITH (duration = 0.4, ease = 'out');
AT 1.4 UPDATE layers SET scale = 100 WHERE id = 'tot_val' WITH (duration = 0.25);

-- Каскадное заполнение 5 баров слева направо:
-- 1) 1 поток -> 1919
AT 1.6 UPDATE layers SET opacity = 100 WHERE id = 'bar_1' WITH (duration = 0.15);
AT 1.6 UPDATE layers SET width = 100, x = 375 WHERE id = 'bar_1' WITH (duration = 0.95, ease = [0.22, 1, 0.36, 1]);
AT 2.2 UPDATE layers SET opacity = 100 WHERE id = 'val_1' WITH (duration = 0.3, ease = 'out');

-- 2) 2 потока -> 3011
AT 2.4 UPDATE layers SET opacity = 100 WHERE id = 'bar_2' WITH (duration = 0.15);
AT 2.4 UPDATE layers SET width = 156, x = 403 WHERE id = 'bar_2' WITH (duration = 1.05, ease = [0.22, 1, 0.36, 1]);
AT 3.1 UPDATE layers SET opacity = 100 WHERE id = 'val_2' WITH (duration = 0.3, ease = 'out');

-- 3) 4 потока -> 4478
AT 3.3 UPDATE layers SET opacity = 100 WHERE id = 'bar_3' WITH (duration = 0.15);
AT 3.3 UPDATE layers SET width = 232, x = 441 WHERE id = 'bar_3' WITH (duration = 1.15, ease = [0.22, 1, 0.36, 1]);
AT 4.1 UPDATE layers SET opacity = 100 WHERE id = 'val_3' WITH (duration = 0.3, ease = 'out');

-- 4) до 8 потоков -> 5716
AT 4.3 UPDATE layers SET opacity = 100 WHERE id = 'bar_4' WITH (duration = 0.15);
AT 4.3 UPDATE layers SET width = 296, x = 473 WHERE id = 'bar_4' WITH (duration = 1.25, ease = [0.22, 1, 0.36, 1]);
AT 5.2 UPDATE layers SET opacity = 100 WHERE id = 'val_4' WITH (duration = 0.3, ease = 'out');

-- 5) макс. к-во потоков -> 989 (фиолетовый акцентный бар)
AT 5.4 UPDATE layers SET opacity = 100 WHERE id = 'bar_5' WITH (duration = 0.15);
AT 5.4 UPDATE layers SET width = 52, x = 351 WHERE id = 'bar_5' WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 6.0 UPDATE layers SET opacity = 100 WHERE id = 'val_5' WITH (duration = 0.3, ease = 'out');
-- Плавный проезд камеры вниз по экрану телефона к описанию и отъезд на общий план [7.2 — 11.2 с]
AT 7.2 UPDATE camera SET x = 480, y = 460, zoom = 1.08 WITH (duration = 1.8, ease = 'inOut');
AT 9.4 UPDATE camera SET x = 480, y = 486, zoom = 0.62 WITH (duration = 2.0, ease = [0.22, 1, 0.36, 1]);
