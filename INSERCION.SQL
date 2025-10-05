-- Insercción de datos --
-- Se agregan 3 tablas para cumplir con la entrega final -- 


USE lirios_amapolas;

INSERT INTO CLIENTE (NOMBRE, APELLIDO, EMAIL, TELEFONO) VALUES
('Magali', 'Lión', 'magali1@gmail.com', '1137000001'),
('Ana', 'Gómez', 'ana2@gmail.com', '1137000002'),
('Juan', 'Pérez', 'juan3@gmail.com', '1137000003'),
('Laura', 'Fernández', 'laura4@gmail.com', '1137000004'),
('Carlos', 'Sosa', 'carlos5@gmail.com', '1137000005'),
('Lucía', 'Torres', 'lucia6@gmail.com', '1137000006'),
('Marcos', 'López', 'marcos7@gmail.com', '1137000007'),
('Sofía', 'Martínez', 'sofia8@gmail.com', '1137000008'),
('Diego', 'García', 'diego9@gmail.com', '1137000009'),
('Valentina', 'Ruiz', 'valentina10@gmail.com', '1137000010'),
('Federico', 'Ramos', 'fede11@gmail.com', '1137000011'),
('Paula', 'Castro', 'paula12@gmail.com', '1137000012'),
('Matías', 'Ortega', 'matias13@gmail.com', '1137000013'),
('Carolina', 'Vega', 'carolina14@gmail.com', '1137000014'),
('Tomás', 'Molina', 'tomas15@gmail.com', '1137000015'),
('Julieta', 'Morales', 'julieta16@gmail.com', '1137000016'),
('Agustín', 'Herrera', 'agustin17@gmail.com', '1137000017'),
('Fernanda', 'Paz', 'fernanda18@gmail.com', '1137000018'),
('Bruno', 'Sánchez', 'bruno19@gmail.com', '1137000019'),
('Mariana', 'Domínguez', 'mariana20@gmail.com', '1137000020');


INSERT INTO PROVEEDOR (NOMBRE, CONTACTO, TELEFONO, EMAIL, DIRECCION) VALUES
('Proveeduría Alfa','Carlos López','1140000001','proveedor1@gmail.com','Calle Falsa 123'),
('Proveeduría Beta','Ana Torres','1140000002','proveedor2@gmail.com','Av. Siempreviva 456'),
('Proveeduría Gamma','Luis Fernández','1140000003','proveedor3@gmail.com','Calle Real 789'),
('Proveeduría Delta','Marta Ruiz','1140000004','proveedor4@gmail.com','Av. Central 321'),
('Proveeduría Epsilon','Pedro García','1140000005','proveedor5@gmail.com','Calle Norte 654'),
('Proveeduría Zeta','Lucía Ríos','1140000006','proveedor6@gmail.com','Av. Sur 987'),
('Proveeduría Eta','Juan Pérez','1140000007','proveedor7@gmail.com','Calle Este 159'),
('Proveeduría Theta','Sofía Díaz','1140000008','proveedor8@gmail.com','Av. Oeste 753'),
('Proveeduría Iota','Diego Molina','1140000009','proveedor9@gmail.com','Calle Alta 852'),
('Proveeduría Kappa','Valentina Torres','1140000010','proveedor10@gmail.com','Av. Baja 951'),
('Proveeduría Lambda','Federico Paz','1140000011','proveedor11@gmail.com','Calle Larga 147'),
('Proveeduría Mu','Paula Castro','1140000012','proveedor12@gmail.com','Av. Corta 258'),
('Proveeduría Nu','Matías Herrera','1140000013','proveedor13@gmail.com','Calle Angosta 369'),
('Proveeduría Xi','Carolina Vega','1140000014','proveedor14@gmail.com','Av. Ancha 741'),
('Proveeduría Omicron','Tomás Morales','1140000015','proveedor15@gmail.com','Calle Media 852'),
('Proveeduría Pi','Julieta Sánchez','1140000016','proveedor16@gmail.com','Av. Alta 963'),
('Proveeduría Rho','Agustín Domínguez','1140000017','proveedor17@gmail.com','Calle Baja 357'),
('Proveeduría Sigma','Fernanda Ramos','1140000018','proveedor18@gmail.com','Av. Central 258'),
('Proveeduría Tau','Bruno Ortega','1140000019','proveedor19@gmail.com','Calle Real 159'),
('Proveeduría Upsilon','Mariana Ruiz','1140000020','proveedor20@gmail.com','Av. Falsa 753');

INSERT INTO categoria_producto (NOMBRE) VALUES
('Velas'),
('Sprays'),
('Cerámicas');


INSERT INTO PRODUCTO (NOMBRE, DESCRIPCION, PRECIO, CANTIDAD, FOTO_URL, ID_CATEGORIA) VALUES
('Vela Aromática Lavanda','Vela de 200g con aroma a lavanda',120.00,10,'url1',1),
('Vela Aromática Vainilla','Vela de 200g con aroma a vainilla',110.00,8,'url2',1),
('Spray Ambientador Floral','Spray de 250ml aroma floral',90.00,15,'url3',2),
('Spray Ambientador Cítrico','Spray de 250ml aroma cítrico',95.00,20,'url4',2),
('Cerámica Decorativa Azul','Cerámica pintada a mano color azul',150.00,5,'url5',3),
('Cerámica Decorativa Roja','Cerámica pintada a mano color rojo',155.00,7,'url6',3),
('Vela Aromática Jazmín','Vela de 200g con aroma a jazmín',125.00,12,'url7',1),
('Spray Ambientador Menta','Spray de 250ml aroma menta',100.00,18,'url8',2),
('Cerámica Decorativa Verde','Cerámica pintada a mano color verde',160.00,4,'url9',3),
('Vela Aromática Coco','Vela de 200g con aroma a coco',130.00,6,'url10',1),
('Spray Ambientador Lavanda','Spray de 250ml aroma lavanda',105.00,11,'url11',2),
('Cerámica Decorativa Amarilla','Cerámica pintada a mano color amarillo',165.00,3,'url12',3),
('Vela Aromática Rosa','Vela de 200g con aroma a rosa',115.00,9,'url13',1),
('Spray Ambientador Frutal','Spray de 250ml aroma frutal',98.00,14,'url14',2),
('Cerámica Decorativa Blanca','Cerámica pintada a mano color blanco',170.00,5,'url15',3),
('Vela Aromática Naranja','Vela de 200g con aroma a naranja',118.00,7,'url16',1),
('Spray Ambientador Canela','Spray de 250ml aroma canela',102.00,12,'url17',2),
('Cerámica Decorativa Negra','Cerámica pintada a mano color negro',175.00,2,'url18',3),
('Vela Aromática Limón','Vela de 200g con aroma a limón',112.00,13,'url19',1),
('Spray Ambientador Tropical','Spray de 250ml aroma tropical',108.00,10,'url20',2);


INSERT INTO COMPRA (ID_PROVEEDOR, FECHA, TOTAL, ESTADO) VALUES
(1,NOW(),0,'PENDIENTE'),
(2,NOW(),0,'PENDIENTE'),
(3,NOW(),0,'PENDIENTE'),
(4,NOW(),0,'PENDIENTE'),
(5,NOW(),0,'PENDIENTE'),
(6,NOW(),0,'PENDIENTE'),
(7,NOW(),0,'PENDIENTE'),
(8,NOW(),0,'PENDIENTE'),
(9,NOW(),0,'PENDIENTE'),
(10,NOW(),0,'PENDIENTE'),
(11,NOW(),0,'PENDIENTE'),
(12,NOW(),0,'PENDIENTE'),
(13,NOW(),0,'PENDIENTE'),
(14,NOW(),0,'PENDIENTE'),
(15,NOW(),0,'PENDIENTE'),
(16,NOW(),0,'PENDIENTE'),
(17,NOW(),0,'PENDIENTE'),
(18,NOW(),0,'PENDIENTE'),
(19,NOW(),0,'PENDIENTE'),
(20,NOW(),0,'PENDIENTE');

INSERT INTO DETALLE_COMPRA (ID_COMPRA, ID_PRODUCTO, CANTIDAD, PRECIO_UNITARIO, SUBTOTAL) VALUES
(1,1,5,120.00,600.00),
(2,2,3,110.00,330.00),
(3,3,7,90.00,630.00),
(4,4,10,95.00,950.00),
(5,5,2,150.00,300.00),
(6,6,4,155.00,620.00),
(7,7,6,125.00,750.00),
(8,8,5,100.00,500.00),
(9,9,3,160.00,480.00),
(10,10,2,130.00,260.00),
(11,11,7,105.00,735.00),
(12,12,1,165.00,165.00),
(13,13,4,115.00,460.00),
(14,14,6,98.00,588.00),
(15,15,2,170.00,340.00),
(16,16,3,118.00,354.00),
(17,17,5,102.00,510.00),
(18,18,1,175.00,175.00),
(19,19,4,112.00,448.00),
(20,20,2,108.00,216.00);





INSERT INTO RESENA (ID_CLIENTE, ID_PRODUCTO, PUNTUACION, COMENTARIO, FECHA) VALUES
(1,1,5,'Excelente calidad, muy aromática',NOW()),
(2,2,4,'Me gustó, aunque podría durar más',NOW()),
(3,3,5,'Fragancia muy fresca',NOW()),
(4,4,3,'El spray se termina rápido',NOW()),
(5,5,4,'Muy lindo diseño de cerámica',NOW()),
(6,6,5,'Hermosa pieza decorativa',NOW()),
(7,7,5,'La vela huele increíble',NOW()),
(8,8,4,'Aroma suave, agradable',NOW()),
(9,9,5,'Cerámica muy bien hecha',NOW()),
(10,10,4,'El precio es un poco alto',NOW()),
(11,11,5,'Spray de lavanda muy relajante',NOW()),
(12,12,3,'La cerámica llegó con un detalle',NOW()),
(13,13,5,'Me encantó la vela de rosa',NOW()),
(14,14,4,'Buen aroma, lo volvería a comprar',NOW()),
(15,15,5,'Cerámica de excelente terminación',NOW()),
(16,16,4,'La vela dura bastante',NOW()),
(17,17,5,'Aroma de canela espectacular',NOW()),
(18,18,5,'Cerámica negra elegante',NOW()),
(19,19,4,'Vela de limón muy fresca',NOW()),
(20,20,5,'Spray tropical fantástico',NOW());


INSERT INTO CARRITO (ID_CLIENTE, ID_PRODUCTO, CANTIDAD, FECHA_AGREGADO) VALUES
(1,1,2,NOW()),
(2,2,1,NOW()),
(3,3,3,NOW()),
(4,4,1,NOW()),
(5,5,2,NOW()),
(6,6,1,NOW()),
(7,7,2,NOW()),
(8,8,3,NOW()),
(9,9,1,NOW()),
(10,10,2,NOW()),
(11,11,1,NOW()),
(12,12,1,NOW()),
(13,13,2,NOW()),
(14,14,3,NOW()),
(15,15,1,NOW()),
(16,16,2,NOW()),
(17,17,2,NOW()),
(18,18,1,NOW()),
(19,19,3,NOW()),
(20,20,2,NOW());


-- Dirección

INSERT INTO DIRECCION_CLIENTE (ID_DIRECCION, ID_CLIENTE, DIRECCION, CODIGO_POSTAL)
VALUES
(1, 1, 'Av. Rivadavia 1234, Buenos Aires', '1001'),
(2, 2, 'San Martín 456, Córdoba', '5000'),
(3, 3, 'Mitre 789, Rosario', '2000'),
(4, 4, 'Belgrano 321, La Plata', '1900'),
(5, 5, 'Sarmiento 654, Mendoza', '5500');



-- Pedidos
INSERT INTO PEDIDO (ID_CLIENTE, FECHA, TOTAL, ESTADO)
VALUES
(1, NOW(), 500.00, 'CONFIRMADO'),
(2, NOW(), 750.00, 'CONFIRMADO'),
(3, NOW(), 300.00, 'PENDIENTE'),
(4, NOW(), 1200.00, 'CONFIRMADO'),
(5, NOW(), 900.00, 'ENTREGADO');

-- Detalle de pedidos
INSERT INTO DETALLE_PEDIDO (ID_PEDIDO, ID_PRODUCTO, CANTIDAD, SUBTOTAL) VALUES
(1, 1, 2, 240.00),
(1, 3, 2, 180.00),
(2, 4, 5, 475.00),
(2, 6, 2, 310.00),
(3, 7, 2, 250.00),
(4, 10, 4, 520.00),
(4, 11, 6, 630.00),
(5, 14, 5, 490.00),
(5, 19, 2, 224.00);


-- Pagos
INSERT INTO PAGO (ID_PEDIDO, MONTO, METODO_PAGO, FECHA_PAGO)
VALUES
(1, 500.00, 'Tarjeta Crédito', NOW()),
(2, 750.00, 'Transferencia', NOW()),
(3, 300.00, 'Efectivo', NOW()),
(4, 1200.00, 'Tarjeta Débito', NOW()),
(5, 900.00, 'Tarjeta Crédito', NOW());

-- Envíos
INSERT INTO ENVIO (ID_PEDIDO, ID_DIRECCION, ESTADO_ENVIO, FECHA_ENVIO)
VALUES
(1, 1, 'Pendiente', NOW()),
(2, 2, 'En camino', NOW()),
(3, 3, 'Pendiente', NOW()),
(4, 4, 'Entregado', NOW()),
(5, 5, 'Entregado', NOW());
