
TRUNCATE TABLE 
    order_items, 
    orders, 
    supplies, 
    games, 
    suppliers, 
    clients, 
    employees 
RESTART IDENTITY CASCADE;

INSERT INTO employees (full_name, position) VALUES
('Иванов Алексей Петрович', 'Старший продавец'),
('Смирнова Елена Сергеевна', 'Продавец-консультант'),
('Кузнецов Дмитрий Андреевич', 'Продавец-консультант'),
('Попова Анна Викторовна', 'Кассир-консультант'),
('Васильев Игорь Николаевич', 'Продавец-консультант'),
('Петрова Мария Олеговна', 'Администратор зала'),
('Соколов Артём Павлович', 'Продавец-консультант'),
('Михайлова Ольга Ивановна', 'Продавец-консультант'),
('Новиков Максим Юрьевич', 'Кладовщик-приёмщик'),
('Фёдорова Татьяна Алексеевна', 'Продавец-консультант'),
('Морозов Кирилл Денисович', 'Продавец-консультант'),
('Волкова Наталья Владимировна', 'Продавец-консультант'),
('Алексеев Роман Евгеньевич', 'Продавец-консультант'),
('Лебедева Светлана Сергеевна', 'Кассир-консультант'),
('Семёнов Денис Игоревич', 'Продавец-консультант'),
('Егорова Юлия Дмитриевна', 'Продавец-консультант'),
('Павлов Андрей Михайлович', 'Продавец-консультант'),
('Козлова Екатерина Андреевна', 'Продавец-консультант'),
('Степанов Владислав Олегович', 'Стажёр'),
('Николаева Дарья Романовна', 'Стажёр');

INSERT INTO clients (full_name, card_number) VALUES
('Абрамов Сергей', 'CARD-0001'),
('Белова Ирина', 'CARD-0002'),
('Власов Павел', 'CARD-0003'),
('Громова Алина', 'CARD-0004'),
('Данилов Олег', 'CARD-0005'),
('Ершова Ксения', 'CARD-0006'),
('Жуков Антон', 'CARD-0007'),
('Зайцева Вероника', 'CARD-0008'),
('Ильин Георгий', 'CARD-0009'),
('Калинина Марина', 'CARD-0010'),
('Лазарев Тимур', 'CARD-0011'),
('Медведева Полина', 'CARD-0012'),
('Назаров Руслан', 'CARD-0013'),
('Орлова Валерия', 'CARD-0014'),
('Прохоров Глеб', 'CARD-0015'),
('Романова Алиса', 'CARD-0016'),
('Савин Никита', 'CARD-0017'),
('Тарасова Диана', 'CARD-0018'),
('Ушаков Борис', 'CARD-0019'),
('Фролова Кристина', 'CARD-0020');

INSERT INTO games (title, price, stock_qty) VALUES
('Каркассон', 2490.00, 15),
('Колонизаторы (Catan)', 3990.00, 10),
('Билет на поезд: Европа', 4490.00, 8),
('Манчкин', 1490.00, 25),
('Имаджинариум', 2290.00, 18),
('Бэнг!', 1290.00, 20),
('Цитадели', 1790.00, 14),
('Эволюция', 2190.00, 9),
('Шакал: Архипелаг', 2990.00, 7),
('Дженга Классическая', 1590.00, 22),
('Уно (UNO)', 690.00, 40),
('Монополия Классическая', 3290.00, 12),
('Бункер', 2790.00, 11),
('Мафия: Вся семья в сборе', 1390.00, 16),
('Кодовые имена (Codenames)', 1990.00, 19),
('Азул (Azul)', 4290.00, 6),
('7 Чудес', 4590.00, 5),
('Ужас Аркхэма', 5990.00, 2),
('Дюна: Империя', 6490.00, 0),
('Неизвестный прототип (новинка)', 1000.00, 3);

INSERT INTO suppliers (company_name, contact_info) VALUES
('Мир Хобби Дистрибуция', 'opt@hobbyworld.ru'),
('Стиль Жизни', '+7 (495) 111-22-33'),
('Гага Трейд', 'sales@gaga.ru'),
('Лавка Игр Опт', '+7 (495) 222-33-44'),
('Звезда Настолки', 'info@zvezda.org.ru'),
('Эврикус', '+7 (495) 333-44-55'),
('Геменот', 'zakaz@gemenot.ru'),
('Правильные Игры', '+7 (495) 444-55-66'),
('Космодром Геймс', 'b2b@cosmodrome.games'),
('Фабрика Игр', '+7 (495) 555-66-77'),
('Магеллан', 'opt@magellan.ru'),
('Банда Умников', '+7 (812) 666-77-88'),
('Простые Правила', 'order@prostyepravila.ru'),
('Игровед Опт', '+7 (495) 777-88-99'),
('Crowd Games Опт', 'partners@crowdgames.ru'),
('Choo Choo Games', 'opt@choochoogames.ru'),
('Низа Гамс', '+7 (343) 888-99-00'),
('BoardZeppelin', 'sales@boardzeppelin.ru'),
('Минск Игры Импорт', '+375 (29) 123-45-67'),
('Локальный автор игр', NULL);

INSERT INTO orders (client_id, employee_id, created_at, status) VALUES
(1, 1, '2026-11-01 00:00:00', 'Выдан'),
(2, 1, '2026-11-01 14:30:00', 'Выдан'),
(3, 1, '2026-11-03 16:00:00', 'Выдан'),
(4, 1, '2026-11-05 12:20:00', 'Выдан'),
(5, 1, '2026-11-08 18:45:00', 'Выдан'),
(6, 1, '2026-11-10 11:10:00', 'Выдан'),
(7, 1, '2026-11-12 19:05:00', 'Выдан'),
(8, 1, '2026-11-14 15:40:00', 'Выдан'),
(9, 2, '2026-11-15 13:00:00', 'Выдан'),
(10, 2, '2026-11-17 17:25:00', 'Выдан'),
(11, 2, '2026-11-19 10:50:00', 'Выдан'),
(12, 3, '2026-11-20 14:15:00', 'Выдан'),
(13, 4, '2026-11-22 16:30:00', 'Выдан'),
(14, 5, '2026-11-24 12:00:00', 'Выдан'),
(15, 6, '2026-11-25 18:10:00', 'Выдан'),
(16, 7, '2026-11-27 11:45:00', 'Выдан'),
(17, 8, '2026-11-28 19:30:00', 'Выдан'),
(18, 9, '2026-11-30 15:20:00', 'Выдан'),
(19, 10, '2026-12-01 00:00:00', 'Оформлен'),
(20, 11, '2026-12-01 12:30:00', 'Оформлен');

INSERT INTO order_items (order_id, game_id, quantity, unit_price) VALUES
(1, 1, 1, 2490.00),
(1, 11, 2, 690.00),
(2, 2, 1, 3990.00),
(3, 3, 1, 4490.00),
(4, 4, 2, 1490.00),
(5, 5, 1, 2290.00),
(6, 6, 1, 1290.00),
(7, 7, 1, 1790.00),
(8, 8, 1, 2190.00),
(9, 9, 1, 2990.00),
(10, 10, 2, 1590.00),
(11, 12, 1, 3290.00),
(12, 13, 1, 2790.00),
(13, 14, 1, 1390.00),
(14, 15, 1, 1990.00),
(15, 16, 1, 4290.00),
(16, 17, 1, 4590.00),
(17, 18, 1, 5990.00),
(18, 19, 1, 6490.00),
(19, 1, 1, 2490.00);

INSERT INTO supplies (supplier_id, game_id, quantity, supply_date) VALUES
(1, 1, 10, '2026-10-25'),
(1, 2, 8, '2026-10-25'),
(1, 4, 15, '2026-10-26'),
(2, 3, 6, '2026-10-27'),
(2, 7, 10, '2026-10-27'),
(3, 15, 12, '2026-10-28'),
(3, 16, 5, '2026-10-28'),
(4, 17, 5, '2026-10-29'),
(5, 5, 10, '2026-11-01'),
(6, 8, 8, '2026-11-02'),
(7, 9, 6, '2026-11-04'),
(8, 13, 10, '2026-11-05'),
(9, 6, 12, '2026-11-07'),
(10, 10, 15, '2026-11-10'),
(11, 14, 10, '2026-11-12'),
(12, 11, 25, '2026-11-15'),
(13, 12, 8, '2026-11-18'),
(14, 18, 3, '2026-11-20'),
(15, 19, 2, '2026-11-22'),
(1, 1, 5, '2026-12-01');

SELECT 'employees' AS table_name, COUNT(*) AS row_count FROM employees
UNION ALL SELECT 'clients', COUNT(*) FROM clients
UNION ALL SELECT 'games', COUNT(*) FROM games
UNION ALL SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'supplies', COUNT(*) FROM supplies;


--Дз 3

-- -- 01. СПИСОК ИЗ СВЯЗАННЫХ ТАБЛИЦ (Последние заказы клиентов)
-- -- Что показывает сотруднику: список заказов с ФИО покупателя, номером карты, ФИО продавца и статусом.
-- -- Входные значения: ограничение вывода LIMIT 10.
-- -- Ожидаемый результат: до 10 строк, отсортированных от самых свежих заказов к старым, а при совпадении даты — по убыванию id заказа.
-- SELECT
--     o.id AS order_id,
--     o.created_at,
--     o.status,
--     c.full_name AS client_name,
--     c.card_number,
--     e.full_name AS seller_name
-- FROM orders o
-- JOIN clients c ON o.client_id = c.id
-- JOIN employees e ON o.employee_id = e.id
-- ORDER BY o.created_at DESC, o.id DESC
-- LIMIT 10;


-- -- 02. ПОИСК ПО ТЕКСТУ С ФИЛЬТРОМ (Два набора входных значений)
-- -- Набор 1: Ищем игры со словом «Каркассон», которые есть в наличии на складе.
-- -- Входные значения: title ILIKE '%Каркассон%' и stock_qty > 0.
-- -- Ожидаемый результат: 1 строка — игра «Каркассон» (остаток 15 шт.).
-- SELECT id, title, price, stock_qty
-- FROM games
-- WHERE title ILIKE '%Каркассон%'
--   AND stock_qty > 0;

-- -- Набор 2: Ищем игры со словом «Дюна», которые есть в наличии на складе.
-- -- Входные значения: title ILIKE '%Дюна%' и stock_qty > 0.
-- -- Ожидаемый результат: 0 строк (пустой результат), так как «Дюна: Империя» есть в каталоге, но её остаток равен 0 (закончилась).
-- SELECT id, title, price, stock_qty
-- FROM games
-- WHERE title ILIKE '%Дюна%'
--   AND stock_qty > 0;


-- -- 03. КАРТОЧКА ЗАПИСИ ИЛИ СПИСОК ОПЕРАЦИЙ (Вычисляемый столбец, CASE, IS NULL, COALESCE)
-- -- Запрос 3.1: Список позиций в заказах с расчётом стоимости и понятным статусом заказа
-- -- Что показывает сотруднику: состав заказов с вычисляемой суммой по каждой игре (quantity * unit_price) и понятным текстовым пояснением статуса заказа через CASE.
-- -- Ожидаемый результат: список всех проданных позиций с итоговой суммой по каждой строке и расшифровкой статуса.
-- SELECT
--     o.id AS order_id,
--     g.title AS game_title,
--     oi.quantity,
--     oi.unit_price,
--     (oi.quantity * oi.unit_price) AS total_price,
--     CASE o.status
--         WHEN 'Оформлен' THEN 'Ожидает выдачи покупателю'
--         WHEN 'Выдан' THEN 'Заказ закрыт и выдан'
--         ELSE 'Неизвестный статус'
--     END AS status_description
-- FROM order_items oi
-- JOIN orders o ON oi.order_id = o.id
-- JOIN games g ON oi.game_id = g.id
-- ORDER BY o.id ASC, oi.id ASC;

-- -- Запрос 3.2: Список поставщиков без указанных контактов (IS NULL) и подстановка текста (COALESCE)
-- -- Что показывает сотруднику: находит поставщиков с незаполненными контактами и заменяет NULL на понятную подсказку.
-- -- Ожидаемый результат: 1 строка — «Локальный автор игр» с текстом «Контакты не указаны».
-- SELECT
--     id,
--     company_name,
--     COALESCE(contact_info, 'Контакты не указаны') AS contact_display
-- FROM suppliers
-- WHERE contact_info IS NULL;

--Дз 4

-- ОТЧЁТ 1. ИТОГИ ЗА ПЕРИОД (DATE_TRUNC, GROUP BY, HAVING)
-- Вопрос: Какие продавцы оформили не менее 3 заказов за ноябрь 2026 года?
-- Проверка границ периода:
--   Условие: o.created_at >= '2026-11-01 00:00:00' AND o.created_at < '2026-12-01 00:00:00'.
--   Заказ № 1 от '2026-11-01 00:00:00' (Иванов А.П.) включён в расчёт (итого 8 заказов).
--   Заказ № 19 от '2026-12-01 00:00:00' (Фёдорова Т.А.) исключён из выборки.
-- Контрольный результат: 2 строки — Иванов Алексей Петрович (8) и Смирнова Елена Сергеевна (3).
SELECT
    e.full_name AS seller,
    DATE_TRUNC('month', o.created_at) AS sales_month,
    COUNT(*) AS orders_count
FROM orders o
JOIN employees e ON o.employee_id = e.id
WHERE o.created_at >= '2026-11-01 00:00:00'
  AND o.created_at < '2026-12-01 00:00:00'
GROUP BY e.full_name, sales_month
HAVING COUNT(*) >= 3
ORDER BY orders_count DESC;

-- ОТЧЁТ 2. СРОКИ И ДАВНОСТЬ ПОСТАВОК (Арифметика дат и простой подзапрос)
-- Вопрос: Какие поставки к контрольной дате '2026-12-01' были сделаны раньше среднего срока по всем поставкам (то есть имеют давность выше средней)?
-- Проверка расчёта (контрольная дата '2026-12-01'):
-- Средний срок по всем 20 поставкам до '2026-12-01' составляет ~24.8 дня.
-- Для поставки № 1 (Каркассон, '2026-10-25'): 2026-12-01 - 2026-10-25 = 37 дней (> 24.8).
-- Контрольный результат: 9 поставок с давностью от 27 до 37 дней.
-- ВЫБОР ДЛЯ ДЗ 7: Эта таблица будет показана на странице закупок в ДЗ 7.
SELECT
    s.id AS supply_id,
    g.title AS game,
    s.supply_date,
    (DATE '2026-12-01' - s.supply_date) AS days_passed
FROM supplies s
JOIN games g ON s.game_id = g.id
WHERE s.supply_date <= DATE '2026-12-01'
  AND (DATE '2026-12-01' - s.supply_date) > (
      SELECT AVG(DATE '2026-12-01' - supply_date)
      FROM supplies
      WHERE supply_date <= DATE '2026-12-01'
  )
ORDER BY days_passed DESC;

-- ОТЧЁТ 3. ОБЩАЯ ЛЕНТА СОБЫТИЙ СКЛАДА (UNION ALL)
-- Вопрос: Как посмотреть общую хронологическую ленту поставок и заказов?
-- Контрольный результат: 40 строк (20 поставок + 20 заказов), видны события обоих типов.
SELECT
    supply_date::timestamp AS event_time,
    'Поставка' AS event_type,
    game_id AS item_id
FROM supplies

UNION ALL

SELECT
    created_at AS event_time,
    'Заказ' AS event_type,
    id AS item_id
FROM orders

ORDER BY event_time DESC;

--Дз 5


-- СЦЕНАРИЙ А. УСПЕШНАЯ ТРАНЗАКЦИЯ (COMMIT)

-- 01. Проверка ДО начала (смотрим последние заказы и остаток игры id=1)
SELECT * FROM orders ORDER BY id DESC LIMIT 2;
SELECT id, title, stock_qty FROM games WHERE id = 1;

-- 02. Выполнение транзакции (id заказа присваивается автоматически через SERIAL)
BEGIN;

INSERT INTO orders (client_id, employee_id, created_at, status)
VALUES (1, 2, NOW(), 'Оформлен')
RETURNING id;

INSERT INTO order_items (order_id, game_id, quantity, unit_price)
VALUES (21, 1, 2, 2490.00);

UPDATE games
SET stock_qty = stock_qty - 2
WHERE id = 1;

COMMIT;

-- 03. Проверка ПОСЛЕ COMMIT (появился заказ 21, позиция в нём, остаток игры id=1 стал 13)
SELECT * FROM orders WHERE id = 21;
SELECT * FROM order_items WHERE order_id = 21;
SELECT id, title, stock_qty FROM games WHERE id = 1;

-- СЦЕНАРИЙ Б. ОШИБКА И ОТКАТ (ROLLBACK)

-- 01. Проверка ДО начала (смотрим последний заказ и остаток игры id=2)
SELECT * FROM orders ORDER BY id DESC LIMIT 2;
SELECT id, title, stock_qty FROM games WHERE id = 2;

-- 02. Старт транзакции и первый успешный шаг (id заказа генерируется автоматически)
BEGIN;

INSERT INTO orders (client_id, employee_id, created_at, status)
VALUES (2, 2, NOW(), 'Оформлен')
RETURNING id;

-- 03. Проверка ВНУТРИ транзакции (в текущей сессии новый заказ с id=22 уже виден)
SELECT * FROM orders WHERE id = 22;

-- 04. Второй шаг с ОШИБКОЙ (добавляем несуществующую игру game_id = 999)
INSERT INTO order_items (order_id, game_id, quantity, unit_price)
VALUES (22, 999, 1, 3990.00);

-- 05. Откат транзакции после ошибки
ROLLBACK;

-- 06. Проверка ПОСЛЕ ROLLBACK (заказа 22 нет, база вернулась в исходное состояние)
SELECT * FROM orders WHERE id = 22;
SELECT * FROM order_items WHERE order_id = 22;
SELECT id, title, stock_qty FROM games WHERE id = 2;


--Дз 6

-- -- 01. Увеличиение набора данных в таблице orders
-- INSERT INTO orders (client_id, employee_id, created_at, status)
-- SELECT
--     (i % 20) + 1,
--     (i % 20) + 1,
--     TIMESTAMP '2026-01-01 00:00:00' + (i || ' minutes')::interval,
--     'Выдан'
-- FROM generate_series(1, 50000) AS i;
-- ANALYZE orders;
-- -- 02. Замер ДО добавления индекса
-- EXPLAIN ANALYZE
-- SELECT
--     e.full_name AS seller,
--     DATE_TRUNC('month', o.created_at) AS sales_month,
--     COUNT(*) AS orders_count
-- FROM orders o
-- JOIN employees e ON o.employee_id = e.id
-- WHERE o.created_at >= '2026-11-01 00:00:00'
--   AND o.created_at < '2026-12-01 00:00:00'
-- GROUP BY e.full_name, sales_month
-- HAVING COUNT(*) >= 3;
-- -- 03. Создание индекса по дате заказа
-- CREATE INDEX idx_orders_created_at ON orders(created_at);
-- ANALYZE orders;
-- -- 04. Замер ПОСЛЕ добавления индекса
-- EXPLAIN ANALYZE
-- SELECT
--     e.full_name AS seller,
--     DATE_TRUNC('month', o.created_at) AS sales_month,
--     COUNT(*) AS orders_count
-- FROM orders o
-- JOIN employees e ON o.employee_id = e.id
-- WHERE o.created_at >= '2026-11-01 00:00:00'
--   AND o.created_at < '2026-12-01 00:00:00'
-- GROUP BY e.full_name, sales_month
-- HAVING COUNT(*) >= 3;