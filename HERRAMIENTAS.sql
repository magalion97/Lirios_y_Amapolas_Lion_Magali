-- Entrega Final -- 
-- Lirios & Amapolas -- 
-- ======================================
-- Creación de Vistas, Funciones, Stored Procedures y Triggers
-- ======================================
USE lirios_amapolas;

-- Limpieza opcional
DROP VIEW IF EXISTS vw_productos_stock;
DROP VIEW IF EXISTS vw_pedidos_detalle;
DROP VIEW IF EXISTS vw_pedidos_totales;
DROP VIEW IF EXISTS vw_ventas_por_cliente;
DROP VIEW IF EXISTS vw_kardex_producto;

DROP FUNCTION IF EXISTS fn_total_pedido;
DROP FUNCTION IF EXISTS fn_stock_disponible;
DROP FUNCTION IF EXISTS fn_normalizar_telefono;

DROP PROCEDURE IF EXISTS sp_crear_pedido;
DROP PROCEDURE IF EXISTS sp_agregar_item;
DROP PROCEDURE IF EXISTS sp_confirmar_pedido;
DROP PROCEDURE IF EXISTS sp_cancelar_pedido;
DROP PROCEDURE IF EXISTS sp_registrar_compra;

DROP TRIGGER IF EXISTS detalle_pedido_BEFORE_INSERT;
DROP TRIGGER IF EXISTS detalle_pedido_AFTER_INSERT;
DROP TRIGGER IF EXISTS detalle_pedido_BEFORE_UPDATE;
DROP TRIGGER IF EXISTS detalle_pedido_AFTER_UPDATE;
DROP TRIGGER IF EXISTS detalle_pedido_AFTER_DELETE;
DROP TRIGGER IF EXISTS detalle_compra_AFTER_INSERT;

-- =========================
-- VISTAS
-- =========================

CREATE VIEW vw_productos_stock AS
SELECT
  p.id_producto,
  p.nombre,
  p.descripcion,
  p.precio,
  p.cantidad AS stock,
  CASE
    WHEN p.cantidad = 0 THEN 'SIN STOCK'
    WHEN p.cantidad <= 5 THEN 'BAJO'
    ELSE 'OK'
  END AS estado_stock
FROM producto p;

CREATE VIEW vw_pedidos_detalle AS
SELECT
  pe.id_pedido,
  pe.fecha,
  pe.estado,
  c.id_cliente,
  CONCAT(c.nombre,' ',c.apellido) AS cliente,
  dp.id_producto,
  pr.nombre AS producto,
  dp.cantidad,
  dp.subtotal
FROM pedido pe
JOIN cliente c         ON c.id_cliente = pe.id_cliente
JOIN detalle_pedido dp ON dp.id_pedido = pe.id_pedido
JOIN producto pr       ON pr.id_producto = dp.id_producto;

CREATE VIEW vw_pedidos_totales AS
SELECT
  pe.id_pedido,
  pe.fecha,
  pe.estado,
  pe.id_cliente,
  COALESCE(SUM(dp.subtotal),0) AS total_pedido
FROM pedido pe
LEFT JOIN detalle_pedido dp ON dp.id_pedido = pe.id_pedido
GROUP BY pe.id_pedido, pe.fecha, pe.estado, pe.id_cliente;

CREATE VIEW vw_ventas_por_cliente AS
SELECT
  c.id_cliente,
  CONCAT(c.nombre,' ',c.apellido) AS cliente,
  COUNT(DISTINCT pe.id_pedido) AS pedidos_count,
  COALESCE(SUM(dp.subtotal),0) AS total_gastado
FROM cliente c
LEFT JOIN pedido pe ON pe.id_cliente = c.id_cliente AND pe.estado IN ('Confirmado','Enviado','Entregado')
LEFT JOIN detalle_pedido dp ON dp.id_pedido = pe.id_pedido
GROUP BY c.id_cliente, cliente;

CREATE VIEW vw_kardex_producto AS
SELECT
  co.fecha AS fecha_mov,
  dco.id_producto,
  p.nombre AS producto,
  'INGRESO' AS tipo_mov,
  dco.cantidad,
  dco.precio_unitario
FROM compra co
JOIN detalle_compra dco ON dco.id_compra = co.id_compra
JOIN producto p ON p.id_producto = dco.id_producto

UNION ALL

SELECT
  pe.fecha AS fecha_mov,
  dp.id_producto,
  p2.nombre AS producto,
  'EGRESO' AS tipo_mov,
  dp.cantidad,
  NULL AS precio_unitario
FROM pedido pe
JOIN detalle_pedido dp ON dp.id_pedido = pe.id_pedido
JOIN producto p2 ON p2.id_producto = dp.id_producto;

-- =========================
-- FUNCIONES
-- =========================

DELIMITER $$
CREATE FUNCTION fn_total_pedido(p_id_pedido INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
BEGIN
  DECLARE v_total DECIMAL(12,2);
  SELECT COALESCE(SUM(subtotal),0) INTO v_total
  FROM detalle_pedido
  WHERE id_pedido = p_id_pedido;
  RETURN v_total;
END$$

CREATE FUNCTION fn_stock_disponible(p_id_producto INT)
RETURNS INT
DETERMINISTIC
BEGIN
  DECLARE v_stock INT;
  SELECT cantidad INTO v_stock FROM producto WHERE id_producto = p_id_producto;
  RETURN COALESCE(v_stock,0);
END$$

CREATE FUNCTION fn_normalizar_telefono(p_telefono VARCHAR(100))
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
  RETURN REGEXP_REPLACE(p_telefono, '[^0-9]', '');
END$$
DELIMITER ;

-- =========================
-- STORED PROCEDURES
-- =========================

DELIMITER $$
CREATE PROCEDURE sp_crear_pedido(IN p_id_cliente INT, OUT p_id_pedido_out INT)
BEGIN
  INSERT INTO pedido (id_cliente, fecha, estado)
  VALUES (p_id_cliente, NOW(), 'Borrador');
  SET p_id_pedido_out = LAST_INSERT_ID();
END$$

CREATE PROCEDURE sp_agregar_item(IN p_id_pedido INT, IN p_id_producto INT, IN p_cantidad INT)
BEGIN
  DECLARE v_precio DECIMAL(12,2);
  DECLARE v_stock INT;
  SELECT precio, cantidad INTO v_precio, v_stock FROM producto WHERE id_producto = p_id_producto;
  IF v_stock IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Producto inexistente';
  END IF;
  IF p_cantidad <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cantidad inválida';
  END IF;
  IF v_stock < p_cantidad THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente';
  END IF;
  INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, subtotal)
  VALUES (p_id_pedido, p_id_producto, p_cantidad, p_cantidad * v_precio);
END$$

CREATE PROCEDURE sp_confirmar_pedido(IN p_id_pedido INT)
BEGIN
  IF (SELECT COUNT(*) FROM detalle_pedido WHERE id_pedido = p_id_pedido) = 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'El pedido no tiene ítems';
  END IF;
  UPDATE pedido
  SET total = (SELECT COALESCE(SUM(subtotal),0) FROM detalle_pedido WHERE id_pedido = p_id_pedido),
      estado = 'Confirmado'
  WHERE id_pedido = p_id_pedido;
END$$

CREATE PROCEDURE sp_cancelar_pedido(IN p_id_pedido INT)
BEGIN
  -- devolver stock
  UPDATE producto p
  JOIN detalle_pedido d ON d.id_producto = p.id_producto
  SET p.cantidad = p.cantidad + d.cantidad
  WHERE d.id_pedido = p_id_pedido;
  DELETE FROM detalle_pedido WHERE id_pedido = p_id_pedido;
  UPDATE pedido SET estado = 'Cancelado', total = 0 WHERE id_pedido = p_id_pedido;
END$$
DELIMITER $$

CREATE PROCEDURE sp_registrar_compra (
    IN p_id_proveedor INT,
    IN p_id_producto INT,
    IN p_cantidad INT,
    IN p_precio_unitario DECIMAL(10,2),
    OUT p_id_compra INT
)
BEGIN
    DECLARE v_subtotal DECIMAL(10,2);
    DECLARE v_total DECIMAL(10,2);

    -- Calcular subtotal
    SET v_subtotal = p_cantidad * p_precio_unitario;

    -- Insertar compra en COMPRA (por ahora TOTAL=0, se actualizará después)
    INSERT INTO COMPRA (ID_PROVEEDOR, FECHA, TOTAL, ESTADO)
    VALUES (p_id_proveedor, NOW(), 0, 'PENDIENTE');

    -- Obtener el ID de la compra recién creada
    SET p_id_compra = LAST_INSERT_ID();

    -- Insertar detalle de la compra
    INSERT INTO DETALLE_COMPRA (ID_COMPRA, ID_PRODUCTO, CANTIDAD, PRECIO_UNITARIO, SUBTOTAL)
    VALUES (p_id_compra, p_id_producto, p_cantidad, p_precio_unitario, v_subtotal);

    -- Actualizar el total de la compra (por si más adelante se agregan varios productos)
    SELECT SUM(SUBTOTAL) INTO v_total
    FROM DETALLE_COMPRA
    WHERE ID_COMPRA = p_id_compra;

    UPDATE COMPRA
    SET TOTAL = v_total
    WHERE ID_COMPRA = p_id_compra;

END $$

DELIMITER ;
-- =========================
-- TRIGGERS (stock)
-- =========================

DELIMITER $$
CREATE TRIGGER detalle_pedido_BEFORE_INSERT
BEFORE INSERT ON detalle_pedido FOR EACH ROW
BEGIN
  DECLARE v_stock INT;
  SELECT cantidad INTO v_stock FROM producto WHERE id_producto = NEW.id_producto;
  IF v_stock IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Producto inexistente';
  END IF;
  IF NEW.cantidad <= 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cantidad inválida';
  END IF;
  IF v_stock < NEW.cantidad THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente';
  END IF;
END$$

CREATE TRIGGER detalle_pedido_AFTER_INSERT
AFTER INSERT ON detalle_pedido FOR EACH ROW
BEGIN
  UPDATE producto SET cantidad = cantidad - NEW.cantidad WHERE id_producto = NEW.id_producto;
END$$

CREATE TRIGGER detalle_pedido_BEFORE_UPDATE
BEFORE UPDATE ON detalle_pedido FOR EACH ROW
BEGIN
  DECLARE v_stock_actual INT;
  DECLARE v_diferencia INT;
  SET v_diferencia = NEW.cantidad - OLD.cantidad;
  IF v_diferencia > 0 THEN
    SELECT cantidad INTO v_stock_actual FROM producto WHERE id_producto = NEW.id_producto;
    IF v_stock_actual < v_diferencia THEN
      SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Stock insuficiente para actualizar';
    END IF;
  END IF;
END$$

CREATE TRIGGER detalle_pedido_AFTER_UPDATE
AFTER UPDATE ON detalle_pedido FOR EACH ROW
BEGIN
  UPDATE producto SET cantidad = cantidad - (NEW.cantidad - OLD.cantidad) WHERE id_producto = NEW.id_producto;
END$$

CREATE TRIGGER detalle_pedido_AFTER_DELETE
AFTER DELETE ON detalle_pedido FOR EACH ROW
BEGIN
  UPDATE producto SET cantidad = cantidad + OLD.cantidad WHERE id_producto = OLD.id_producto;
END$$

CREATE TRIGGER detalle_compra_AFTER_INSERT
AFTER INSERT ON detalle_compra FOR EACH ROW
BEGIN
  UPDATE producto SET cantidad = cantidad + NEW.cantidad WHERE id_producto = NEW.id_producto;
END$$
DELIMITER ;
