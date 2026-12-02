-- ============================================================================
-- 🧠 КАРТА 6 ЭМОЦИЙ — 7 СЦЕН РАЗБОРА (LIGHT EDITORIAL EDITION)
-- Формат: 540x960 (9:16), 60 fps, длительность 28.0 с
-- 7 сцен на холсте (шаг 700 px по X): Обложка + 6 эмоций (Тревога, Гнев,
-- Грусть, Вина, Стыд, Страх), плавные перелёты камеры
-- Палитра: фон #F7F5F0, карточка #FFFFFF, Тревога #D97706, Гнев #DC2626,
--          Грусть #2563EB, Вина #059669, Стыд #7C3AED, Страх #0D9488
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 28.0;

-- Стартовая позиция камеры (Сцена 1: Обложка)
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 0. ОБЩИЙ СВЕТЛЫЙ ХОЛСТ И ФИКСИРОВАННЫЙ HUD
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
  ('world_bg',   'rect', false, 2370, 480, 5200, 1200, '#F7F5F0', 0,  100),
  ('hud_pill',   'rect', true,  270,  62,  290,  34,   '#FFFFFF', 17, 95),
  ('prog_track', 'rect', true,  270,  922, 440,  6,    '#E5E0D8', 3,  100),
  ('prog_bar',   'rect', true,  50,   922, 1,    6,    '#1C1B19', 3,  100);

INSERT INTO layers (id, type, fixed, text, font, x, y, size, color, opacity) VALUES
  ('hud_step', 'text', true, 'КАРТА ЭМОЦИЙ · 6 СОСТОЯНИЙ', 'JetBrains Mono', 270, 66, 12, '#1C1B19', 100);

AT 0.0 UPDATE layers SET width = 440, x = 270 WHERE id = 'prog_bar' WITH (duration = 28.0, ease = 'linear');

-- ============================================================================
-- 1. СЦЕНА 1 (x = 270): ОБЛОЖКА — 6 БАЗОВЫХ ЭМОЦИЙ [0.0 — 4.0 с]
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s1_frame', 'rect', 270, 505, 484, 730, '#E5E0D8', 28, 100),
  ('s1_card',  'rect', 270, 505, 480, 726, '#FFFFFF', 26, 100),
  ('s1_badge', 'rect', 270, 200, 210, 34,  '#F1F5F9', 17, 0),
  -- Сетка 2x3 из 6 эмоций
  ('s1_b1',    'rect', 160, 465, 198, 92,  '#FFFBEB', 18, 0),
  ('s1_b2',    'rect', 380, 465, 198, 92,  '#FEF2F2', 18, 0),
  ('s1_b3',    'rect', 160, 575, 198, 92,  '#EFF6FF', 18, 0),
  ('s1_b4',    'rect', 380, 575, 198, 92,  '#ECFDF5', 18, 0),
  ('s1_b5',    'rect', 160, 685, 198, 92,  '#F5F3FF', 18, 0),
  ('s1_b6',    'rect', 380, 685, 198, 92,  '#F0FDFA', 18, 0);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('s1_tag',   'text', 'ШПАРГАЛКА ПСИХОЛОГА',               'JetBrains Mono', 270, 204, 12, '#475569', 0),
  ('s1_title', 'text', '6 эмоций:\nот реакции к опоре',      'Montserrat',     270, 290, 31, '#1C1B19', 0),
  ('s1_sub',   'text', 'Что стоит за чувством и как себе помочь', 'Montserrat', 270, 372, 15, '#64748B', 0),
  ('s1_t1',    'text', '01 · ТРЕВОГА', 'Montserrat', 160, 469, 15, '#B45309', 0),
  ('s1_t2',    'text', '02 · ГНЕВ',    'Montserrat', 380, 469, 15, '#B91C1C', 0),
  ('s1_t3',    'text', '03 · ГРУСТЬ',  'Montserrat', 160, 579, 15, '#1D4ED8', 0),
  ('s1_t4',    'text', '04 · ВИНА',    'Montserrat', 380, 579, 15, '#047857', 0),
  ('s1_t5',    'text', '05 · СТЫД',    'Montserrat', 160, 689, 15, '#6D28D9', 0),
  ('s1_t6',    'text', '06 · СТРАХ',   'Montserrat', 380, 689, 15, '#0F766E', 0),
  ('s1_foot',  'text', 'Реакция  →  Потребность  →  Действие', 'JetBrains Mono', 270, 796, 13, '#64748B', 0);

-- Анимация Сцены 1
AT 0.2 UPDATE layers SET opacity = 100 WHERE id IN ('s1_badge', 's1_tag') WITH (duration = 0.35, ease = 'out');
AT 0.4 UPDATE layers SET opacity = 100 WHERE id IN ('s1_title', 's1_sub') WITH (duration = 0.4, ease = 'out');
AT 0.8 UPDATE layers SET opacity = 100 WHERE id IN ('s1_b1', 's1_t1', 's1_b2', 's1_t2') WITH (duration = 0.3, ease = 'out');
AT 1.1 UPDATE layers SET opacity = 100 WHERE id IN ('s1_b3', 's1_t3', 's1_b4', 's1_t4') WITH (duration = 0.3, ease = 'out');
AT 1.4 UPDATE layers SET opacity = 100 WHERE id IN ('s1_b5', 's1_t5', 's1_b6', 's1_t6', 's1_foot') WITH (duration = 0.3, ease = 'out');

-- ============================================================================
-- 2. СЦЕНА 2 (x = 970): ЭМОЦИЯ 1/6 — ТРЕВОГА (#D97706) [4.0 — 8.0 с]
-- ============================================================================
AT 3.4 UPDATE camera SET x = 970, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 3.8 UPDATE layers SET text = '01 / 06 · ТРЕВОГА', color = '#D97706' WHERE id = 'hud_step';
AT 3.8 UPDATE layers SET color = '#D97706' WHERE id = 'prog_bar';

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s2_frame', 'rect', 970, 505, 484, 730, '#E5E0D8', 28, 100),
  ('s2_card',  'rect', 970, 505, 480, 726, '#FFFFFF', 26, 100),
  ('s2_hdr',   'rect', 970, 224, 424, 108, '#FFFBEB', 20, 100),
  -- 3 карточки цепочки
  ('s2_c1',    'rect', 970, 396, 424, 126, '#F8FAFC', 18, 0),
  ('s2_c2',    'rect', 970, 558, 424, 126, '#F8FAFC', 18, 0),
  ('s2_c3',    'rect', 970, 728, 424, 142, '#FEF3C7', 20, 0);

-- Векторные стрелки связи вниз
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s2_a1', 'path', 970, 477, 16, 14, '#D97706', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
  ('s2_a2', 'path', 970, 639, 16, 14, '#D97706', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('s2_elbl', 'text', 'ЭМОЦИЯ 01',                       'JetBrains Mono', 970, 198, 12, '#B45309', 100),
  ('s2_name', 'text', 'ТРЕВОГА',                         'Montserrat',     970, 238, 32, '#D97706', 100),
  ('s2_k1',   'text', 'РЕАКЦИЯ',                         'JetBrains Mono', 970, 362, 12, '#64748B', 0),
  ('s2_v1',   'text', 'Избегание\n(прокрастинация)',     'Montserrat',     970, 408, 20, '#1E293B', 0),
  ('s2_k2',   'text', 'ПОТРЕБНОСТЬ',                     'JetBrains Mono', 970, 524, 12, '#64748B', 0),
  ('s2_v2',   'text', 'Безопасность',                    'Montserrat',     970, 568, 22, '#1E293B', 0),
  ('s2_k3',   'text', 'ЧТО ПОМОЖЕТ',                     'JetBrains Mono', 970, 688, 12, '#B45309', 0),
  ('s2_v3',   'text', 'Фокус на\n«здесь и сейчас»',      'Montserrat',     970, 738, 22, '#92400E', 0);

AT 4.3 UPDATE layers SET opacity = 100 WHERE id IN ('s2_c1', 's2_k1', 's2_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 4.9 UPDATE layers SET opacity = 100 WHERE id IN ('s2_a1', 's2_c2', 's2_k2', 's2_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 5.5 UPDATE layers SET opacity = 100 WHERE id IN ('s2_a2', 's2_c3', 's2_k3', 's2_v3') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);

-- ============================================================================
-- 3. СЦЕНА 3 (x = 1670): ЭМОЦИЯ 2/6 — ГНЕВ (#DC2626) [8.0 — 12.0 с]
-- ============================================================================
AT 7.4 UPDATE camera SET x = 1670, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 7.8 UPDATE layers SET text = '02 / 06 · ГНЕВ', color = '#DC2626' WHERE id = 'hud_step';
AT 7.8 UPDATE layers SET color = '#DC2626' WHERE id = 'prog_bar';

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_frame', 'rect', 1670, 505, 484, 730, '#E5E0D8', 28, 100),
  ('s3_card',  'rect', 1670, 505, 480, 726, '#FFFFFF', 26, 100),
  ('s3_hdr',   'rect', 1670, 224, 424, 108, '#FEF2F2', 20, 100),
  ('s3_c1',    'rect', 1670, 396, 424, 126, '#F8FAFC', 18, 0),
  ('s3_c2',    'rect', 1670, 558, 424, 126, '#F8FAFC', 18, 0),
  ('s3_c3',    'rect', 1670, 728, 424, 142, '#FEE2E2', 20, 0);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s3_a1', 'path', 1670, 477, 16, 14, '#DC2626', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
  ('s3_a2', 'path', 1670, 639, 16, 14, '#DC2626', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('s3_elbl', 'text', 'ЭМОЦИЯ 02',       'JetBrains Mono', 1670, 198, 12, '#B91C1C', 100),
  ('s3_name', 'text', 'ГНЕВ',            'Montserrat',     1670, 238, 32, '#DC2626', 100),
  ('s3_k1',   'text', 'РЕАКЦИЯ',         'JetBrains Mono', 1670, 362, 12, '#64748B', 0),
  ('s3_v1',   'text', 'Нападение',       'Montserrat',     1670, 408, 22, '#1E293B', 0),
  ('s3_k2',   'text', 'ПОТРЕБНОСТЬ',     'JetBrains Mono', 1670, 524, 12, '#64748B', 0),
  ('s3_v2',   'text', 'Защита границ',   'Montserrat',     1670, 568, 22, '#1E293B', 0),
  ('s3_k3',   'text', 'ЧТО ПОМОЖЕТ',     'JetBrains Mono', 1670, 688, 12, '#B91C1C', 0),
  ('s3_v3',   'text', 'Говорить прямо',  'Montserrat',     1670, 738, 23, '#991B1B', 0);

AT 8.3 UPDATE layers SET opacity = 100 WHERE id IN ('s3_c1', 's3_k1', 's3_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 8.9 UPDATE layers SET opacity = 100 WHERE id IN ('s3_a1', 's3_c2', 's3_k2', 's3_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 9.5 UPDATE layers SET opacity = 100 WHERE id IN ('s3_a2', 's3_c3', 's3_k3', 's3_v3') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);

-- ============================================================================
-- 4. СЦЕНА 4 (x = 2370): ЭМОЦИЯ 3/6 — ГРУСТЬ (#2563EB) [12.0 — 16.0 с]
-- ============================================================================
AT 11.4 UPDATE camera SET x = 2370, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 11.8 UPDATE layers SET text = '03 / 06 · ГРУСТЬ', color = '#2563EB' WHERE id = 'hud_step';
AT 11.8 UPDATE layers SET color = '#2563EB' WHERE id = 'prog_bar';

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s4_frame', 'rect', 2370, 505, 484, 730, '#E5E0D8', 28, 100),
  ('s4_card',  'rect', 2370, 505, 480, 726, '#FFFFFF', 26, 100),
  ('s4_hdr',   'rect', 2370, 224, 424, 108, '#EFF6FF', 20, 100),
  ('s4_c1',    'rect', 2370, 396, 424, 126, '#F8FAFC', 18, 0),
  ('s4_c2',    'rect', 2370, 558, 424, 126, '#F8FAFC', 18, 0),
  ('s4_c3',    'rect', 2370, 728, 424, 142, '#DBEAFE', 20, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s4_a1', 'path', 2370, 477, 16, 14, '#2563EB', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
('s4_a2', 'path', 2370, 639, 16, 14, '#2563EB', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s4_elbl', 'text', 'ЭМОЦИЯ 03',          'JetBrains Mono', 2370, 198, 12, '#1D4ED8', 100),
('s4_name', 'text', 'ГРУСТЬ',             'Montserrat',     2370, 238, 32, '#2563EB', 100),
('s4_k1',   'text', 'РЕАКЦИЯ',            'JetBrains Mono', 2370, 362, 12, '#64748B', 0),
('s4_v1',   'text', 'Уйти в себя',        'Montserrat',     2370, 408, 22, '#1E293B', 0),
('s4_k2',   'text', 'ПОТРЕБНОСТЬ',        'JetBrains Mono', 2370, 524, 12, '#64748B', 0),
('s4_v2',   'text', 'Утешение',           'Montserrat',     2370, 568, 22, '#1E293B', 0),
('s4_k3',   'text', 'ЧТО ПОМОЖЕТ',        'JetBrains Mono', 2370, 688, 12, '#1D4ED8', 0),
('s4_v3',   'text', 'Поддержка близких',  'Montserrat',     2370, 738, 23, '#1E3A8A', 0);
AT 12.3 UPDATE layers SET opacity = 100 WHERE id IN ('s4_c1', 's4_k1', 's4_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 12.9 UPDATE layers SET opacity = 100 WHERE id IN ('s4_a1', 's4_c2', 's4_k2', 's4_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 13.5 UPDATE layers SET opacity = 100 WHERE id IN ('s4_a2', 's4_c3', 's4_k3', 's4_v3') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);
-- ============================================================================
-- 5. СЦЕНА 5 (x = 3070): ЭМОЦИЯ 4/6 — ВИНА (#059669) [16.0 — 20.0 с]
-- ============================================================================
AT 15.4 UPDATE camera SET x = 3070, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 15.8 UPDATE layers SET text = '04 / 06 · ВИНА', color = '#059669' WHERE id = 'hud_step';
AT 15.8 UPDATE layers SET color = '#059669' WHERE id = 'prog_bar';
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('s5_frame', 'rect', 3070, 505, 484, 730, '#E5E0D8', 28, 100),
('s5_card',  'rect', 3070, 505, 480, 726, '#FFFFFF', 26, 100),
('s5_hdr',   'rect', 3070, 224, 424, 108, '#ECFDF5', 20, 100),
('s5_c1',    'rect', 3070, 396, 424, 126, '#F8FAFC', 18, 0),
('s5_c2',    'rect', 3070, 558, 424, 126, '#F8FAFC', 18, 0),
-- Два варианта в «Что поможет» (как двойная ячейка на референсе)
('s5_c3a',   'rect', 2960, 728, 204, 142, '#D1FAE5', 18, 0),
('s5_c3b',   'rect', 3180, 728, 204, 142, '#D1FAE5', 18, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s5_a1', 'path', 3070, 477, 16, 14, '#059669', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
('s5_a2', 'path', 3070, 639, 16, 14, '#059669', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s5_elbl', 'text', 'ЭМОЦИЯ 04',                          'JetBrains Mono', 3070, 198, 12, '#047857', 100),
('s5_name', 'text', 'ВИНА',                               'Montserrat',     3070, 238, 32, '#059669', 100),
('s5_k1',   'text', 'РЕАКЦИЯ',                            'JetBrains Mono', 3070, 362, 12, '#64748B', 0),
('s5_v1',   'text', 'Критика,\nнавязчивые мысли',         'Montserrat',     3070, 408, 20, '#1E293B', 0),
('s5_k2',   'text', 'ПОТРЕБНОСТЬ',                        'JetBrains Mono', 3070, 524, 12, '#64748B', 0),
('s5_v2',   'text', 'Исправить ошибку',                   'Montserrat',     3070, 568, 22, '#1E293B', 0),
('s5_k3a',  'text', 'ВАРИАНТ 1',                          'JetBrains Mono', 2960, 688, 11, '#047857', 0),
('s5_v3a',  'text', 'Вернуть\nответственность',           'Montserrat',     2960, 738, 17, '#065F46', 0),
('s5_k3b',  'text', 'ВАРИАНТ 2',                          'JetBrains Mono', 3180, 688, 11, '#047857', 0),
('s5_v3b',  'text', 'Извиниться',                         'Montserrat',     3180, 738, 18, '#065F46', 0);
AT 16.3 UPDATE layers SET opacity = 100 WHERE id IN ('s5_c1', 's5_k1', 's5_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 16.9 UPDATE layers SET opacity = 100 WHERE id IN ('s5_a1', 's5_c2', 's5_k2', 's5_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 17.5 UPDATE layers SET opacity = 100 WHERE id IN ('s5_a2', 's5_c3a', 's5_k3a', 's5_v3a', 's5_c3b', 's5_k3b', 's5_v3b') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);
-- ============================================================================
-- 6. СЦЕНА 6 (x = 3770): ЭМОЦИЯ 5/6 — СТЫД (#7C3AED) [20.0 — 24.0 с]
-- ============================================================================
AT 19.4 UPDATE camera SET x = 3770, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 19.8 UPDATE layers SET text = '05 / 06 · СТЫД', color = '#7C3AED' WHERE id = 'hud_step';
AT 19.8 UPDATE layers SET color = '#7C3AED' WHERE id = 'prog_bar';
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('s6_frame', 'rect', 3770, 505, 484, 730, '#E5E0D8', 28, 100),
('s6_card',  'rect', 3770, 505, 480, 726, '#FFFFFF', 26, 100),
('s6_hdr',   'rect', 3770, 224, 424, 108, '#F5F3FF', 20, 100),
('s6_c1',    'rect', 3770, 396, 424, 126, '#F8FAFC', 18, 0),
('s6_c2',    'rect', 3770, 558, 424, 126, '#F8FAFC', 18, 0),
('s6_c3',    'rect', 3770, 728, 424, 142, '#EDE9FE', 20, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s6_a1', 'path', 3770, 477, 16, 14, '#7C3AED', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
('s6_a2', 'path', 3770, 639, 16, 14, '#7C3AED', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s6_elbl', 'text', 'ЭМОЦИЯ 05',        'JetBrains Mono', 3770, 198, 12, '#6D28D9', 100),
('s6_name', 'text', 'СТЫД',             'Montserrat',     3770, 238, 32, '#7C3AED', 100),
('s6_k1',   'text', 'РЕАКЦИЯ',          'JetBrains Mono', 3770, 362, 12, '#64748B', 0),
('s6_v1',   'text', 'Спрятаться',       'Montserrat',     3770, 408, 22, '#1E293B', 0),
('s6_k2',   'text', 'ПОТРЕБНОСТЬ',      'JetBrains Mono', 3770, 524, 12, '#64748B', 0),
('s6_v2',   'text', 'Принятие',         'Montserrat',     3770, 568, 22, '#1E293B', 0),
('s6_k3',   'text', 'ЧТО ПОМОЖЕТ',      'JetBrains Mono', 3770, 688, 12, '#6D28D9', 0),
('s6_v3',   'text', 'Озвучить чувства', 'Montserrat',     3770, 738, 23, '#4C1D95', 0);
AT 20.3 UPDATE layers SET opacity = 100 WHERE id IN ('s6_c1', 's6_k1', 's6_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 20.9 UPDATE layers SET opacity = 100 WHERE id IN ('s6_a1', 's6_c2', 's6_k2', 's6_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 21.5 UPDATE layers SET opacity = 100 WHERE id IN ('s6_a2', 's6_c3', 's6_k3', 's6_v3') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);
-- ============================================================================
-- 7. СЦЕНА 7 (x = 4470): ЭМОЦИЯ 6/6 — СТРАХ (#0D9488) [24.0 — 28.0 с]
-- ============================================================================
AT 23.4 UPDATE camera SET x = 4470, y = 480, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
AT 23.8 UPDATE layers SET text = '06 / 06 · СТРАХ', color = '#0D9488' WHERE id = 'hud_step';
AT 23.8 UPDATE layers SET color = '#0D9488' WHERE id = 'prog_bar';
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
('s7_frame', 'rect', 4470, 505, 484, 730, '#E5E0D8', 28, 100),
('s7_card',  'rect', 4470, 505, 480, 726, '#FFFFFF', 26, 100),
('s7_hdr',   'rect', 4470, 224, 424, 108, '#F0FDFA', 20, 100),
('s7_c1',    'rect', 4470, 396, 424, 126, '#F8FAFC', 18, 0),
('s7_c2',    'rect', 4470, 558, 424, 126, '#F8FAFC', 18, 0),
('s7_c3',    'rect', 4470, 728, 424, 142, '#CCFBF1', 20, 0);
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
('s7_a1', 'path', 4470, 477, 16, 14, '#0D9488', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z'),
('s7_a2', 'path', 4470, 639, 16, 14, '#0D9488', 0, 'M6 0 H10 V8 H16 L8 14 L0 8 H6 Z');
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
('s7_elbl', 'text', 'ЭМОЦИЯ 06',                    'JetBrains Mono', 4470, 198, 12, '#0F766E', 100),
('s7_name', 'text', 'СТРАХ',                        'Montserrat',     4470, 238, 32, '#0D9488', 100),
('s7_k1',   'text', 'РЕАКЦИЯ',                      'JetBrains Mono', 4470, 362, 12, '#64748B', 0),
('s7_v1',   'text', 'Замирание или бегство',        'Montserrat',     4470, 408, 21, '#1E293B', 0),
('s7_k2',   'text', 'ПОТРЕБНОСТЬ',                  'JetBrains Mono', 4470, 524, 12, '#64748B', 0),
('s7_v2',   'text', 'Опора и предсказуемость',      'Montserrat',     4470, 568, 21, '#1E293B', 0),
('s7_k3',   'text', 'ЧТО ПОМОЖЕТ',                  'JetBrains Mono', 4470, 688, 12, '#0F766E', 0),
('s7_v3',   'text', 'Оценить риск\nи сделать шаг',  'Montserrat',     4470, 738, 21, '#115E59', 0);
AT 24.3 UPDATE layers SET opacity = 100 WHERE id IN ('s7_c1', 's7_k1', 's7_v1') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 24.9 UPDATE layers SET opacity = 100 WHERE id IN ('s7_a1', 's7_c2', 's7_k2', 's7_v2') WITH (duration = 0.4, ease = [0.22, 1, 0.36, 1]);
AT 25.5 UPDATE layers SET opacity = 100 WHERE id IN ('s7_a2', 's7_c3', 's7_k3', 's7_v3') WITH (duration = 0.45, ease = [0.22, 1, 0.36, 1]);
