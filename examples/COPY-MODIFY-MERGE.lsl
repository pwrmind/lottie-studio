-- ============================================================================
-- ☀️ COPY-MODIFY-MERGE — ЕДИНАЯ СЦЕНА (LIGHT EDITORIAL EDITION)
-- Формат: 540x960 (9:16), 60 fps, длительность 27.5 с
-- Палитра: фон #F7F5F0, карточка #FFFFFF, обводка #E2DDD5, текст #1C1B19
--          Repo #2563EB, Harry #D97706, Sally #059669, Merge #7C3AED, Err #DC2626
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 27.5;

-- Стартовая позиция камеры
AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. СВЕТЛЫЙ ХОЛСТ, КАРТОЧКА СХЕМЫ И ШАПКА
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
  ('bg_paper',    'rect', false, 270, 480, 900, 1500, '#F7F5F0', 0,  100),
  ('stage_frame', 'rect', false, 270, 505, 484, 730,  '#E5E0D8', 28, 100),
  ('stage_card',  'rect', false, 270, 505, 480, 726,  '#FFFFFF', 26, 100),
  -- Верхняя плашка шага и нижний прогресс-бар
  ('pill_bg',     'rect', false, 270, 190, 290, 34,   '#EFF6FF', 17, 100),
  ('prog_track',  'rect', true,  270, 922, 440, 6,    '#E5E0D8', 3,  100),
  ('prog_bar',    'rect', true,  50,  922, 1,   6,    '#2563EB', 3,  100);

INSERT INTO layers (id, type, fixed, text, font, x, y, size, color, opacity) VALUES
  ('top_kicker', 'text', false, 'СИСТЕМА КОНТРОЛЯ ВЕРСИЙ',      'Montserrat',     270, 76,  12, '#78716C', 100),
  ('top_title',  'text', false, 'Copy — Modify — Merge',        'Montserrat',     270, 118, 26, '#1C1B19', 100),
  ('step_pill',  'text', false, '01 / 08 · КОПИРОВАНИЕ (READ)', 'JetBrains Mono', 270, 195, 13, '#2563EB', 100),
  ('step_desc',  'text', false, 'Два разработчика скачивают файл A из репозитория', 'Montserrat', 270, 245, 15, '#57534E', 100);

-- Плавный прогресс-бар на весь ролик
AT 0.0 UPDATE layers SET width = 440, x = 270 WHERE id = 'prog_bar' WITH (duration = 27.5, ease = 'linear');

-- ============================================================================
-- 2. УЗЛЫ СХЕМЫ: REPOSITORY, HARRY, SALLY (с тонкими рамками)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Repository (верхний центр: x=270, y=355)
  ('repo_border',  'rect', 270, 355, 194, 154, '#CBD5E1', 20, 100),
  ('repo_box',     'rect', 270, 355, 190, 150, '#F8FAFC', 18, 100),
  -- Harry (нижний левый: x=155, y=735)
  ('harry_border', 'rect', 155, 735, 184, 174, '#FDE68A', 20, 100),
  ('harry_box',    'rect', 155, 735, 180, 170, '#FFFBEB', 18, 100),
  -- Sally (нижний правый: x=385, y=735)
  ('sally_border', 'rect', 385, 735, 184, 174, '#A7F3D0', 20, 100),
  ('sally_box',    'rect', 385, 735, 180, 170, '#ECFDF5', 18, 100);

-- Векторная иконка сервера в заголовке Repository (SVG path)
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('repo_ico', 'path', 214, 298, 16, 16, '#2563EB', 100, 'M2 2 H18 V7 H2 Z M2 9 H18 V14 H2 Z M2 16 H18 V20 H2 Z M5 4.5 A1 1 0 1 0 5.1 4.5 Z M5 11.5 A1 1 0 1 0 5.1 11.5 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('lbl_repo',  'text', 'Repository', 'JetBrains Mono', 280, 302, 14, '#1E293B', 100),
  ('lbl_harry', 'text', 'Harry',      'JetBrains Mono', 155, 792, 15, '#B45309', 100),
  ('lbl_sally', 'text', 'Sally',      'JetBrains Mono', 385, 792, 15, '#047857', 100);

-- ============================================================================
-- 3. МАГИСТРАЛИ ПЕРЕДАЧИ ДАННЫХ И ВЕКТОРНЫЕ СТРЕЛКИ (SVG PATH)
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  -- Базовые светлые линии
  ('trunk_base', 'rect', 270, 480, 3,   96,  '#CBD5E1', 2, 100),
  ('cross_base', 'rect', 270, 528, 233, 3,   '#CBD5E1', 2, 100),
  ('left_base',  'rect', 155, 588, 3,   120, '#CBD5E1', 2, 100),
  ('right_base', 'rect', 385, 588, 3,   120, '#CBD5E1', 2, 100),
  -- Активные цветные трассы (включаются при передаче)
  ('path_l_v1',  'rect', 270, 480, 4,   96,  '#2563EB', 2, 0),
  ('path_l_h',   'rect', 212, 528, 118, 4,   '#2563EB', 2, 0),
  ('path_l_v2',  'rect', 155, 588, 4,   120, '#2563EB', 2, 0),
  ('path_r_v1',  'rect', 270, 480, 4,   96,  '#2563EB', 2, 0),
  ('path_r_h',   'rect', 328, 528, 118, 4,   '#2563EB', 2, 0),
  ('path_r_v2',  'rect', 385, 588, 4,   120, '#2563EB', 2, 0);

-- Наконечники стрелок вниз (Read) и вверх (Write) + подписи операций
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  ('arr_l_down', 'path', 155, 642, 14, 12, '#2563EB', 0, 'M0 0 L14 0 L7 12 Z'),
  ('arr_r_down', 'path', 385, 642, 14, 12, '#2563EB', 0, 'M0 0 L14 0 L7 12 Z'),
  ('arr_up_top', 'path', 270, 438, 14, 12, '#059669', 0, 'M7 0 L14 12 L0 12 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('op_tag_l', 'text', 'Read',  'JetBrains Mono', 120, 585, 13, '#2563EB', 0),
  ('op_tag_r', 'text', 'Read',  'JetBrains Mono', 420, 585, 13, '#2563EB', 0);

-- ============================================================================
-- 4. ВЕКТОРНЫЕ ИКОНКИ ФАЙЛОВ С ЗАГНУТЫМ УГОЛКОМ (SVG PATH) И МЕТКИ ВЕРСИЙ
-- ============================================================================
INSERT INTO layers (id, type, x, y, width, height, color, opacity, d) VALUES
  -- Файл в репозитории
  ('doc_repo', 'path', 270, 368, 62, 78, '#2563EB', 100, 'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z'),
  -- Основной файл Harry (A' -> A''')
  ('doc_h1',   'path', 270, 368, 62, 78, '#D97706', 0,   'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z'),
  -- Второй файл Harry (скачанный A'' при обновлении перед Merge)
  ('doc_h2',   'path', 270, 368, 56, 72, '#059669', 0,   'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z'),
  -- Основной файл Sally (A'' -> A''')
  ('doc_s1',   'path', 270, 368, 62, 78, '#059669', 0,   'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z'),
  -- Второй файл Sally (скачанный A''' при синхронизации на Шаге 8)
  ('doc_s2',   'path', 270, 368, 56, 72, '#7C3AED', 0,   'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z'),
  -- Транзитный пакет (используется для Write полётов и отскока при ошибке)
  ('doc_fly',  'path', 385, 720, 62, 78, '#059669', 0,   'M0 8 Q0 0 8 0 L42 0 L62 20 L62 70 Q62 78 54 78 L8 78 Q0 78 0 70 Z');

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('txt_repo', 'text', 'A',    'Montserrat', 270, 370, 25, '#FFFFFF', 100),
  ('txt_h1',   'text', 'A',    'Montserrat', 270, 370, 24, '#FFFFFF', 0),
  ('txt_h2',   'text', "A''",  'Montserrat', 270, 370, 22, '#FFFFFF', 0),
  ('txt_s1',   'text', 'A',    'Montserrat', 270, 370, 24, '#FFFFFF', 0),
  ('txt_s2',   'text', "A'''", 'Montserrat', 270, 370, 21, '#FFFFFF', 0),
  ('txt_fly',  'text', "A''",  'Montserrat', 385, 724, 24, '#FFFFFF', 0);

-- Бейджи статуса редактирования и значок ошибки Out-of-date
INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('badge_h',   'rect',    155, 666, 96, 24, '#FEF3C7', 12, 0),
  ('badge_s',   'rect',    385, 666, 96, 24, '#D1FAE5', 12, 0),
  ('err_ring',  'ellipse', 212, 528, 48, 48, '#FEE2E2', 0,  0),
  ('err_badge', 'ellipse', 212, 528, 36, 36, '#DC2626', 0,  0);

INSERT INTO layers (id, type, text, font, x, y, size, color, opacity) VALUES
  ('btxt_h', 'text', 'EDITING', 'JetBrains Mono', 155, 670, 11, '#B45309', 0),
  ('btxt_s', 'text', 'EDITING', 'JetBrains Mono', 385, 670, 11, '#047857', 0),
  ('err_x',  'text', '✕',       'Montserrat',     212, 528, 20, '#FFFFFF', 0);

-- ============================================================================
-- ТАЙМЛАЙН ЕДИНОЙ НЕПРЕРЫВНОЙ СЦЕНЫ [0.0 — 27.5 с]
-- ============================================================================

-- ----------------------------------------------------------------------------
-- ЭТАП 1 [0.3 — 3.3 с]: КОПИРОВАНИЕ (READ)
-- ----------------------------------------------------------------------------
AT 0.3 UPDATE layers SET opacity = 100 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'path_r_v1', 'path_r_h', 'path_r_v2', 'arr_l_down', 'arr_r_down', 'op_tag_l', 'op_tag_r') WITH (duration = 0.3);
AT 0.5 UPDATE layers SET opacity = 100 WHERE id IN ('doc_h1', 'txt_h1', 'doc_s1', 'txt_s1') WITH (duration = 0.25);
AT 0.6 UPDATE layers SET x = 155, y = 720 WHERE id = 'doc_h1' WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
AT 0.6 UPDATE layers SET x = 155, y = 724 WHERE id = 'txt_h1' WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
AT 0.6 UPDATE layers SET x = 385, y = 720 WHERE id = 'doc_s1' WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
AT 0.6 UPDATE layers SET x = 385, y = 724 WHERE id = 'txt_s1' WITH (duration = 1.5, ease = [0.22, 1, 0.36, 1]);
AT 2.2 UPDATE layers SET opacity = 0 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'path_r_v1', 'path_r_h', 'path_r_v2', 'arr_l_down', 'arr_r_down', 'op_tag_l', 'op_tag_r') WITH (duration = 0.35);

-- ----------------------------------------------------------------------------
-- ЭТАП 2 [3.3 — 6.6 с]: ЛОКАЛЬНОЕ РЕДАКТИРОВАНИЕ (MODIFY)
-- ----------------------------------------------------------------------------
AT 3.3 UPDATE layers SET color = '#FEF3C7' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 3.3 UPDATE layers SET text = '02 / 08 · РЕДАКТИРОВАНИЕ (MODIFY)', color = '#B45309' WHERE id = 'step_pill';
AT 3.3 UPDATE layers SET text = 'Harry и Sally независимо правят свои копии' WHERE id = 'step_desc';
AT 3.4 UPDATE camera SET x = 270, y = 620, zoom = 1.07 WITH (duration = 1.0, ease = 'inOut');
AT 3.5 UPDATE layers SET opacity = 100 WHERE id IN ('badge_h', 'badge_s', 'btxt_h', 'btxt_s') WITH (duration = 0.25);
AT 3.6 UPDATE layers SET scale = 112 WHERE id IN ('doc_h1', 'txt_h1') WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
AT 3.8 UPDATE layers SET scale = 112 WHERE id IN ('doc_s1', 'txt_s1') WITH (duration = 0.4, ease = 'inOut', repeat = 3, yoyo = true);
AT 4.6 UPDATE layers SET text = "A'"  WHERE id = 'txt_h1';
AT 4.6 UPDATE layers SET text = "A''" WHERE id = 'txt_s1';
AT 5.3 UPDATE layers SET text = 'MODIFIED' WHERE id IN ('btxt_h', 'btxt_s');
AT 6.0 UPDATE layers SET opacity = 0 WHERE id IN ('badge_h', 'badge_s', 'btxt_h', 'btxt_s') WITH (duration = 0.3);
AT 6.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 0.8, ease = 'inOut');
-- ЭТАП 3 [6.6 — 9.8 с]: SALLY ПУБЛИКУЕТ ПЕРВОЙ (WRITE)
AT 6.6 UPDATE layers SET color = '#D1FAE5' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 6.6 UPDATE layers SET text = '03 / 08 · SALLY ПУБЛИКУЕТ (WRITE)', color = '#047857' WHERE id = 'step_pill';
AT 6.6 UPDATE layers SET text = "Sally первой отправляет версию A'' в репозиторий" WHERE id = 'step_desc';
AT 6.7 UPDATE layers SET color = '#059669' WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_up_top', 'op_tag_r');
AT 6.7 UPDATE layers SET text = 'Write' WHERE id = 'op_tag_r';
AT 6.7 UPDATE layers SET opacity = 100 WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_up_top', 'op_tag_r') WITH (duration = 0.25);
AT 6.9 UPDATE layers SET x = 385, y = 720, color = '#059669', opacity = 100 WHERE id = 'doc_fly';
AT 6.9 UPDATE layers SET x = 385, y = 724, text = "A''", opacity = 100 WHERE id = 'txt_fly';
AT 7.1 UPDATE layers SET x = 270, y = 368 WHERE id = 'doc_fly' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 7.1 UPDATE layers SET x = 270, y = 370 WHERE id = 'txt_fly' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 8.5 UPDATE layers SET color = '#059669', scale = 110 WHERE id = 'doc_repo' WITH (duration = 0.25, ease = 'out');
AT 8.5 UPDATE layers SET text = "A''" WHERE id = 'txt_repo';
AT 8.6 UPDATE layers SET opacity = 0 WHERE id IN ('doc_fly', 'txt_fly') WITH (duration = 0.2);
AT 8.8 UPDATE layers SET scale = 100 WHERE id = 'doc_repo' WITH (duration = 0.25);
AT 9.1 UPDATE layers SET opacity = 0 WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_up_top', 'op_tag_r') WITH (duration = 0.3);
-- ЭТАП 4 [9.8 — 13.4 с]: HARRY ПОЛУЧАЕТ ОШИБКУ «OUT-OF-DATE»
AT 9.8 UPDATE layers SET color = '#FEE2E2' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 9.8 UPDATE layers SET text = '04 / 08 · ОШИБКА OUT-OF-DATE', color = '#DC2626' WHERE id = 'step_pill';
AT 9.8 UPDATE layers SET text = "В репозитории уже версия A'', правки Harry отклонены" WHERE id = 'step_desc';
AT 9.9 UPDATE layers SET color = '#DC2626' WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'op_tag_l');
AT 9.9 UPDATE layers SET text = 'Write' WHERE id = 'op_tag_l';
AT 9.9 UPDATE layers SET opacity = 100 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'op_tag_l') WITH (duration = 0.25);
AT 10.1 UPDATE layers SET x = 155, y = 720, color = '#D97706', opacity = 100 WHERE id = 'doc_fly';
AT 10.1 UPDATE layers SET x = 155, y = 724, text = "A'", opacity = 100 WHERE id = 'txt_fly';
AT 10.3 UPDATE layers SET x = 195, y = 550 WHERE id = 'doc_fly' WITH (duration = 0.75, ease = 'out');
AT 10.3 UPDATE layers SET x = 195, y = 554 WHERE id = 'txt_fly' WITH (duration = 0.75, ease = 'out');
-- Столкновение с барьером Out-of-date и отскок обратно к Harry
AT 11.05 UPDATE layers SET opacity = 100, scale = 115 WHERE id IN ('err_ring', 'err_badge', 'err_x') WITH (duration = 0.2, ease = 'out');
AT 11.05 UPDATE layers SET color = '#DC2626' WHERE id = 'doc_fly' WITH (duration = 0.15);
AT 11.35 UPDATE layers SET x = 155, y = 720, color = '#D97706' WHERE id = 'doc_fly' WITH (duration = 0.75, ease = 'inOut');
AT 11.35 UPDATE layers SET x = 155, y = 724 WHERE id = 'txt_fly' WITH (duration = 0.75, ease = 'inOut');
AT 12.15 UPDATE layers SET opacity = 0 WHERE id IN ('doc_fly', 'txt_fly', 'err_ring', 'err_badge', 'err_x', 'path_l_v1', 'path_l_h', 'path_l_v2', 'op_tag_l') WITH (duration = 0.35);
-- ЭТАП 5 [13.4 — 16.6 с]: HARRY СКАЧИВАЕТ АКТУАЛЬНУЮ ВЕРСИЮ A'' (READ)
AT 13.4 UPDATE layers SET color = '#EFF6FF' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 13.4 UPDATE layers SET text = '05 / 08 · ОБНОВЛЕНИЕ (READ)', color = '#2563EB' WHERE id = 'step_pill';
AT 13.4 UPDATE layers SET text = "Harry загружает актуальную версию A'' из репозитория" WHERE id = 'step_desc';
AT 13.5 UPDATE layers SET color = '#2563EB' WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_l_down', 'op_tag_l');
AT 13.5 UPDATE layers SET text = 'Read' WHERE id = 'op_tag_l';
AT 13.5 UPDATE layers SET opacity = 100 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_l_down', 'op_tag_l') WITH (duration = 0.25);
-- Файл A' сдвигается влево в ячейке Harry, освобождая место для A''
AT 13.7 UPDATE layers SET x = 122, width = 56, height = 72 WHERE id = 'doc_h1' WITH (duration = 0.5, ease = 'inOut');
AT 13.7 UPDATE layers SET x = 122, size = 22 WHERE id = 'txt_h1' WITH (duration = 0.5, ease = 'inOut');
AT 13.9 UPDATE layers SET x = 270, y = 368, opacity = 100 WHERE id = 'doc_h2';
AT 13.9 UPDATE layers SET x = 270, y = 370, opacity = 100 WHERE id = 'txt_h2';
AT 14.1 UPDATE layers SET x = 188, y = 720 WHERE id = 'doc_h2' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 14.1 UPDATE layers SET x = 188, y = 724 WHERE id = 'txt_h2' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 15.7 UPDATE layers SET opacity = 0 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_l_down', 'op_tag_l') WITH (duration = 0.3);
-- ЭТАП 6 [16.6 — 19.6 с]: ЛОКАЛЬНОЕ СЛИЯНИЕ ИЗМЕНЕНИЙ У HARRY (MERGE)
AT 16.6 UPDATE layers SET color = '#F3E8FF' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 16.6 UPDATE layers SET text = '06 / 08 · СЛИЯНИЕ (MERGE)', color = '#7C3AED' WHERE id = 'step_pill';
AT 16.6 UPDATE layers SET text = "Harry объединяет свои правки A' и версию Sally A''" WHERE id = 'step_desc';
AT 16.7 UPDATE camera SET x = 175, y = 690, zoom = 1.12 WITH (duration = 0.8, ease = 'inOut');
-- Две карточки A' и A'' схлопываются в единый фиолетовый файл A'''
AT 17.3 UPDATE layers SET x = 155 WHERE id IN ('doc_h1', 'txt_h1', 'doc_h2', 'txt_h2') WITH (duration = 0.65, ease = 'inOut');
AT 17.95 UPDATE layers SET opacity = 0 WHERE id IN ('doc_h2', 'txt_h2') WITH (duration = 0.15);
AT 17.95 UPDATE layers SET width = 62, height = 78, color = '#7C3AED', scale = 114 WHERE id = 'doc_h1' WITH (duration = 0.3, ease = 'out');
AT 17.95 UPDATE layers SET text = "A'''", size = 24 WHERE id = 'txt_h1';
AT 17.95 UPDATE layers SET color = '#DDD6FE' WHERE id = 'harry_border' WITH (duration = 0.3);
AT 17.95 UPDATE layers SET color = '#F5F3FF' WHERE id = 'harry_box' WITH (duration = 0.3);
AT 17.95 UPDATE layers SET color = '#6D28D9' WHERE id = 'lbl_harry';
AT 18.35 UPDATE layers SET scale = 100 WHERE id = 'doc_h1' WITH (duration = 0.25);
AT 18.7 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 0.8, ease = 'inOut');
-- ЭТАП 7 [19.6 — 22.8 с]: ПУБЛИКАЦИЯ ОБЪЕДИНЁННОЙ ВЕРСИИ A''' (WRITE)
AT 19.6 UPDATE layers SET color = '#F3E8FF' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 19.6 UPDATE layers SET text = '07 / 08 · ПУБЛИКАЦИЯ MERGE (WRITE)', color = '#7C3AED' WHERE id = 'step_pill';
AT 19.6 UPDATE layers SET text = "Объединённый файл A''' отправляется в репозиторий" WHERE id = 'step_desc';
AT 19.7 UPDATE layers SET color = '#7C3AED' WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_up_top', 'op_tag_l');
AT 19.7 UPDATE layers SET text = 'Write' WHERE id = 'op_tag_l';
AT 19.7 UPDATE layers SET opacity = 100 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_up_top', 'op_tag_l') WITH (duration = 0.25);
AT 19.9 UPDATE layers SET x = 155, y = 720, color = '#7C3AED', opacity = 100 WHERE id = 'doc_fly';
AT 19.9 UPDATE layers SET x = 155, y = 724, text = "A'''", opacity = 100 WHERE id = 'txt_fly';
AT 20.1 UPDATE layers SET x = 270, y = 368 WHERE id = 'doc_fly' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 20.1 UPDATE layers SET x = 270, y = 370 WHERE id = 'txt_fly' WITH (duration = 1.4, ease = [0.22, 1, 0.36, 1]);
AT 21.5 UPDATE layers SET color = '#7C3AED', scale = 110 WHERE id = 'doc_repo' WITH (duration = 0.25, ease = 'out');
AT 21.5 UPDATE layers SET text = "A'''" WHERE id = 'txt_repo';
AT 21.6 UPDATE layers SET opacity = 0 WHERE id IN ('doc_fly', 'txt_fly') WITH (duration = 0.2);
AT 21.8 UPDATE layers SET scale = 100 WHERE id = 'doc_repo' WITH (duration = 0.25);
AT 22.1 UPDATE layers SET opacity = 0 WHERE id IN ('path_l_v1', 'path_l_h', 'path_l_v2', 'arr_up_top', 'op_tag_l') WITH (duration = 0.3);
-- ЭТАП 8 [22.8 — 27.5 с]: СИНХРОНИЗАЦИЯ И СЛИЯНИЕ У SALLY (READ & MERGE)
AT 22.8 UPDATE layers SET color = '#D1FAE5' WHERE id = 'pill_bg' WITH (duration = 0.3);
AT 22.8 UPDATE layers SET text = '08 / 08 · СИНХРОНИЗАЦИЯ SALLY (READ)', color = '#047857' WHERE id = 'step_pill';
AT 22.8 UPDATE layers SET text = "Sally скачивает A''' и обновляет свою рабочую копию" WHERE id = 'step_desc';
AT 22.9 UPDATE layers SET color = '#7C3AED' WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_r_down', 'op_tag_r');
AT 22.9 UPDATE layers SET text = 'Read' WHERE id = 'op_tag_r';
AT 22.9 UPDATE layers SET opacity = 100 WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_r_down', 'op_tag_r') WITH (duration = 0.25);
-- Файл A'' сдвигается влево в ячейке Sally, освобождая место для прилетающего A'''
AT 23.1 UPDATE layers SET x = 352, width = 56, height = 72 WHERE id = 'doc_s1' WITH (duration = 0.5, ease = 'inOut');
AT 23.1 UPDATE layers SET x = 352, size = 21 WHERE id = 'txt_s1' WITH (duration = 0.5, ease = 'inOut');
-- Скачанный A''' спускается справа в ячейку Sally
AT 23.3 UPDATE layers SET x = 270, y = 368, opacity = 100 WHERE id = 'doc_s2';
AT 23.3 UPDATE layers SET x = 270, y = 370, opacity = 100 WHERE id = 'txt_s2';
AT 23.5 UPDATE layers SET x = 418, y = 720 WHERE id = 'doc_s2' WITH (duration = 1.3, ease = [0.22, 1, 0.36, 1]);
AT 23.5 UPDATE layers SET x = 418, y = 724 WHERE id = 'txt_s2' WITH (duration = 1.3, ease = [0.22, 1, 0.36, 1]);
AT 24.9 UPDATE layers SET opacity = 0 WHERE id IN ('path_r_v1', 'path_r_h', 'path_r_v2', 'arr_r_down', 'op_tag_r') WITH (duration = 0.3);
-- Мягкий наезд на Sally и синхронное схлопывание A'' + A''' -> A''' (как у Harry)
AT 25.0 UPDATE camera SET x = 365, y = 690, zoom = 1.12 WITH (duration = 0.7, ease = 'inOut');
AT 25.3 UPDATE layers SET x = 385 WHERE id IN ('doc_s1', 'txt_s1', 'doc_s2', 'txt_s2') WITH (duration = 0.6, ease = 'inOut');
AT 25.9 UPDATE layers SET opacity = 0 WHERE id IN ('doc_s2', 'txt_s2') WITH (duration = 0.15);
AT 25.9 UPDATE layers SET width = 62, height = 78, color = '#7C3AED', scale = 114 WHERE id = 'doc_s1' WITH (duration = 0.3, ease = 'out');
AT 25.9 UPDATE layers SET text = "A'''", size = 24 WHERE id = 'txt_s1';
AT 25.9 UPDATE layers SET color = '#DDD6FE' WHERE id = 'sally_border' WITH (duration = 0.3);
AT 25.9 UPDATE layers SET color = '#F5F3FF' WHERE id = 'sally_box' WITH (duration = 0.3);
AT 25.9 UPDATE layers SET color = '#6D28D9' WHERE id = 'lbl_sally';
AT 26.25 UPDATE layers SET scale = 100 WHERE id = 'doc_s1' WITH (duration = 0.25);
-- Возврат камеры на общий план с финальным состоянием обоих разработчиков
AT 26.5 UPDATE camera SET x = 270, y = 480, zoom = 1.0 WITH (duration = 0.8, ease = 'inOut');
