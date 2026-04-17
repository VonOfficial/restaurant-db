CREATE OR REPLACE PROCEDURE prc_ClearAllTables()
LANGUAGE plpgsql
AS $$
BEGIN
DELETE FROM order_items;
DELETE FROM orders;
DELETE FROM menu;
DELETE FROM waiter;
DELETE FROM client;
END;
$$;