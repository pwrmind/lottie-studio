-- ============================================================================
-- 🪟 ЭФФЕКТ «ОКНО В МИР» (DOLLY ZOOM / ТРАНСТРАВ + МАСКА ПАНЕЛИ В LSL)
-- Формат: 540x960 (9:16), 60 fps, длительность 12.0 с
-- Суть: Камера наезжает на панель, фон сжимается (scale -> 55), открывая
--       скрытые за рамкой детали мира, а герой остаётся на переднем плане.
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 12.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- СЛОЙ 1: ГЛУБОКИЙ МИР ЗА ОКНОМ (расположен на слоях ниже рамки-маски!)
-- ============================================================================
-- Небо и луна (при наезде камеры фон будет сжиматься, открывая больше неба)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('w_sky',   'rect',    270, 480, 900, 1200, '#0F172A', 0, 100),
  ('w_halo',  'ellipse', 370, 260, 260, 260,  '#38BDF8', 0, 18),
  ('w_moon',  'ellipse', 370, 260, 110, 110,  '#FEF08A', 0, 95);

-- Дальний горизонт (небоскрёбы, которые изначально прячутся за краями окна)
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w_far_1', 'rect', 60,  470, 90,  340, '#1E293B', 4, 100, 100),
  ('w_far_2', 'rect', 150, 440, 100, 400, '#1E293B', 4, 100, 100),
  ('w_far_3', 'rect', 390, 430, 110, 420, '#1E293B', 4, 100, 100),
  ('w_far_4', 'rect', 485, 460, 95,  360, '#1E293B', 4, 100, 100);

-- Средний план (ближние крыши и башня)
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('w_mid_1', 'rect', 110, 540, 130, 320, '#334155', 6, 100, 100),
  ('w_mid_2', 'rect', 430, 520, 140, 360, '#334155', 6, 100, 100);

-- Микро-детали мира (изначально скрыты — появляются по мере «приближения к стеклу»)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('w_star_1', 'ellipse', 140, 250, 8,  8,  '#FFFFFF', 0, 0),
  ('w_star_2', 'ellipse', 210, 220, 10, 10, '#FEF08A', 0, 0),
  ('w_star_3', 'ellipse', 440, 230, 8,  8,  '#FFFFFF', 0, 0),
  ('w_win_1',  'rect',    155, 360, 14, 18, '#FACC15', 2, 0),
  ('w_win_2',  'rect',    180, 395, 14, 18, '#38BDF8', 2, 0),
  ('w_win_3',  'rect',    375, 350, 14, 18, '#FACC15', 2, 0),
  ('w_win_4',  'rect',    405, 385, 14, 18, '#FACC15', 2, 0),
  ('w_win_5',  'rect',    125, 480, 16, 22, '#FDE047', 2, 0),
  ('w_win_6',  'rect',    415, 470, 16, 22, '#38BDF8', 2, 0);

-- Векторный мост / эстакада на фоне и пролетающий дирижабль
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('w_bridge', 'path', 270, 560, 520, 60, '#0B0D12', 0,
   'M0 40 Q130 0 260 40 Q390 0 520 40 L520 60 L0 60 Z'),
  ('w_ship',   'path', 190, 290, 64,  26, '#EF4444', 0,
   'M8 10 Q32 0 56 10 Q64 13 56 16 Q32 26 8 16 Q0 13 8 10 Z');

-- ============================================================================
-- СЛОЙ 2: ПЕРЕДНИЙ ПЛАН — ГЕРОЙ У САМОГО «ОКНА» (почти не уменьшается!)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, scale, opacity) VALUES
  ('hero_cape',  'rect',    270, 625, 230, 90,  '#D32F2F', 44, 100, 100),
  ('hero_neck',  'rect',    270, 578, 44,  40,  '#E5B89B', 10, 100, 100),
  ('hero_ear_l', 'ellipse', 192, 505, 24,  34,  '#E5B89B', 0,  100, 100),
  ('hero_ear_r', 'ellipse', 348, 505, 24,  34,  '#E5B89B', 0,  100, 100),
  ('hero_head',  'rect',    270, 500, 150, 160, '#F6CCB0', 38, 100, 100),
  ('hero_hood',  'rect',    270, 448, 156, 62,  '#FBBF24', 30, 100, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('hero_mask', 'path', 270, 490, 156, 64, '#38BDF8', 100,
   'M0 0 L28 24 L78 32 L128 24 L156 0 L150 58 L106 64 L78 46 L50 64 L6 58 Z'),
  ('hero_nose', 'path', 270, 518, 18,  26, '#D49A7A', 100,
   'M5 0 L18 20 L0 26 L4 20 L11 16 L2 0 Z');

INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('hero_eye_l', 'ellipse', 238, 496, 38, 34, '#FFFFFF', 100),
  ('hero_eye_r', 'ellipse', 302, 496, 38, 34, '#FFFFFF', 100),
  ('hero_pup_l', 'ellipse', 238, 496, 15, 15, '#0B0D12', 100),
  ('hero_pup_r', 'ellipse', 302, 496, 15, 15, '#0B0D12', 100);

INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation, opacity) VALUES
  ('hero_brow_l', 'rect', 238, 472, 34, 8,  '#0B0D12', 4, -4, 100),
  ('hero_brow_r', 'rect', 302, 472, 34, 8,  '#0B0D12', 4,  4, 100),
  ('hero_mouth',  'rect', 270, 554, 38, 8,  '#0B0D12', 4,  0, 100);

-- ============================================================================
-- СЛОЙ 3: СТРАНИЦА КОМИКСА КАК МАСКА-ОКНО (вырез 260x340 в центре экрана!)
-- Всё, что находится за пределами x: 140..400, y: 310..650, скрыто бумагой!
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Верхняя, нижняя, левая и правая части листа вокруг «окна»
  ('mask_top',    'rect', 270, 155, 900, 310, '#F5F1E6', 0, 100),
  ('mask_bottom', 'rect', 270, 805, 900, 310, '#F5F1E6', 0, 100),
  ('mask_left',   'rect', 20,  480, 240, 340, '#F5F1E6', 0, 100),
  ('mask_right',  'rect', 520, 480, 240, 340, '#F5F1E6', 0, 100),
  -- Чёрная тушевая рамка вокруг окна
  ('win_rim_t',   'rect', 270, 306, 268, 8,   '#0B0D12', 0, 100),
  ('win_rim_b',   'rect', 270, 654, 268, 8,   '#0B0D12', 0, 100),
  ('win_rim_l',   'rect', 136, 480, 8,   356, '#0B0D12', 0, 100),
  ('win_rim_r',   'rect', 404, 480, 8,   356, '#0B0D12', 0, 100);

-- Заголовок страницы комикса (остаётся на листе и уходит за край при подходе к окну)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('hdr_bg', 'rect', 270, 180, 268, 44, '#0B0D12', 4, 100);
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('hdr_txt', 'text', 'ПОДОЙДИ БЛИЖЕ К ОКНУ', 'Oswald', 270, 189, 20, '#FACC15', 100);

-- ============================================================================
-- ТАЙМЛАЙН: ТРАНСТРАВ (КАМЕРА НАЕЗЖАЕТ -> МИР СЖИМАЕТСЯ И РАСШИРЯЕТСЯ)
-- ============================================================================

-- [0.0 — 2.0s] Стоим далеко от окна (zoom = 1.0): виден только герой и кусок неба
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- [2.0 — 6.5s] ПОДХОД К ОКНУ (Эффект Dolly Zoom):
-- 1) Камера наезжает на окно в 2.05 раза (рамка окна уходит к самым краям экрана)
AT 2.0 UPDATE camera SET x = 270, y = 480, zoom = 2.05 WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);

-- 2) Задний и средний планы мира СЖИМАЮТСЯ (scale: 100 -> 52..65) и стягиваются к центру!
--    За счёт этого то, что раньше было скрыто за бумагой слева и справа, входит в окно!
AT 2.0 UPDATE layers SET scale = 52, x = 325, y = 370 WHERE id = 'w_moon' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 52, x = 325, y = 370 WHERE id = 'w_halo' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);

AT 2.0 UPDATE layers SET scale = 55, x = 165, y = 490 WHERE id = 'w_far_1' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 55, x = 210, y = 475 WHERE id = 'w_far_2' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 55, x = 330, y = 470 WHERE id = 'w_far_3' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 55, x = 375, y = 485 WHERE id = 'w_far_4' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);

AT 2.0 UPDATE layers SET scale = 68, x = 185, y = 530 WHERE id = 'w_mid_1' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 68, x = 355, y = 520 WHERE id = 'w_mid_2' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);

-- 3) Герой на переднем плане слегка уменьшается (scale = 76), чтобы компенсировать зум 2.05
--    и остаться в комфортном портретном масштабе, пока мир вокруг него «распахивается»!
AT 2.0 UPDATE layers SET scale = 76, y = 595 WHERE id = 'hero_cape'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 560 WHERE id = 'hero_neck'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 210, y = 505 WHERE id = 'hero_ear_l' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 330, y = 505 WHERE id = 'hero_ear_r' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 502 WHERE id = 'hero_head'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 462 WHERE id = 'hero_hood'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 494 WHERE id = 'hero_mask'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 516 WHERE id = 'hero_nose'  WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 246, y = 498 WHERE id IN ('hero_eye_l', 'hero_pup_l') WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 294, y = 498 WHERE id IN ('hero_eye_r', 'hero_pup_r') WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 246, y = 480 WHERE id = 'hero_brow_l' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, x = 294, y = 480 WHERE id = 'hero_brow_r' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);
AT 2.0 UPDATE layers SET scale = 76, y = 542 WHERE id = 'hero_mouth' WITH (duration = 4.5, ease = [0.22, 1, 0.36, 1]);

-- 4) По мере приближения проявляются новые детали мира (мост, огни окон, звёзды, дирижабль)
AT 3.6 UPDATE layers SET opacity = 100, scale = 55 WHERE id = 'w_bridge' WITH (duration = 1.5, ease = 'out');
AT 4.0 UPDATE layers SET opacity = 100, scale = 55 WHERE id LIKE 'w_win_%' WITH (duration = 1.2, ease = 'out');
AT 4.4 UPDATE layers SET opacity = 100, scale = 60 WHERE id LIKE 'w_star_%' WITH (duration = 1.2, ease = 'out');
AT 4.6 UPDATE layers SET opacity = 100, scale = 60, x = 240 WHERE id = 'w_ship' WITH (duration = 3.5, ease = 'linear');
-- [6.5 — 12.0s] Камера зафиксирована у окна — оживают детали города и взгляд героя
AT 6.6 UPDATE layers SET x = 243 WHERE id = 'hero_pup_l' WITH (duration = 0.6, ease = 'inOut', repeat = 2, yoyo = true);
AT 6.6 UPDATE layers SET x = 291 WHERE id = 'hero_pup_r' WITH (duration = 0.6, ease = 'inOut', repeat = 2, yoyo = true);

---
