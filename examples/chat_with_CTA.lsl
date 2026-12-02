-- ============================================================================
-- 💬 ПЕРЕПИСКА В МЕССЕНДЖЕРЕ · ВЕКТОРНЫЕ ГАЛОЧКИ (PATH) + ALIGN = 'LEFT'
-- Формат: 540x960 (9:16), 60 fps, длительность 29.0 с
-- Архитектура: фон -> лента сообщений (AT <t> INSERT) -> CTA -> HUD в конце файла
-- ============================================================================

UPDATE composition SET width = 540, height = 960, fps = 60, duration = 29.0;

AT 0.0 UPDATE camera SET x = 270, y = 480, zoom = 1.0;

-- ============================================================================
-- 1. САМЫЙ НИЖНИЙ СЛОЙ: ФОН ЧАТА И ПЛАШКА ДАТЫ
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
  ('chat_bg', 'rect',    true, 270, 480, 540, 960, '#EFECE6', 0, 100),
  ('pat_1',   'ellipse', true, 85,  280, 150, 150, '#E5E0D5', 0, 50),
  ('pat_2',   'ellipse', true, 455, 450, 180, 180, '#E5E0D5', 0, 50),
  ('pat_3',   'ellipse', true, 110, 690, 160, 160, '#E5E0D5', 0, 50);

INSERT INTO layers (id, type, x, y, width, height, color, radius, opacity) VALUES
  ('date_pill', 'rect', 270, 146, 108, 30, '#DFDBD2', 15, 100);
INSERT INTO layers (id, type, text, font, align, x, y, size, color, opacity) VALUES
  ('date_txt',  'text', 'Сегодня', 'Rubik', 'center', 270, 151, 14, '#57534E', 100);

-- ============================================================================
-- 2. СРЕДНИЙ СЛОЙ: ДИНАМИЧЕСКАЯ ПЕРЕПИСКА ЧЕРЕЗ AT <t> INSERT
-- ============================================================================

-- --- 1. Исходящее: Тревога [1.35 с] ---
AT 0.4 UPDATE layers SET text = 'Когда накрывает тревога...', color = '#0F172A' WHERE id = 'inp_txt';
AT 1.2 UPDATE layers SET scale = 90 WHERE id = 'send_btn' WITH (duration = 0.12, ease = 'out');
AT 1.32 UPDATE layers SET scale = 100 WHERE id = 'send_btn' WITH (duration = 0.15);
AT 1.32 UPDATE layers SET text = 'Сообщение...', color = '#94A3B8' WHERE id = 'inp_txt';

AT 1.35 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m1_bg', 'rect', 324, 224, 368, 86, '#DBEAFE', 20, 94);
AT 1.35 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m1_txt', 'text', 'Когда накрывает тревога,\nя просто залипаю в телефон.', 'Rubik', 'left', 164, 206, 18, '#1E293B'),
  ('m1_tm',  'text', '21:14', 'Rubik', 'right', 488, 256, 13, '#64748B');
AT 1.35 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('m1_chk', 'path', 440, 251, 18, 11, '#64748B', 'M0 5.5 L4.2 9.8 L12.5 1.2 L11.2 0 L4.2 7.3 L1.3 4.2 Z M5.5 5.5 L9.7 9.8 L18 1.2 L16.7 0 L9.7 7.3 L6.8 4.2 Z');
AT 1.35 UPDATE layers SET scale = 100 WHERE id = 'm1_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 1.80 UPDATE layers SET color = '#2563EB' WHERE id = 'm1_chk' WITH (duration = 0.2);

-- --- 2. Входящее: Ответ про Тревогу [3.5 с] + реакция 😰 1 [4.0 с] ---
AT 2.1 UPDATE layers SET text = 'печатает...', color = '#2563EB' WHERE id = 'chat_stat';
AT 3.5 UPDATE layers SET text = 'онлайн', color = '#16A34A' WHERE id = 'chat_stat';

AT 3.5 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m2_bg', 'rect', 228, 344, 392, 116, '#FFFFFF', 20, 94);
AT 3.5 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m2_txt', 'text', 'Это реакция избегания.\nНужна опора и безопасность.\nПоможет фокус «здесь и сейчас».', 'Rubik', 'left', 56, 316, 18, '#1E293B'),
  ('m2_tm',  'text', '21:15', 'Rubik', 'right', 404, 390, 13, '#94A3B8');
AT 3.5 UPDATE layers SET scale = 100 WHERE id = 'm2_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);

AT 4.0 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m2_rx_bg', 'rect', 88, 402, 68, 30, '#FEF3C7', 15, 60);
AT 4.0 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
  ('m2_rx_tx', 'text', '😰 1', 'Rubik', 'center', 88, 407, 14, '#B45309', 60);
AT 4.0 UPDATE layers SET scale = 118 WHERE id IN ('m2_rx_bg', 'm2_rx_tx') WITH (duration = 0.2, ease = 'out');
AT 4.2 UPDATE layers SET scale = 100 WHERE id IN ('m2_rx_bg', 'm2_rx_tx') WITH (duration = 0.18);

-- --- 3. Исходящее: Гнев [6.35 с] ---
AT 5.4 UPDATE layers SET text = 'А если срываюсь на близких?', color = '#0F172A' WHERE id = 'inp_txt';
AT 6.2 UPDATE layers SET scale = 90 WHERE id = 'send_btn' WITH (duration = 0.12, ease = 'out');
AT 6.32 UPDATE layers SET scale = 100 WHERE id = 'send_btn' WITH (duration = 0.15);
AT 6.32 UPDATE layers SET text = 'Сообщение...', color = '#94A3B8' WHERE id = 'inp_txt';

AT 6.35 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m3_bg', 'rect', 332, 474, 352, 86, '#DBEAFE', 20, 94);
AT 6.35 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m3_txt', 'text', 'А если срываюсь на близких\nи начинаю резко спорить?', 'Rubik', 'left', 180, 456, 18, '#1E293B'),
  ('m3_tm',  'text', '21:16', 'Rubik', 'right', 488, 506, 13, '#64748B');
AT 6.35 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('m3_chk', 'path', 440, 501, 18, 11, '#64748B', 'M0 5.5 L4.2 9.8 L12.5 1.2 L11.2 0 L4.2 7.3 L1.3 4.2 Z M5.5 5.5 L9.7 9.8 L18 1.2 L16.7 0 L9.7 7.3 L6.8 4.2 Z');
AT 6.35 UPDATE layers SET scale = 100 WHERE id = 'm3_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 6.80 UPDATE layers SET color = '#2563EB' WHERE id = 'm3_chk' WITH (duration = 0.2);

-- --- 4. Входящее: Ответ про Гнев [8.5 с] + реакция 😠 1 [9.0 с] ---
AT 7.1 UPDATE layers SET text = 'печатает...', color = '#2563EB' WHERE id = 'chat_stat';
AT 8.5 UPDATE layers SET text = 'онлайн', color = '#16A34A' WHERE id = 'chat_stat';

AT 8.5 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m4_bg', 'rect', 228, 594, 392, 116, '#FFFFFF', 20, 94);
AT 8.5 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m4_txt', 'text', 'Это реакция нападения.\nТвоя цель — защита границ.\nПоможет говорить об этом прямо.', 'Rubik', 'left', 56, 566, 18, '#1E293B'),
  ('m4_tm',  'text', '21:17', 'Rubik', 'right', 404, 640, 13, '#94A3B8');
AT 8.5 UPDATE layers SET scale = 100 WHERE id = 'm4_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);

AT 9.0 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m4_rx_bg', 'rect', 88, 652, 68, 30, '#FEE2E2', 15, 60);
AT 9.0 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
  ('m4_rx_tx', 'text', '😠 1', 'Rubik', 'center', 88, 657, 14, '#B91C1C', 60);
AT 9.0 UPDATE layers SET scale = 118 WHERE id IN ('m4_rx_bg', 'm4_rx_tx') WITH (duration = 0.2, ease = 'out');
AT 9.2 UPDATE layers SET scale = 100 WHERE id IN ('m4_rx_bg', 'm4_rx_tx') WITH (duration = 0.18);

-- --- 5. Исходящее: Грусть и Вина [11.35 с] + плавный скролл ---
AT 10.4 UPDATE layers SET text = 'А если грустно и виню себя?', color = '#0F172A' WHERE id = 'inp_txt';
AT 11.2 UPDATE layers SET scale = 90 WHERE id = 'send_btn' WITH (duration = 0.12, ease = 'out');
AT 11.32 UPDATE layers SET scale = 100 WHERE id = 'send_btn' WITH (duration = 0.15);
AT 11.32 UPDATE layers SET text = 'Сообщение...', color = '#94A3B8' WHERE id = 'inp_txt';

AT 11.35 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m5_bg', 'rect', 328, 724, 360, 86, '#DBEAFE', 20, 94);
AT 11.35 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m5_txt', 'text', 'А когда становится грустно\nи я начинаю себя винить?', 'Rubik', 'left', 172, 706, 18, '#1E293B'),
  ('m5_tm',  'text', '21:18', 'Rubik', 'right', 488, 756, 13, '#64748B');
AT 11.35 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
  ('m5_chk', 'path', 440, 751, 18, 11, '#64748B', 'M0 5.5 L4.2 9.8 L12.5 1.2 L11.2 0 L4.2 7.3 L1.3 4.2 Z M5.5 5.5 L9.7 9.8 L18 1.2 L16.7 0 L9.7 7.3 L6.8 4.2 Z');
AT 11.35 UPDATE layers SET scale = 100 WHERE id = 'm5_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 11.4 UPDATE camera SET x = 270, y = 555, zoom = 1.0 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 11.80 UPDATE layers SET color = '#2563EB' WHERE id = 'm5_chk' WITH (duration = 0.2);

-- --- 6. Входящее: Грусть и Вина [13.6 с] + две реакции 😢 1 и 😔 1 ---
AT 12.1 UPDATE layers SET text = 'печатает...', color = '#2563EB' WHERE id = 'chat_stat';
AT 13.6 UPDATE layers SET text = 'онлайн', color = '#16A34A' WHERE id = 'chat_stat';

AT 13.6 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m6_bg', 'rect', 228, 844, 392, 116, '#FFFFFF', 20, 94);
AT 13.6 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
  ('m6_txt', 'text', 'Грусти нужна поддержка близких.\nВина просит исправить ошибку,\nизвиниться и вернуть баланс.', 'Rubik', 'left', 56, 816, 18, '#1E293B'),
  ('m6_tm',  'text', '21:20', 'Rubik', 'right', 404, 890, 13, '#94A3B8');
AT 13.6 UPDATE layers SET scale = 100 WHERE id = 'm6_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 13.7 UPDATE camera SET x = 270, y = 710, zoom = 1.0 WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);

AT 14.1 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m6_rx1_bg', 'rect', 88, 902, 68, 30, '#DBEAFE', 15, 60);
AT 14.1 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
  ('m6_rx1_tx', 'text', '😢 1', 'Rubik', 'center', 88, 907, 14, '#1D4ED8', 60);
AT 14.1 UPDATE layers SET scale = 118 WHERE id IN ('m6_rx1_bg', 'm6_rx1_tx') WITH (duration = 0.2, ease = 'out');
AT 14.3 UPDATE layers SET scale = 100 WHERE id IN ('m6_rx1_bg', 'm6_rx1_tx') WITH (duration = 0.18);

AT 14.3 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
  ('m6_rx2_bg', 'rect', 164, 902, 68, 30, '#D1FAE5', 15, 60);
AT 14.3 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
('m6_rx2_tx', 'text', '😔 1', 'Rubik', 'center', 164, 907, 14, '#047857', 60);
AT 14.3 UPDATE layers SET scale = 118 WHERE id IN ('m6_rx2_bg', 'm6_rx2_tx') WITH (duration = 0.2, ease = 'out');
AT 14.5 UPDATE layers SET scale = 100 WHERE id IN ('m6_rx2_bg', 'm6_rx2_tx') WITH (duration = 0.18);
-- --- 7. Исходящее: Стыд [17.15 с] ---
AT 16.2 UPDATE layers SET text = 'А если хочется спрятаться?', color = '#0F172A' WHERE id = 'inp_txt';
AT 17.0 UPDATE layers SET scale = 90 WHERE id = 'send_btn' WITH (duration = 0.12, ease = 'out');
AT 17.12 UPDATE layers SET scale = 100 WHERE id = 'send_btn' WITH (duration = 0.15);
AT 17.12 UPDATE layers SET text = 'Сообщение...', color = '#94A3B8' WHERE id = 'inp_txt';
AT 17.15 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m7_bg', 'rect', 344, 974, 328, 86, '#DBEAFE', 20, 94);
AT 17.15 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
('m7_txt', 'text', 'А если хочется просто\nисчезнуть и спрятаться?', 'Rubik', 'left', 204, 956, 18, '#1E293B'),
('m7_tm',  'text', '21:20', 'Rubik', 'right', 488, 1006, 13, '#64748B');
AT 17.15 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('m7_chk', 'path', 440, 1001, 18, 11, '#64748B', 'M0 5.5 L4.2 9.8 L12.5 1.2 L11.2 0 L4.2 7.3 L1.3 4.2 Z M5.5 5.5 L9.7 9.8 L18 1.2 L16.7 0 L9.7 7.3 L6.8 4.2 Z');
AT 17.15 UPDATE layers SET scale = 100 WHERE id = 'm7_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 17.2 UPDATE camera SET x = 270, y = 825, zoom = 1.0 WITH (duration = 0.8, ease = [0.22, 1, 0.36, 1]);
AT 17.60 UPDATE layers SET color = '#2563EB' WHERE id = 'm7_chk' WITH (duration = 0.2);
-- --- 8. Входящее: Стыд [19.4 с] + реакция 🙈 1 [19.9 с] ---
AT 17.9 UPDATE layers SET text = 'печатает...', color = '#2563EB' WHERE id = 'chat_stat';
AT 19.4 UPDATE layers SET text = 'онлайн', color = '#16A34A' WHERE id = 'chat_stat';
AT 19.4 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m8_bg', 'rect', 228, 1094, 392, 116, '#FFFFFF', 20, 94);
AT 19.4 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
('m8_txt', 'text', 'Это стыд. Ему нужно принятие.\nНе прячься в тишине —\nпоможет озвучить свои чувства.', 'Rubik', 'left', 56, 1066, 18, '#1E293B'),
('m8_tm',  'text', '21:21', 'Rubik', 'right', 404, 1140, 13, '#94A3B8');
AT 19.4 UPDATE layers SET scale = 100 WHERE id = 'm8_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 19.5 UPDATE camera SET x = 270, y = 955, zoom = 1.0 WITH (duration = 0.9, ease = [0.22, 1, 0.36, 1]);
AT 19.9 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m8_rx_bg', 'rect', 88, 1152, 68, 30, '#EDE9FE', 15, 60);
AT 19.9 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
('m8_rx_tx', 'text', '🙈 1', 'Rubik', 'center', 88, 1157, 14, '#6D28D9', 60);
AT 19.9 UPDATE layers SET scale = 118 WHERE id IN ('m8_rx_bg', 'm8_rx_tx') WITH (duration = 0.2, ease = 'out');
AT 20.1 UPDATE layers SET scale = 100 WHERE id IN ('m8_rx_bg', 'm8_rx_tx') WITH (duration = 0.18);
-- --- 9. Благодарность пользователя [22.65 с] ---
AT 21.8 UPDATE layers SET text = 'Сохранил как шпаргалку 🙏', color = '#0F172A' WHERE id = 'inp_txt';
AT 22.5 UPDATE layers SET scale = 90 WHERE id = 'send_btn' WITH (duration = 0.12, ease = 'out');
AT 22.62 UPDATE layers SET scale = 100 WHERE id = 'send_btn' WITH (duration = 0.15);
AT 22.62 UPDATE layers SET text = 'Сообщение...', color = '#94A3B8' WHERE id = 'inp_txt';
AT 22.65 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m9_bg', 'rect', 338, 1222, 340, 66, '#DBEAFE', 20, 94);
AT 22.65 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
('m9_txt', 'text', 'Сохранил как шпаргалку 🙏', 'Rubik', 'left', 192, 1218, 18, '#1E293B'),
('m9_tm',  'text', '21:21', 'Rubik', 'right', 488, 1242, 13, '#64748B');
AT 22.65 INSERT INTO layers (id, type, x, y, width, height, color, d) VALUES
('m9_chk', 'path', 440, 1237, 18, 11, '#64748B', 'M0 5.5 L4.2 9.8 L12.5 1.2 L11.2 0 L4.2 7.3 L1.3 4.2 Z M5.5 5.5 L9.7 9.8 L18 1.2 L16.7 0 L9.7 7.3 L6.8 4.2 Z');
AT 22.65 UPDATE layers SET scale = 100 WHERE id = 'm9_bg' WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 22.7 UPDATE camera SET x = 270, y = 1020, zoom = 1.0 WITH (duration = 0.75, ease = [0.22, 1, 0.36, 1]);
AT 23.10 UPDATE layers SET color = '#2563EB' WHERE id = 'm9_chk' WITH (duration = 0.2);
-- --- 10. Финальное CTA-сообщение от «Между встречами» [25.0 с] ---
AT 23.6 UPDATE layers SET text = 'печатает...', color = '#2563EB' WHERE id = 'chat_stat';
AT 25.0 UPDATE layers SET text = 'онлайн', color = '#16A34A' WHERE id = 'chat_stat';
AT 25.0 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m10_bg',  'rect', 228, 1354, 392, 148, '#FFFFFF', 20, 94),
('m10_btn', 'rect', 228, 1384, 348, 42,  '#2563EB', 12, 94);
AT 25.0 INSERT INTO layers (id, type, text, font, align, x, y, size, color) VALUES
('m10_txt',   'text', 'Больше разборов — в профиле.\nПодпишись, чтобы не потерять!', 'Rubik', 'left', 56, 1310, 18, '#1E293B'),
('m10_btn_t', 'text', 'Открыть @btwn_sessions →', 'Rubik', 'center', 228, 1390, 15, '#FFFFFF'),
('m10_tm',    'text', '21:22', 'Rubik', 'right', 404, 1418, 13, '#94A3B8');
AT 25.0 UPDATE layers SET scale = 100 WHERE id IN ('m10_bg', 'm10_btn') WITH (duration = 0.25, ease = [0.22, 1, 0.36, 1]);
AT 25.1 UPDATE camera SET x = 270, y = 1135, zoom = 1.0 WITH (duration = 0.85, ease = [0.22, 1, 0.36, 1]);
-- Реакция ❤️ 1 на CTA-сообщение + мягкая пульсация кнопки [25.5 с]
AT 25.5 INSERT INTO layers (id, type, x, y, width, height, color, radius, scale) VALUES
('m10_rx_bg', 'rect', 88, 1428, 68, 30, '#FEE2E2', 15, 60);
AT 25.5 INSERT INTO layers (id, type, text, font, align, x, y, size, color, scale) VALUES
('m10_rx_tx', 'text', '❤️ 1', 'Rubik', 'center', 88, 1433, 14, '#DC2626', 60);
AT 25.5 UPDATE layers SET scale = 118 WHERE id IN ('m10_rx_bg', 'm10_rx_tx') WITH (duration = 0.2, ease = 'out');
AT 25.7 UPDATE layers SET scale = 100 WHERE id IN ('m10_rx_bg', 'm10_rx_tx') WITH (duration = 0.18);
AT 26.2 UPDATE layers SET scale = 104 WHERE id = 'm10_btn' WITH (duration = 0.45, ease = 'inOut', repeat = 2, yoyo = true);
-- ============================================================================
-- 3. САМЫЕ ВЕРХНИЕ СЛОИ (В КОНЦЕ ФАЙЛА -> РЕНДЕРЯТСЯ ПОВЕРХ ВСЕГО)
-- Фиксированная верхняя шапка мессенджера и нижняя панель ввода
-- ============================================================================
INSERT INTO layers (id, type, fixed, x, y, width, height, color, radius, opacity) VALUES
('hdr_bg',      'rect',    true, 270, 58,  540, 116, '#FFFFFF', 0,  100),
('hdr_line',    'rect',    true, 270, 116, 540, 1,   '#E2E8F0', 0,  100),
('ava_bg',      'ellipse', true, 114, 82,  46,  46,  '#2563EB', 0,  100),
('ava_dot_rim', 'ellipse', true, 131, 99,  15,  15,  '#FFFFFF', 0,  100),
('ava_dot',     'ellipse', true, 131, 99,  11,  11,  '#16A34A', 0,  100),
('sb_sig1',     'rect',    true, 444, 25,  3,   5,   '#0F172A', 1,  100),
('sb_sig2',     'rect',    true, 449, 23,  3,   7,   '#0F172A', 1,  100),
('sb_sig3',     'rect',    true, 454, 21,  3,   9,   '#0F172A', 1,  100),
('sb_sig4',     'rect',    true, 459, 19,  3,   11,  '#0F172A', 1,  100),
('sb_bat',      'rect',    true, 494, 22,  26,  13,  '#0F172A', 3,  100),
('sb_tip',      'rect',    true, 508, 22,  2,   5,   '#64748B', 1,  100),
('ftr_bg',      'rect',    true, 270, 916, 540, 88,  '#FFFFFF', 0,  100),
('ftr_line',    'rect',    true, 270, 872, 540, 1,   '#E2E8F0', 0,  100),
('inp_box',     'rect',    true, 260, 912, 376, 46,  '#F1F5F9', 23, 100),
('send_btn',    'ellipse', true, 492, 912, 46,  46,  '#2563EB', 0,  100);
INSERT INTO layers (id, type, fixed, x, y, width, height, color, opacity, d) VALUES
('ico_back',  'path', true, 28,  82,  11, 18, '#2563EB', 100, 'M11 0 L0 9 L11 18 L11 14.5 L4.2 9 L11 3.5 Z'),
('ico_phone', 'path', true, 496, 82,  20, 20, '#2563EB', 100, 'M4 1 L8 1 L10 6 L7 8 C8.5 11 10 12.5 13 14 L15 11 L20 13 L20 17 C20 19 18 20 16 20 C7 19.5 0.5 13 0 4 C0 2 1 1 4 1 Z'),
('ico_clip',  'path', true, 36,  912, 18, 20, '#64748B', 100, 'M14 4 V14 C14 17.5 11 20 7.5 20 C4 20 1 17.5 1 14 V5 C1 2.5 3 1 5.5 1 C8 1 10 2.5 10 5 V13 C10 14.5 9 15.5 7.5 15.5 C6 15.5 5 14.5 5 13 V5 H7 V13 C7 13.5 7.2 13.8 7.5 13.8 C7.8 13.8 8 13.5 8 13 V5 C8 3.6 6.9 2.8 5.5 2.8 C4.1 2.8 3 3.6 3 5 V14 C3 16.4 5 18.2 7.5 18.2 C10 18.2 12 16.4 12 14 V4 Z'),
('ico_smile', 'path', true, 420, 912, 20, 20, '#64748B', 100, 'M10 0 A10 10 0 1 0 10 20 A10 10 0 1 0 10 0 Z M10 2 A8 8 0 1 1 10 18 A8 8 0 1 1 10 2 Z M6.5 7.5 A1.2 1.2 0 1 0 6.6 7.5 Z M13.5 7.5 A1.2 1.2 0 1 0 13.6 7.5 Z M6 12 C7 14 13 14 14 12 L15.4 13 C13.8 15.8 6.2 15.8 4.6 13 Z'),
('ico_send',  'path', true, 493, 912, 20, 18, '#FFFFFF', 100, 'M0 0 L20 9 L0 18 L3 10.5 L13 9 L3 7.5 Z');
INSERT INTO layers (id, type, fixed, text, font, align, x, y, size, color, opacity) VALUES
('sb_time',   'text', true, '21:21',           'Rubik', 'center', 48,  26,  14, '#0F172A', 100),
('sb_bat_tx', 'text', true, '94',              'Rubik', 'center', 494, 26,  10, '#FFFFFF', 100),
('hdr_cnt',   'text', true, '12',              'Rubik', 'center', 56,  87,  17, '#2563EB', 100),
('ava_ini',   'text', true, 'МВ',              'Rubik', 'center', 114, 87,  17, '#FFFFFF', 100),
('chat_name', 'text', true, 'Между встречами', 'Rubik', 'left',   148, 76,  18, '#0F172A', 100),
('chat_stat', 'text', true, 'онлайн',          'Rubik', 'left',   148, 98,  14, '#16A34A', 100),
('inp_txt',   'text', true, 'Сообщение...',    'Rubik', 'left',   92,  917, 16, '#94A3B8', 100);
