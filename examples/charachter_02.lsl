-- ============================================================================
-- 🎨 ПЕРСОНАЖ В СТИЛЕ РЕФЕРЕНСОВ (ГЕОМЕТРИЧЕСКИЙ КОНСТРУКТОР + ХАРАКТЕР)
-- Формат: 540x960 (9:16), 60 fps, длительность 16.0 с
-- Архитектура: Плечи -> Уши -> Голова -> Причёска -> Глаза со зрачками -> Нос/Брови/Рот
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 16.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- 1. ФОН И КАРТОЧКА СЦЕНЫ
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bg',      'rect', 270, 480, 540, 960, '#F5F0E6', 0,  100),
  ('card_bg', 'rect', 270, 490, 440, 520, '#EDE6D6', 28, 100);

-- 2. ТЕЛО И ПЛЕЧИ (именно плечи и шея отделяют персонажа от «эмодзи»)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('ch_shoulders', 'rect', 270, 665, 250, 110, '#3B82F6', 50, 100),
  ('ch_collar',    'rect', 270, 625, 76,  34,  '#1D4ED8', 16, 100),
  ('ch_neck',      'rect', 270, 595, 48,  54,  '#E5B89B', 12, 100);

-- 3. УШИ И ГОЛОВА (скруглённый прямоугольник, как на 2-м и 8-м референсах)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('ch_ear_l',  'ellipse', 168, 492, 34,  44,  '#E5B89B', 0,  100),
  ('ch_ear_r',  'ellipse', 372, 492, 34,  44,  '#E5B89B', 0,  100),
  ('ch_head',   'rect',    270, 485, 196, 210, '#F6CCB0', 44, 100),
  ('ch_cheek_l','ellipse', 202, 525, 34,  22,  '#F4978E', 0,  65),
  ('ch_cheek_r','ellipse', 338, 525, 34,  22,  '#F4978E', 0,  65);

-- 4. ПРИЧЁСКА (силуэт сверху + вихры, как на 2-м и 8-м референсах)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('ch_hair_top',  'rect',    270, 382, 206, 68, '#1E293B', 32, 100),
  ('ch_hair_bang', 'rect',    245, 404, 110, 36, '#1E293B', 18, 100),
  ('ch_hair_curl', 'ellipse', 330, 352, 44,  34, '#1E293B', 0,  100);

-- 5. КРУПНЫЕ ГЛАЗА СО ЗРАЧКАМИ (ключевая фишка 2-го референса)
INSERT INTO layers (id, type, x, y, width, height, color, opacity) VALUES
  ('ch_eye_l',   'ellipse', 230, 475, 52, 52, '#FFFFFF', 100),
  ('ch_eye_r',   'ellipse', 310, 475, 52, 52, '#FFFFFF', 100),
  ('ch_pupil_l', 'ellipse', 236, 475, 22, 22, '#0F172A', 100),
  ('ch_pupil_r', 'ellipse', 316, 475, 22, 22, '#0F172A', 100);

-- Веки (окрашены в цвет кожи — позволяют делать прищур и полузакрытый взгляд)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('ch_lid_l', 'rect', 230, 452, 56, 24, '#F6CCB0', 6, 0),
  ('ch_lid_r', 'rect', 310, 452, 56, 24, '#F6CCB0', 6, 0);

-- 6. НОС, БРОВИ И РОТ (графичные акценты)
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('ch_nose', 'path', 270, 496, 18, 28, '#D49A7A', 100, 'M6 0 L18 22 L0 28 L4 22 L12 18 L2 0 Z');

INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation, opacity) VALUES
  ('ch_brow_l', 'rect', 230, 436, 46, 11, '#1E293B', 4, -3, 100),
  ('ch_brow_r', 'rect', 310, 436, 46, 11, '#1E293B', 4,  3, 100),
  ('ch_mouth',  'rect', 270, 544, 42, 9,  '#1E293B', 5,  0, 100);

-- 7. ПОДПИСЬ СОСТОЯНИЯ (HUD)
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity) VALUES
  ('hud_lbl', 'text', true, '01 · НАБЛЮДЕНИЕ', 'Oswald', 'center', 270, 150, 26, '#1E293B', 100);

-- ============================================================================
-- ТАЙМЛАЙН ЭМОЦИЙ (характер через взгляд, брови и пропорции)
-- ============================================================================

-- [0.0 — 3.0s] 01. НАБЛЮДЕНИЕ: перевод взгляда влево -> вправо
AT 0.8 UPDATE layers SET x = 222 WHERE id = 'ch_pupil_l' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 0.8 UPDATE layers SET x = 302 WHERE id = 'ch_pupil_r' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 1.8 UPDATE layers SET x = 238 WHERE id = 'ch_pupil_l' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 1.8 UPDATE layers SET x = 318 WHERE id = 'ch_pupil_r' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);

-- [3.0 — 6.2s] 02. СОМНЕНИЕ / СКЕПСИС (как на 2-м и 8-м референсах)
AT 3.0 UPDATE layers SET text = '02 · СОМНЕНИЕ' WHERE id = 'hud_lbl';
AT 3.0 UPDATE camera SET zoom = 1.12, y = 470 WITH (duration = 0.5, ease = [0.22, 1, 0.36, 1]);
-- Одна бровь вверх, другая нависает на глаз, веки прикрыты
AT 3.0 UPDATE layers SET y = 444, rotation =  8 WHERE id = 'ch_brow_l' WITH (duration = 0.3);
AT 3.0 UPDATE layers SET y = 424, rotation = 12 WHERE id = 'ch_brow_r' WITH (duration = 0.3);
AT 3.0 UPDATE layers SET opacity = 100, y = 456, height = 22 WHERE id = 'ch_lid_l' WITH (duration = 0.25);
AT 3.0 UPDATE layers SET x = 224, y = 472 WHERE id = 'ch_pupil_l' WITH (duration = 0.25);
AT 3.0 UPDATE layers SET x = 304, y = 472 WHERE id = 'ch_pupil_r' WITH (duration = 0.25);
-- Рот сдвигается вбок и слегка кривится
AT 3.0 UPDATE layers SET x = 282, width = 36, height = 8, rotation = -8 WHERE id = 'ch_mouth' WITH (duration = 0.3);

-- [6.2 — 9.5s] 03. ТРЕВОГА / ОЗАДАЧЕННОСТЬ (как на 3-м и 7-м референсах)
AT 6.2 UPDATE layers SET text = '03 · ТРЕВОГА' WHERE id = 'hud_lbl';
AT 6.2 UPDATE layers SET opacity = 0 WHERE id = 'ch_lid_l' WITH (duration = 0.2);
-- Зрачки сжимаются и смотрят вверх-вбок, брови домиком
AT 6.2 UPDATE layers SET width = 15, height = 15, x = 236, y = 468 WHERE id = 'ch_pupil_l' WITH (duration = 0.25);
AT 6.2 UPDATE layers SET width = 15, height = 15, x = 316, y = 468 WHERE id = 'ch_pupil_r' WITH (duration = 0.25);
AT 6.2 UPDATE layers SET y = 432, rotation = -18 WHERE id = 'ch_brow_l' WITH (duration = 0.3);
AT 6.2 UPDATE layers SET y = 432, rotation =  18 WHERE id = 'ch_brow_r' WITH (duration = 0.3);
-- Рот превращается в сжатый овал
AT 6.2 UPDATE layers SET x = 270, width = 26, height = 18, radius = 9, rotation = 0 WHERE id = 'ch_mouth' WITH (duration = 0.3);
-- Лёгкое дрожание зрачков
AT 6.6 UPDATE layers SET x = 226 WHERE id = 'ch_pupil_l' WITH (duration = 0.3, ease = 'inOut', repeat = 3, yoyo = true);
AT 6.6 UPDATE layers SET x = 306 WHERE id = 'ch_pupil_r' WITH (duration = 0.3, ease = 'inOut', repeat = 3, yoyo = true);

-- [9.5 — 12.8s] 04. РАЗДРАЖЕНИЕ (нависшие брови, прищур, плоский рот)
AT 9.5 UPDATE layers SET text = '04 · РАЗДРАЖЕНИЕ' WHERE id = 'hud_lbl';
AT 9.5 UPDATE camera SET zoom = 1.22, y = 475 WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
AT 9.5 UPDATE layers SET width = 22, height = 22, x = 234, y = 478 WHERE id = 'ch_pupil_l' WITH (duration = 0.2);
AT 9.5 UPDATE layers SET width = 22, height = 22, x = 314, y = 478 WHERE id = 'ch_pupil_r' WITH (duration = 0.2);
-- Густые брови ложатся прямо поверх глаз
AT 9.5 UPDATE layers SET x = 236, y = 448, rotation =  20 WHERE id = 'ch_brow_l' WITH (duration = 0.25);
AT 9.5 UPDATE layers SET x = 304, y = 448, rotation = -20 WHERE id = 'ch_brow_r' WITH (duration = 0.25);
AT 9.5 UPDATE layers SET opacity = 100, y = 456, height = 22 WHERE id IN ('ch_lid_l', 'ch_lid_r') WITH (duration = 0.2);
AT 9.5 UPDATE layers SET width = 54, height = 14, radius = 4, y = 546 WHERE id = 'ch_mouth' WITH (duration = 0.25);

-- [12.8 — 16.0s] 05. ТЕПЛО И ОТКРЫТОСТЬ (как на 2-м и 9-м референсах)
AT 12.8 UPDATE layers SET text = '05 · ОТКРЫТОСТЬ' WHERE id = 'hud_lbl';
AT 12.8 UPDATE camera SET zoom = 1.0, y = 480 WITH (duration = 0.7, ease = [0.22, 1, 0.36, 1]);
AT 12.8 UPDATE layers SET opacity = 0 WHERE id IN ('ch_lid_l', 'ch_lid_r') WITH (duration = 0.3);
AT 12.8 UPDATE layers SET x = 230, y = 432, rotation = -8 WHERE id = 'ch_brow_l' WITH (duration = 0.35);
AT 12.8 UPDATE layers SET x = 310, y = 432, rotation =  8 WHERE id = 'ch_brow_r' WITH (duration = 0.35);
AT 12.8 UPDATE layers SET x = 230, y = 475 WHERE id = 'ch_pupil_l' WITH (duration = 0.35);
AT 12.8 UPDATE layers SET x = 310, y = 475 WHERE id = 'ch_pupil_r' WITH (duration = 0.35);
AT 12.8 UPDATE layers SET width = 56, height = 26, radius = 14, y = 544 WHERE id = 'ch_mouth' WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
