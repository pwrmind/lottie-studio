-- ============================================================================
-- 📊 BENCHMARK COMPARISON — HY-MT3 VS LLM MODELS (LSL STUDIO)
-- Формат: 960x540 (16:9), 60 fps, длительность 18.0 с
-- 3 группы столбцов (FLORES-200 & WMT26, WildMTBench-202611, IFMTBench)
-- Палитра: фон #F7F5F0, карточка #FFFFFF, Hy-MT3 #1155CC / #4A86E8 / #8CB6F2,
--          Qwen-Max #4B5563, Kimi #737B84, DeepSeek #A1A8B3, Index #B8A2E3,
--          Qwen3.6 #C2A36B, Gemma4 #7CB377, Qwen-Flash #D188B6, MS #EAB8CE
-- ============================================================================

UPDATE composition SET width = 960, height = 540, fps = 60, duration = 18.0;

-- Стартовая позиция камеры: полный общий план
AT 0.0 UPDATE camera SET x = 480, y = 270, zoom = 1.0;

-- ============================================================================
-- 1. СВЕТЛЫЙ ФОН, КАРТОЧКА, ЛЕГЕНДА И КООРДИНАТНАЯ СЕТКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('bg_paper', 'rect', 480, 270, 1400, 900, '#F7F5F0', 0,  100),
  ('card_rim', 'rect', 480, 270, 924,  508, '#E5E0D8', 18, 100),
  ('card_bg',  'rect', 480, 270, 920,  504, '#FFFFFF', 16, 100),
  -- Рамка легенды сверху
  ('leg_rim',  'rect', 504, 62,  844,  68,  '#E2E8F0', 10, 100),
  ('leg_bg',   'rect', 504, 62,  842,  66,  '#F8FAFC', 9,  100),
  -- Три фоновые зоны бенчмарков (y от 122 до 468, высота 346)
  ('zone_1',   'rect', 222, 295, 256,  346, '#EEF5FC', 4,  100),
  ('zone_2',   'rect', 504, 295, 256,  346, '#EDF7EE', 4,  100),
  ('zone_3',   'rect', 786, 295, 256,  346, '#FDF1E8', 4,  100),
  -- Оси Y (x = 84) и X (y = 468)
  ('ax_y',     'rect', 84,  295, 2,    346, '#1E293B', 1,  100),
  ('ax_x',     'rect', 504, 468, 842,  2,   '#1E293B', 1,  100),
  -- Горизонтальные линии сетки (шаг 55 px = 5 баллов: 95->138, 90->193, 85->248, 80->303, 75->358, 70->413, 65->468)
  ('gh_95',    'rect', 504, 138, 840,  1,   '#CBD5E1', 0,  55),
  ('gh_90',    'rect', 504, 193, 840,  1,   '#CBD5E1', 0,  55),
  ('gh_85',    'rect', 504, 248, 840,  1,   '#CBD5E1', 0,  55),
  ('gh_80',    'rect', 504, 303, 840,  1,   '#CBD5E1', 0,  55),
  ('gh_75',    'rect', 504, 358, 840,  1,   '#CBD5E1', 0,  55),
  ('gh_70',    'rect', 504, 413, 840,  1,   '#CBD5E1', 0,  55),
  -- Засечки осей
  ('ty_95',    'rect', 80,  138, 6,    2,   '#1E293B', 0,  100),
  ('ty_90',    'rect', 80,  193, 6,    2,   '#1E293B', 0,  100),
  ('ty_85',    'rect', 80,  248, 6,    2,   '#1E293B', 0,  100),
  ('ty_80',    'rect', 80,  303, 6,    2,   '#1E293B', 0,  100),
  ('ty_75',    'rect', 80,  358, 6,    2,   '#1E293B', 0,  100),
  ('ty_70',    'rect', 80,  413, 6,    2,   '#1E293B', 0,  100),
  ('ty_65',    'rect', 80,  468, 6,    2,   '#1E293B', 0,  100),
  ('tx_1',     'rect', 222, 472, 2,    6,   '#1E293B', 0,  100),
  ('tx_2',     'rect', 504, 472, 2,    6,   '#1E293B', 0,  100),
  ('tx_3',     'rect', 786, 472, 2,    6,   '#1E293B', 0,  100);

-- Плашки цветов в легенде (4 колонки × 3 строки)
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('lg_c1',  'rect', 108, 42, 22, 10, '#1155CC', 2, 100),
  ('lg_c2',  'rect', 108, 62, 22, 10, '#4A86E8', 2, 100),
  ('lg_c3',  'rect', 108, 82, 22, 10, '#8CB6F2', 2, 100),
  ('lg_c4',  'rect', 292, 42, 22, 10, '#4B5563', 2, 100),
  ('lg_c5',  'rect', 292, 62, 22, 10, '#737B84', 2, 100),
  ('lg_c6',  'rect', 292, 82, 22, 10, '#A1A8B3', 2, 100),
  ('lg_c7',  'rect', 504, 42, 22, 10, '#C2A36B', 2, 100),
  ('lg_c8',  'rect', 504, 62, 22, 10, '#7CB377', 2, 100),
  ('lg_c9',  'rect', 504, 82, 22, 10, '#B8A2E3', 2, 100),
  ('lg_c10', 'rect', 738, 42, 22, 10, '#D188B6', 2, 100),
  ('lg_c11', 'rect', 738, 62, 22, 10, '#EAB8CE', 2, 100),
  ('lg_gpt1','rect', 731, 82, 6,  2,  '#64748B', 0, 100),
  ('lg_gpt2','rect', 741, 82, 6,  2,  '#64748B', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  -- Тексты легенды
  ('lt_1',  'text', 'Hy-MT3-30B-A3B',         'Montserrat', 178, 45, 11, '#1E293B', 100),
  ('lt_2',  'text', 'Hy-MT3-7B',              'Montserrat', 162, 65, 11, '#1E293B', 100),
  ('lt_3',  'text', 'Hy-MT3-1.8B',            'Montserrat', 168, 85, 11, '#1E293B', 100),
  ('lt_4',  'text', 'Qwen3.8-Max',            'Montserrat', 354, 45, 11, '#1E293B', 100),
  ('lt_5',  'text', 'Kimi-K3.1-Pro',          'Montserrat', 356, 65, 11, '#1E293B', 100),
  ('lt_6',  'text', 'DeepSeek-V4.1-Flash',    'Montserrat', 376, 85, 11, '#1E293B', 100),
  ('lt_7',  'text', 'Qwen3.6-35B-A3B',        'Montserrat', 580, 45, 11, '#1E293B', 100),
  ('lt_8',  'text', 'Gemma4-26B-A4B',         'Montserrat', 578, 65, 11, '#1E293B', 100),
  ('lt_9',  'text', 'Index-Translate-35B-A3B','Montserrat', 602, 85, 11, '#1E293B', 100),
  ('lt_10', 'text', 'Qwen-MT-Flash',          'Montserrat', 806, 45, 11, '#1E293B', 100),
  ('lt_11', 'text', 'Microsoft-Translator',   'Montserrat', 822, 65, 11, '#1E293B', 100),
  ('lt_12', 'text', 'GPT-6.1-Sol (Think)',    'Montserrat', 818, 85, 11, '#1E293B', 100),
  -- Подписи осей
  ('y_lbl', 'text', 'Баллы', 'Montserrat',     44, 295, 14, '#1E293B', 100),
  ('yv_95', 'text', '95',    'JetBrains Mono', 66, 142, 12, '#334155', 100),
  ('yv_90', 'text', '90',    'JetBrains Mono', 66, 197, 12, '#334155', 100),
  ('yv_85', 'text', '85',    'JetBrains Mono', 66, 252, 12, '#334155', 100),
  ('yv_80', 'text', '80',    'JetBrains Mono', 66, 307, 12, '#334155', 100),
  ('yv_75', 'text', '75',    'JetBrains Mono', 66, 362, 12, '#334155', 100),
  ('yv_70', 'text', '70',    'JetBrains Mono', 66, 417, 12, '#334155', 100),
  ('yv_65', 'text', '65',    'JetBrains Mono', 66, 472, 12, '#334155', 100),
  -- Подписи трёх бенчмарков внизу
  ('b1_lbl','text', 'FLORES-200 & WMT26 &\nMandarin↔Minority', 'Montserrat', 222, 496, 13, '#1E293B', 100),
  ('b2_lbl','text', 'WildMTBench-202611',                       'Montserrat', 504, 492, 13, '#1E293B', 100),
  ('b3_lbl','text', 'IFMTBench',                                'Montserrat', 786, 492, 13, '#1E293B', 100);

-- Пунктирные референсные уровни GPT-6.1-Sol (Think) в каждой зоне
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('gpt_z1', 'rect', 222, 170, 232, 1.5, '#64748B', 0, 0),
  ('gpt_z2', 'rect', 504, 165, 232, 1.5, '#64748B', 0, 0),
  ('gpt_z3', 'rect', 786, 210, 232, 1.5, '#64748B', 0, 0);

-- ============================================================================
-- 2. СТОЛБЦЫ ДИАГРАММЫ (СТАРТОВАЯ ВЫСОТА = 2 px ОТ ОСНОВАНИЯ y = 468)
-- Масштаб по Y: 1 балл = 11 px; base_y = 468 (соответствует 65.0)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- ГРУППА 1: FLORES-200 & WMT26 (10 столбцов, x = 123 .. 321, шаг 22 px)
  ('g1_01', 'rect', 123, 467, 19, 2, '#1155CC', 2, 0), -- Hy-MT3-30B-A3B (88.50)
  ('g1_02', 'rect', 145, 467, 19, 2, '#4B5563', 2, 0), -- Qwen3.8-Max (88.0)
  ('g1_03', 'rect', 167, 467, 19, 2, '#4A86E8', 2, 0), -- Hy-MT3-7B (86.12)
  ('g1_04', 'rect', 189, 467, 19, 2, '#737B84', 2, 0), -- Kimi-K3.1-Pro (86.0)
  ('g1_05', 'rect', 211, 467, 19, 2, '#A1A8B3', 2, 0), -- DeepSeek-V4.1-Flash (84.3)
  ('g1_06', 'rect', 233, 467, 19, 2, '#B8A2E3', 2, 0), -- Index-Translate-35B (78.8)
  ('g1_07', 'rect', 255, 467, 19, 2, '#8CB6F2', 2, 0), -- Hy-MT3-1.8B (75.05)
  ('g1_08', 'rect', 277, 467, 19, 2, '#C2A36B', 2, 0), -- Qwen3.6-35B-A3B (71.6)
  ('g1_09', 'rect', 299, 467, 19, 2, '#EAB8CE', 2, 0), -- Microsoft-Translator (71.1)
  ('g1_10', 'rect', 321, 467, 19, 2, '#7CB377', 2, 0), -- Gemma4-26B-A4B (70.8)
  ('g1_11', 'rect', 343, 467, 17, 2, '#D188B6', 2, 0), -- Qwen-MT-Flash (67.1)

  -- ГРУППА 2: WildMTBench-202611 (9 столбцов, x = 416 .. 592, шаг 22 px)
  ('g2_01', 'rect', 416, 467, 19, 2, '#1155CC', 2, 0), -- Hy-MT3-30B-A3B (91.30)
  ('g2_02', 'rect', 438, 467, 19, 2, '#4B5563', 2, 0), -- Qwen3.8-Max (91.0)
  ('g2_03', 'rect', 460, 467, 19, 2, '#737B84', 2, 0), -- Kimi-K3.1-Pro (90.2)
  ('g2_04', 'rect', 482, 467, 19, 2, '#A1A8B3', 2, 0), -- DeepSeek-V4.1-Flash (89.8)
  ('g2_05', 'rect', 504, 467, 19, 2, '#4A86E8', 2, 0), -- Hy-MT3-7B (89.09)
  ('g2_06', 'rect', 526, 467, 19, 2, '#B8A2E3', 2, 0), -- Index-Translate-35B (86.5)
  ('g2_07', 'rect', 548, 467, 19, 2, '#7CB377', 2, 0), -- Gemma4-26B-A4B (85.4)
  ('g2_08', 'rect', 570, 467, 19, 2, '#C2A36B', 2, 0), -- Qwen3.6-35B-A3B (84.6)
  ('g2_09', 'rect', 592, 467, 19, 2, '#8CB6F2', 2, 0), -- Hy-MT3-1.8B (84.45)

  -- ГРУППА 3: IFMTBench (9 столбцов, x = 698 .. 874, шаг 22 px)
  ('g3_01', 'rect', 698, 467, 19, 2, '#1155CC', 2, 0), -- Hy-MT3-30B-A3B (86.66)
  ('g3_02', 'rect', 720, 467, 19, 2, '#4B5563', 2, 0), -- Qwen3.8-Max (86.4)
  ('g3_03', 'rect', 742, 467, 19, 2, '#737B84', 2, 0), -- Kimi-K3.1-Pro (84.2)
  ('g3_04', 'rect', 764, 467, 19, 2, '#4A86E8', 2, 0), -- Hy-MT3-7B (83.66)
  ('g3_05', 'rect', 786, 467, 19, 2, '#A1A8B3', 2, 0), -- DeepSeek-V4.1-Flash (80.7)
  ('g3_06', 'rect', 808, 467, 19, 2, '#7CB377', 2, 0), -- Gemma4-26B-A4B (79.3)
  ('g3_07', 'rect', 830, 467, 19, 2, '#B8A2E3', 2, 0), -- Index-Translate-35B (78.9)
  ('g3_08', 'rect', 852, 467, 19, 2, '#C2A36B', 2, 0), -- Qwen3.6-35B-A3B (74.8)
  ('g3_09', 'rect', 874, 467, 19, 2, '#8CB6F2', 2, 0); -- Hy-MT3-1.8B (68.34)

-- Вертикальные числовые подписи над столбцами Hy-MT3 (rotation = -90)
INSERT INTO layers (id, type, text, font, x, y, size, color, opacity, rotation) VALUES
  ('v1_30b', 'text', '88.50', 'JetBrains Mono', 124, 184, 11, '#1155CC', 0, -90),
  ('v1_7b',  'text', '86.12', 'JetBrains Mono', 168, 210, 11, '#4A86E8', 0, -90),
  ('v1_18b', 'text', '75.05', 'JetBrains Mono', 256, 332, 11, '#5A94E8', 0, -90),

  ('v2_30b', 'text', '91.30', 'JetBrains Mono', 417, 152, 11, '#1155CC', 0, -90),
  ('v2_7b',  'text', '89.09', 'JetBrains Mono', 505, 177, 11, '#4A86E8', 0, -90),
  ('v2_18b', 'text', '84.45', 'JetBrains Mono', 593, 228, 11, '#5A94E8', 0, -90),
('v3_30b', 'text', '86.66', 'JetBrains Mono', 699, 204, 11, '#1155CC', 0, -90),
('v3_7b',  'text', '83.66', 'JetBrains Mono', 765, 237, 11, '#4A86E8', 0, -90),
('v3_18b', 'text', '68.34', 'JetBrains Mono', 875, 405, 11, '#5A94E8', 0, -90);
-- ============================================================================
-- 3. ТАЙМЛАЙН РОСТА СТОЛБЦОВ И ПЛАВНОГО СОПРОВОЖДЕНИЯ КАМЕРОЙ [0.0 — 18.0 с]
-- ============================================================================
-- [0.4 — 1.8 с] Проявление референсных линий GPT-6.1-Sol (Think)
AT 0.4 UPDATE layers SET opacity = 100 WHERE id IN ('gpt_z1', 'gpt_z2', 'gpt_z3') WITH (duration = 0.5, ease = 'out');
-- [1.6 — 6.0 с] НАЕЗД НА ГРУППУ 1 (FLORES-200 & WMT26) И РОСТ 11 СТОЛБЦОВ
AT 1.6 UPDATE camera SET x = 235, y = 310, zoom = 1.42 WITH (duration = 1.1, ease = [0.22, 1, 0.36, 1]);
AT 2.10 UPDATE layers SET opacity = 100, y = 338.5, height = 259 WHERE id = 'g1_01' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.22 UPDATE layers SET opacity = 100, y = 341.5, height = 253 WHERE id = 'g1_02' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.34 UPDATE layers SET opacity = 100, y = 352.0, height = 232 WHERE id = 'g1_03' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.46 UPDATE layers SET opacity = 100, y = 352.5, height = 231 WHERE id = 'g1_04' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.58 UPDATE layers SET opacity = 100, y = 362.0, height = 212 WHERE id = 'g1_05' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.70 UPDATE layers SET opacity = 100, y = 392.0, height = 152 WHERE id = 'g1_06' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.82 UPDATE layers SET opacity = 100, y = 412.5, height = 111 WHERE id = 'g1_07' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 2.94 UPDATE layers SET opacity = 100, y = 431.5, height = 73  WHERE id = 'g1_08' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 3.06 UPDATE layers SET opacity = 100, y = 434.5, height = 67  WHERE id = 'g1_09' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 3.18 UPDATE layers SET opacity = 100, y = 436.0, height = 64  WHERE id = 'g1_10' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 3.30 UPDATE layers SET opacity = 100, y = 456.5, height = 23  WHERE id = 'g1_11' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 3.5 UPDATE layers SET opacity = 100 WHERE id IN ('v1_30b', 'v1_7b', 'v1_18b') WITH (duration = 0.35, ease = 'out');
-- [5.8 — 10.2 с] ПЕРЕЕЗД КАМЕРЫ НА ГРУППУ 2 (WildMTBench-202611) И РОСТ 9 СТОЛБЦОВ
AT 5.8 UPDATE camera SET x = 504, y = 300, zoom = 1.45 WITH (duration = 1.1, ease = 'inOut');
AT 6.40 UPDATE layers SET opacity = 100, y = 323.5, height = 289 WHERE id = 'g2_01' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 6.52 UPDATE layers SET opacity = 100, y = 325.0, height = 286 WHERE id = 'g2_02' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 6.64 UPDATE layers SET opacity = 100, y = 329.5, height = 277 WHERE id = 'g2_03' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 6.76 UPDATE layers SET opacity = 100, y = 331.5, height = 273 WHERE id = 'g2_04' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 6.88 UPDATE layers SET opacity = 100, y = 335.5, height = 265 WHERE id = 'g2_05' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 7.00 UPDATE layers SET opacity = 100, y = 349.5, height = 237 WHERE id = 'g2_06' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 7.12 UPDATE layers SET opacity = 100, y = 356.0, height = 224 WHERE id = 'g2_07' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 7.24 UPDATE layers SET opacity = 100, y = 360.0, height = 216 WHERE id = 'g2_08' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 7.36 UPDATE layers SET opacity = 100, y = 361.0, height = 214 WHERE id = 'g2_09' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 7.6 UPDATE layers SET opacity = 100 WHERE id IN ('v2_30b', 'v2_7b', 'v2_18b') WITH (duration = 0.35, ease = 'out');
-- [10.0 — 14.4 с] ПЕРЕЕЗД КАМЕРЫ НА ГРУППУ 3 (IFMTBench) И РОСТ 9 СТОЛБЦОВ
AT 10.0 UPDATE camera SET x = 775, y = 315, zoom = 1.45 WITH (duration = 1.1, ease = 'inOut');
AT 10.60 UPDATE layers SET opacity = 100, y = 349.0, height = 238 WHERE id = 'g3_01' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 10.72 UPDATE layers SET opacity = 100, y = 350.5, height = 235 WHERE id = 'g3_02' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 10.84 UPDATE layers SET opacity = 100, y = 362.5, height = 211 WHERE id = 'g3_03' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 10.96 UPDATE layers SET opacity = 100, y = 365.5, height = 205 WHERE id = 'g3_04' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.08 UPDATE layers SET opacity = 100, y = 381.5, height = 173 WHERE id = 'g3_05' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.20 UPDATE layers SET opacity = 100, y = 389.5, height = 157 WHERE id = 'g3_06' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.32 UPDATE layers SET opacity = 100, y = 391.5, height = 153 WHERE id = 'g3_07' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.44 UPDATE layers SET opacity = 100, y = 414.0, height = 108 WHERE id = 'g3_08' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.56 UPDATE layers SET opacity = 100, y = 449.5, height = 37  WHERE id = 'g3_09' WITH (duration = 0.55, ease = [0.22, 1, 0.36, 1]);
AT 11.8 UPDATE layers SET opacity = 100 WHERE id IN ('v3_30b', 'v3_7b', 'v3_18b') WITH (duration = 0.35, ease = 'out');
-- [14.2 — 18.0 с] ПЛАВНЫЙ ВОЗВРАТ НА ОБЩИЙ ПЛАН ДИАГРАММЫ
AT 14.2 UPDATE camera SET x = 480, y = 270, zoom = 1.0 WITH (duration = 1.8, ease = [0.22, 1, 0.36, 1]);
