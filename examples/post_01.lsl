-- ============================================================================
-- 🏆 КОМИКС «МЕЖДУ ВСТРЕЧАМИ» — ЧЕСТНЫЙ ПОДСЧЁТ ОЧКОВ (6 СЦЕН)
-- Формат: 540x960 (9:16), 60 fps, длительность 26.0 с
-- Стилистика: Поп-арт табло + Герой в маске + Плавное скольжение камеры
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 26.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- СЛОЙ 1: БУМАЖНЫЙ ЛИСТ И ЖУРНАЛЬНАЯ ШАПКА
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l1_paper',    'rect', 270, 480, 540, 960, '#F5F1E6', 0, 100),
  ('l1_brand_bg', 'rect', 118, 45,  196, 38,  '#0B0D12', 3, 100),
  ('l1_issue_bg', 'rect', 478, 45,  76,  38,  '#D32F2F', 3, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('l1_brand_txt', 'text', 'МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 118, 53, 17, '#F5F1E6', 100),
  ('l1_topic_txt', 'text', 'ПОДСЧЁТ ОЧКОВ',   'Oswald', 330, 53, 17, '#0B0D12', 100),
  ('l1_issue_txt', 'text', '#06',             'Oswald', 478, 53, 17, '#FFFFFF', 100);

-- ============================================================================
-- СЛОЙ 2: ТУШЕВАЯ ОСНОВА СЕТКИ И 6 СКОШЕННЫХ ПАНЕЛЕЙ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('l2_ink_grid', 'rect', 270, 506, 504, 872, '#0B0D12', 0, 100);

INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('s1_bg', 'path', 94,  218,   140, 290, '#27242C', 100, 'M0 0 L140 0 L140 290 L0 282 Z'),
  ('s2_bg', 'path', 344, 227,   344, 308, '#BAE6FD', 100, 'M0 0 L344 0 L344 308 L0 290 Z'),
  ('s3_bg', 'path', 185, 510,   322, 292, '#FDE047', 100, 'M0 0 L322 18 L322 292 L0 292 Z'),
  ('s4_bg', 'path', 435, 522.5, 162, 267, '#1D4ED8', 100, 'M0 0 L162 8 L162 267 L0 267 Z'),
  ('s5_bg', 'path', 105, 800,   162, 272, '#D1FAE5', 100, 'M0 0 L162 0 L162 272 L0 272 Z'),
  ('s6_bg', 'path', 355, 800,   322, 272, '#0B0D12', 100, 'M0 0 L322 0 L322 272 L0 272 Z');

-- Угловые номера кадров
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('n1_bg', 'rect', 42,  91,  36, 26, '#0B0D12', 0, 100),
  ('n2_bg', 'rect', 190, 91,  36, 26, '#0B0D12', 0, 100),
  ('n3_bg', 'rect', 42,  386, 36, 26, '#0B0D12', 0, 100),
  ('n4_bg', 'rect', 372, 402, 36, 26, '#0B0D12', 0, 100),
  ('n5_bg', 'rect', 42,  677, 36, 26, '#0B0D12', 0, 100);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('n1_txt', 'text', '01', 'Oswald', 42,  98,  15, '#FACC15', 100),
  ('n2_txt', 'text', '02', 'Oswald', 190, 98,  15, '#38BDF8', 100),
  ('n3_txt', 'text', '03', 'Oswald', 42,  393, 15, '#EF4444', 100),
  ('n4_txt', 'text', '04', 'Oswald', 372, 409, 15, '#38BDF8', 100),
  ('n5_txt', 'text', '05', 'Oswald', 42,  684, 15, '#FACC15', 100);

-- ============================================================================
-- ТАЙМЛАЙН: ОБЩИЙ ПЛАН -> СКОЛЬЖЕНИЕ ПО 6 СЦЕНАМ -> ДЕЙСТВИЕ СТРОГО В ФОКУСЕ
-- ============================================================================

-- [0.0 — 1.4s] Общий план страницы комикса
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.02 WITH (duration = 1.3, ease = 'linear');

-- ============================================================================
-- КАДР 1 [1.4 — 5.2s]: ПРОМАХ (Перекидная карточка 01 + виноватый взгляд героя)
-- ============================================================================
AT 1.4 UPDATE camera SET x = 98, y = 218, zoom = 2.25 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);

-- 1а. Мини-табло «01» в правом верхнем углу кадра
AT 1.65 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s1_tab_rim', 'rect', 132, 106, 44, 48, '#0B0D12', 6),
  ('s1_tab_bg',  'rect', 132, 106, 38, 42, '#EF4444', 4),
  ('s1_tab_lin', 'rect', 132, 106, 38, 2,  '#0B0D12', 0);
AT 1.65 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s1_tab_tx', 'text', '01', 'Oswald', 132, 115, 22, '#FFFFFF');

-- 1б. Герой (строгий Z-order: плащ -> голова -> шлем -> маска -> глаза -> брови -> баббл)
AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s1_cape',   'rect',    94,  238, 114, 42, '#D32F2F', 21),
  ('s1_neck',   'rect',    94,  216, 24,  22, '#E5B89B', 6),
  ('s1_ear_l',  'ellipse', 52,  178, 14,  20, '#E5B89B', 0),
  ('s1_ear_r',  'ellipse', 136, 178, 14,  20, '#E5B89B', 0),
  ('s1_head',   'rect',    94,  176, 82,  86, '#F6CCB0', 22),
  ('s1_hood',   'rect',    94,  148, 86,  34, '#FBBF24', 18);
AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s1_mask', 'path', 94, 170, 86, 36, '#38BDF8', 'M0 0 L16 14 L43 18 L70 14 L86 0 L82 32 L58 36 L43 26 L28 36 L4 32 Z');
AT 1.7 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
  ('s1_eye_l',  'ellipse', 77,  174, 22,  18, '#FFFFFF', 0,  0),
  ('s1_eye_r',  'ellipse', 111, 174, 22,  18, '#FFFFFF', 0,  0),
  ('s1_pup_l',  'ellipse', 80,  171, 8,   8,  '#0B0D12', 0,  0),
  ('s1_pup_r',  'ellipse', 114, 171, 8,   8,  '#0B0D12', 0,  0),
  ('s1_brow_l', 'rect',    77,  160, 20,  5,  '#0B0D12', 2, -16),
  ('s1_brow_r', 'rect',    111, 160, 20,  5,  '#0B0D12', 2,  16),
  ('s1_mouth',  'rect',    94,  204, 20,  4,  '#0B0D12', 2,  0),
  ('s1_b1_box', 'rect',    96,  302, 122, 62, '#FFFFFF', 10, 0);
AT 1.7 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s1_txt', 'text', 'Опять не пошёл\nв зал... Гол 0:1!', 'Rubik', 96, 296, 13, '#0B0D12');

-- Микро-движение строго в фокусе (2.2 -> 4.4s): карточка 01 пульсирует, герой вздыхает
AT 2.2 UPDATE layers SET scale = 114 WHERE id IN ('s1_tab_rim', 's1_tab_bg', 's1_tab_tx') WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
AT 2.2 UPDATE layers SET y = 242 WHERE id = 's1_cape' WITH (duration = 1.0, ease = 'inOut', repeat = 1, yoyo = true);

-- ============================================================================
-- КАДР 2 [5.2 — 9.2s]: СЧЁТ «ЗА СЕБЯ» (+1 Кофе, +5 Важное письмо)
-- ============================================================================
AT 5.2 UPDATE camera SET x = 344, y = 227, zoom = 1.48 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);

-- 2а. Предметы среды: слева плашка «+1 КОФЕ», справа плашка «+5 ПИСЬМО»
AT 5.45 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s2_cup_bg', 'rect', 236, 168, 86, 62, '#FFFFFF', 12),
  ('s2_cup',    'rect', 236, 178, 28, 26, '#D97706', 6),
  ('s2_msg_bg', 'rect', 452, 168, 86, 62, '#FFFFFF', 12),
  ('s2_env',    'rect', 452, 180, 34, 22, '#2563EB', 4);
AT 5.45 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s2_cup_t', 'text', '+1 КОФЕ',   'Oswald', 236, 156, 14, '#16A34A'),
  ('s2_msg_t', 'text', '+5 ПИСЬМО', 'Oswald', 452, 156, 14, '#16A34A');

-- 2б. Герой приятно удивлён и смотрит на бонусы
AT 5.5 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
  ('s2_cape',  'rect',    344, 248, 144, 52,  '#D32F2F', 26),
  ('s2_neck',  'rect',    344, 222, 28,  26,  '#E5B89B', 6),
  ('s2_ear_l', 'ellipse', 294, 178, 16,  24,  '#E5B89B', 0),
  ('s2_ear_r', 'ellipse', 394, 178, 16,  24,  '#E5B89B', 0),
  ('s2_head',  'rect',    344, 176, 98,  104, '#F6CCB0', 26),
  ('s2_hood',  'rect',    344, 142, 102, 40,  '#FBBF24', 20);
AT 5.5 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s2_mask', 'path', 344, 168, 102, 42, '#38BDF8', 'M0 0 L18 16 L51 22 L84 16 L102 0 L98 38 L70 42 L51 30 L32 42 L4 38 Z');
AT 5.5 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
  ('s2_eye_l',  'ellipse', 324, 174, 26,  26, '#FFFFFF', 0,  0),
  ('s2_eye_r',  'ellipse', 364, 174, 26,  26, '#FFFFFF', 0,  0),
  ('s2_pup_l',  'ellipse', 320, 174, 10,  10, '#0B0D12', 0,  0),
  ('s2_pup_r',  'ellipse', 360, 174, 10,  10, '#0B0D12', 0,  0),
  ('s2_brow_l', 'rect',    324, 152, 24,  6,  '#0B0D12', 3, -10),
  ('s2_brow_r', 'rect',    364, 152, 24,  6,  '#0B0D12', 3,  10),
  ('s2_mouth',  'rect',    344, 208, 22,  14, '#0B0D12', 7,  0),
  ('s2_b2_box', 'rect',    344, 304, 296, 64, '#FFFFFF', 12, 0);
AT 5.5 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
  ('s2_txt', 'text', 'А ведь счёт «За себя»\nидёт каждую минуту!', 'Rubik', 344, 298, 15, '#0B0D12');

-- Микро-движение строго в фокусе (6.1 -> 8.6s): перевод взгляда с кофе на письмо, карточки подпрыгивают
AT 6.1 UPDATE layers SET y = 160 WHERE id IN ('s2_cup_bg', 's2_cup_t', 's2_cup') WITH (duration = 0.5, ease = 'inOut', repeat = 1, yoyo = true);
AT 6.4 UPDATE layers SET x = 328 WHERE id = 's2_pup_l' WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
AT 6.4 UPDATE layers SET x = 368 WHERE id = 's2_pup_r' WITH (duration = 0.35, ease = [0.22, 1, 0.36, 1]);
AT 6.8 UPDATE layers SET y = 160 WHERE id IN ('s2_msg_bg', 's2_msg_t', 's2_env') WITH (duration = 0.5, ease = 'inOut', repeat = 1, yoyo = true);

-- ============================================================================
-- КАДР 3 [9.2 — 13.4s]: КОМБО +10! (Поп-арт лучи, добрые дела и гордость)
-- ============================================================================
AT 9.2 UPDATE camera SET x = 185, y = 510, zoom = 1.52 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);

-- 3а. Поп-арт ореол и звезда «КОМБО +10!» справа от героя (исправлено количество значений!)
AT 9.45 INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('s3_aura', 'ellipse', 185, 470, 190, 190, '#FEF08A', 0,  75),
  ('s3_b_l',  'rect',    76,  468, 72,  46,  '#FFFFFF', 10, 100);
AT 9.45 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('s3_star', 'path', 292, 456, 78, 78, '#EF4444', 'M39 0 L48 22 L74 18 L58 38 L78 56 L52 58 L54 78 L36 62 L16 76 L22 52 L0 44 L24 32 L14 10 L34 22 Z');
AT 9.45 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s3_l_tx', 'text', 'ПЁС · ДОМ\nДОБРОТА', 'Oswald', 76,  463, 12, '#0B0D12'),
('s3_st_t', 'text', 'КОМБО\n+10!',        'Oswald', 292, 452, 14, '#FFFFFF');
-- 3б. Герой с широкой улыбкой
AT 9.5 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('s3_cape',  'rect',    185, 534, 150, 54,  '#D32F2F', 27),
('s3_neck',  'rect',    185, 508, 30,  26,  '#E5B89B', 6),
('s3_ear_l', 'ellipse', 133, 464, 16,  24,  '#E5B89B', 0),
('s3_ear_r', 'ellipse', 237, 464, 16,  24,  '#E5B89B', 0),
('s3_head',  'rect',    185, 462, 102, 104, '#F6CCB0', 26),
('s3_hood',  'rect',    185, 428, 106, 40,  '#FBBF24', 20);
AT 9.5 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('s3_mask', 'path', 185, 454, 106, 42, '#38BDF8', 'M0 0 L18 16 L53 22 L88 16 L106 0 L102 38 L72 42 L53 30 L34 42 L4 38 Z');
AT 9.5 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
('s3_eye_l',  'ellipse', 165, 460, 26,  22, '#FFFFFF', 0,  0),
('s3_eye_r',  'ellipse', 205, 460, 26,  22, '#FFFFFF', 0,  0),
('s3_pup_l',  'ellipse', 165, 460, 10,  10, '#0B0D12', 0,  0),
('s3_pup_r',  'ellipse', 205, 460, 10,  10, '#0B0D12', 0,  0),
('s3_brow_l', 'rect',    165, 442, 24,  6,  '#0B0D12', 3, -8),
('s3_brow_r', 'rect',    205, 442, 24,  6,  '#0B0D12', 3,  8),
('s3_mouth',  'rect',    185, 494, 38,  18, '#FFFFFF', 9,  0),
('s3_b3_box', 'rect',    185, 598, 286, 72, '#0B0D12', 12, 0);
AT 9.5 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s3_txt', 'text', 'Выгулял собаку, помыл посуду,\nпомог другу — это целое комбо!', 'Rubik', 185, 592, 15, '#FFFFFF');
-- Микро-движение строго в фокусе (10.1 -> 12.8s): звезда комбо пульсирует, герой радуется
AT 10.1 UPDATE layers SET scale = 118, rotation = 8 WHERE id IN ('s3_star', 's3_st_t') WITH (duration = 0.4, ease = 'inOut', repeat = 4, yoyo = true);
AT 10.1 UPDATE layers SET y = 528 WHERE id = 's3_cape' WITH (duration = 0.5, ease = 'inOut', repeat = 2, yoyo = true);
-- ============================================================================
-- КАДР 4 [13.4 — 17.6s]: ПЕРЕКИДНОЕ ТАБЛО «16 : 01» (Визуал обложки!)
-- ============================================================================
AT 13.4 UPDATE camera SET x = 435, y = 510, zoom = 2.25 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
-- 4а. Перекидное табло в стиле поп-арт обложки (16 ЗА СЕБЯ vs 01 ПРОМАХ)
AT 13.65 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('s4_board',   'rect', 435, 488, 134, 92, '#0F172A', 10),
('s4_card_l',  'rect', 402, 488, 56,  72, '#16A34A', 6),
('s4_card_r',  'rect', 468, 488, 56,  72, '#334155', 6),
('s4_split',   'rect', 435, 488, 134, 3,  '#0B0D12', 0),
('s4_ring_1',  'rect', 390, 448, 8,   14, '#38BDF8', 4),
('s4_ring_2',  'rect', 414, 448, 8,   14, '#38BDF8', 4),
('s4_ring_3',  'rect', 456, 448, 8,   14, '#38BDF8', 4),
('s4_ring_4',  'rect', 480, 448, 8,   14, '#38BDF8', 4),
('s4_b4_box',  'rect', 435, 592, 138, 78, '#FFFFFF', 10);
AT 13.65 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s4_num_l', 'text', '16', 'Oswald', 402, 498, 40, '#FFFFFF'),
('s4_num_r', 'text', '01', 'Oswald', 468, 498, 40, '#94A3B8'),
('s4_lbl_l', 'text', 'ЗА СЕБЯ', 'Oswald', 402, 520, 10, '#DCFCE7'),
('s4_lbl_r', 'text', 'ПРОМАХ',  'Oswald', 468, 520, 10, '#CBD5E1'),
('s4_txt',   'text', 'Смотри на всё\nтабло: ты уже\nведёшь в счёте!', 'Rubik', 435, 578, 13, '#0B0D12');
-- Микро-движение строго в фокусе (14.2 -> 17.0s): победная карточка «16» акцентируется
AT 14.2 UPDATE layers SET scale = 110 WHERE id IN ('s4_card_l', 's4_num_l', 's4_lbl_l') WITH (duration = 0.45, ease = 'inOut', repeat = 3, yoyo = true);
-- ============================================================================
-- КАДР 5 [17.6 — 21.8s]: ОПОРА И БАЛАНС (Герой с кубком победителя дня)
-- ============================================================================
AT 17.6 UPDATE camera SET x = 105, y = 800, zoom = 2.25 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
-- 5а. Золотой кубок и герой в спокойной уверенности
AT 17.85 INSERT INTO layers (id, type, x, y, width, height, color, radius) VALUES
('s5_cup_top',  'rect',    152, 722, 24,  22, '#F59E0B', 6),
('s5_cup_stem', 'rect',    152, 738, 6,   12, '#D97706', 2),
('s5_cup_base', 'rect',    152, 746, 18,  6,  '#0B0D12', 2),
('s5_cape',     'rect',    102, 818, 120, 44, '#D32F2F', 22),
('s5_neck',     'rect',    102, 796, 24,  22, '#E5B89B', 6),
('s5_ear_l',    'ellipse', 59,  758, 14,  20, '#E5B89B', 0),
('s5_ear_r',    'ellipse', 145, 758, 14,  20, '#E5B89B', 0),
('s5_head',     'rect',    102, 756, 84,  88, '#F6CCB0', 22),
('s5_hood',     'rect',    102, 728, 88,  34, '#FBBF24', 18);
AT 17.85 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('s5_mask', 'path', 102, 750, 88, 36, '#38BDF8', 'M0 0 L16 14 L44 18 L72 14 L88 0 L84 32 L60 36 L44 26 L28 36 L4 32 Z');
AT 17.85 INSERT INTO layers (id, type, x, y, width, height, color, radius, rotation) VALUES
('s5_eye_l',  'ellipse', 85,  754, 22,  20, '#FFFFFF', 0,  0),
('s5_eye_r',  'ellipse', 119, 754, 22,  20, '#FFFFFF', 0,  0),
('s5_pup_l',  'ellipse', 85,  754, 9,   9,  '#0B0D12', 0,  0),
('s5_pup_r',  'ellipse', 119, 754, 9,   9,  '#0B0D12', 0,  0),
('s5_brow_l', 'rect',    85,  740, 20,  5,  '#0B0D12', 2, -6),
('s5_brow_r', 'rect',    119, 740, 20,  5,  '#0B0D12', 2,  6),
('s5_mouth',  'rect',    102, 784, 28,  12, '#0B0D12', 6,  0),
('s5_b5_box', 'rect',    107, 882, 136, 68, '#FFFFFF', 10, 0);
AT 17.85 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('s5_txt', 'text', 'Завершай день\nс перевесом в свою!', 'Rubik', 107, 876, 13, '#0B0D12');
-- Микро-движение строго в фокусе (18.4 -> 21.2s): сияние кубка и спокойный вдох
AT 18.4 UPDATE layers SET scale = 118 WHERE id IN ('s5_cup_top', 's5_cup_stem', 's5_cup_base') WITH (duration = 0.55, ease = 'inOut', repeat = 2, yoyo = true);
AT 18.4 UPDATE layers SET y = 814 WHERE id = 's5_cape' WITH (duration = 1.0, ease = 'inOut', repeat = 1, yoyo = true);
-- ============================================================================
-- КАДР 6 [21.8 — 26.0s]: ФИНАЛЬНЫЙ ВЫВОД, ВОПРОС ЧИТАТЕЛЮ И ОТЪЕЗД
-- ============================================================================
AT 21.8 UPDATE camera SET x = 355, y = 800, zoom = 1.42 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 22.05 INSERT INTO layers (id, type, text, font, x, y, size, color) VALUES
('t6_tag',  'text', 'ВЫВОД МЕЖДУ ВСТРЕЧАМИ', 'Oswald', 355, 710, 14, '#38BDF8'),
('t6_main', 'text', 'НЕ ИДЕАЛЬНЫЙ НОЛЬ,\nА УВЕРЕННЫЙ ПЕРЕВЕС\nВ ТВОЮ ПОЛЬЗУ.', 'Oswald', 355, 772, 17, '#FACC15'),
('t6_note', 'text', 'За что начислишь себе очки прямо сейчас? →', 'Caveat', 355, 864, 16, '#FFFFFF'),
('t6_cta',  'text', '@btwn_sessions', 'Rubik', 355, 906, 13, '#94A3B8');
AT 22.7 UPDATE layers SET scale = 104 WHERE id = 't6_main' WITH (duration = 0.6, ease = 'inOut', repeat = 1, yoyo = true);
-- Финальный отъезд на всю собранную страницу комикса [24.2 — 26.0s]
AT 24.2 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
