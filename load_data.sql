CREATE OR REPLACE PROCEDURE prc_LoadSampleData()
LANGUAGE plpgsql
AS $$
BEGIN

-- Клиенты
INSERT INTO client (full_name, passport, card_number)
VALUES 
('Иванов Иван Иванович', 'AB1234567', '1111222233334444'),
('Петров Петр Петрович', 'CD7654321', '5555666677778888');

-- Официанты
INSERT INTO waiter (full_name)
VALUES 
('Сидоров Алексей'),
('Кузнецова Мария');

-- Меню
INSERT INTO menu (name, price)
VALUES 
('Пицца', 10),
('Суп', 5),
('Салат', 7);

-- Заказы
INSERT INTO orders (client_id, waiter_id, order_time, total_price)
VALUES 
(1, 1, NOW(), 15),
(2, 2, NOW(), 7);

-- Позиции заказа
INSERT INTO order_items (order_id, menu_id, quantity, status)
VALUES 
(1, 1, 1, 'готовится'),
(1, 2, 1, 'готовится'),
(2, 3, 1, 'готовится');

END;
$$;