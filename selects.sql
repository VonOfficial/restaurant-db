--Информация о заказах

SELECT 
    o.id AS order_id,
    c.full_name AS client,
    w.full_name AS waiter,
    m.name AS dish,
    oi.quantity,
    o.order_time
FROM orders o
JOIN client c ON o.client_id = c.id
JOIN waiter w ON o.waiter_id = w.id
JOIN order_items oi ON o.id = oi.order_id
JOIN menu m ON oi.menu_id = m.id
ORDER BY o.id;


--История заказов клиентов

SELECT 
    c.full_name,
    o.id,
    o.total_price,
    o.order_time
FROM client c
JOIN orders o ON c.id = o.client_id;