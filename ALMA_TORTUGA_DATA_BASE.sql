-- ================== --
-- INSERSIÓN DE DATOS --
-- ================== --

use ALMA_TORTUGA;


INSERT INTO `USUARIO` (nombre_usuario, apellido_usuario, email_usuario, contraseña_usuario, direccion_usuario,
 ciudad_usuario, fecha_registro, id_rol) VALUES
('Victor Hugo','Hernández Cabello', 'hugohdezcabello@gmail.com', 'Trascende7.', 'Iztapala #9', 'CDMX', '2025-10-13', 1),
('Rosa Isela', 'Sainz', 'rosaiselagarciasainz@gmail.com', 'NeuroRosa', 'Azcapotzalco #67', 'CDMX', '2025-10-13', 1),
('Daniel', 'Zepehua', 'daniLol95@gmail.com', 'DaniLol', 'San Sebastian #35', 'QUERETARO', '2025-10-13', 1),
('Cesar', 'Corchado', 'cesare.corchado@gmail.com', 'CesarFree', 'Jose I. Madero #0564', 'CDMX', '2025-10-13', 1),
('Kimberly Deyanira', 'Uriarte', 'kimuriartemz@gmail.com', 'KimoFire', 'Av. Madero #11', 'Sinaloa', '2025-10-13', 1),
('Alonso', 'Castellanos', 'Alonsocasva@gmail.com', 'CalisteLlanos', 'Martín Escoses #21', 'Cuernavaca', '2025-10-13', 1),
('Carlos','Ramírez Ortega','carlos.ramirez@example.com','CarRami#82','Av. Tlalpan 234, Benito Juárez','CDMX','2025-11-01', 2),
('Mariana','Gómez Herrera','mariana.gomez@example.com','MariHer$21','Eje Central 1021, Cuauhtémoc','CDMX','2025-10-02', 2),
('Jorge','Luna Castillo','jorge.luna@example.com','JorLuNa!9','Calle Norte 77 #18, Gustavo A. Madero','CDMX','2025-11-03', 2),
('Leonardo','Martínez Rubio','leonardo.mtz@example.com','LeoMtz#9325','Calz. de Tlalpan 1500, Coyoacán','CDMX','2025-11-04', 2),
('Andrea','Soto Martínez','andrea.soto@example.com','AnSoMa2025!','Av. Insurgentes 803, Miguel Hidalgo','CDMX','2025-11-07', 2);

  
  
  insert into `roles_usuario` (id_rol, nombre_rol) values
  ('1' , 'admintrador'),
  ('2', 'usuario');
  
  
INSERT INTO carrito (estado, id_producto, id_usuario) VALUES
  ('activo',    7, 12),
  ('comprado',  3, 13),
  ('cancelado',10, 14),
  ('activo',    1, 15),
  ('comprado',  9, 16);
  
 INSERT INTO producto (id_producto, nombre_producto, descripcion_producto, precio, stock, categoria) VALUES
(1, 'Squirtle Xmas', 'Diseño completo de Squirtle versión navideña bordado a mano. Incluye detalles brillantes en tonos festivos. Ideal para coleccionistas de temporada.', 949.99, 3, 'coleccion'),
(2, 'Arbol Navideño - Outline', 'Diseño outline de árbol de navidad sencillo con estrella y bordado completo. Perfecto para decoraciones minimalistas y elegantes.', 449.99, 2, 'coleccion'),
(3, 'Paloma de la Paz', 'Paloma con diseño outline y corona navideña completa, bordado a mano. Representa armonía y buena voluntad para las fiestas.', 599.99, 1, 'coleccion'),
(4, 'Reno con Corona', 'Diseño completo de reno con corona navideña bordado a mano. Elaboración artesanal con detalles en tonos cálidos y festivos.', 599.99, 3, 'coleccion'),
(5, 'Cascanueces Completo', 'Diseño completo de cascanueces bordado a mano con detalles clásicos. Ideal para quienes aman la iconografía tradicional navideña.', 749.99, 2, 'coleccion'),
(6, 'Santa Claus', 'Diseño completo de Santa Claus bordado a mano con detalles expresivos. Perfecto para regalos y decoración de temporada.', 599.99, 1, 'coleccion'),
(7, 'Merry Christmas', 'Diseño especial de gengibre con corona navideña, completamente bordado a mano. Estilo festivo con un toque tierno y colorido.', 949.99, 3, 'coleccion'),
(8, 'Muerdago - Outline', 'Diseño de muérdago outline pequeño bordado a mano con acabado delicado. Excelente opción para amantes de piezas pequeñas y elegantes.', 449.99, 2, 'coleccion'),
(9, 'Xmas - Town', 'Diseño de villa navideña con detalles bordados a mano en múltiples tonos. Una pieza rica en detalles para decorar cualquier espacio.', 1995.99, 1, 'coleccion'),
(10, 'Xmas - Mexa', 'México navideño con diseño completo bordado a mano. Combina iconografía tradicional mexicana con elementos festivos.', 749.99, 2, 'coleccion'),
(11, 'Corona - Nombre', 'Corona navideña completa con nombre bordado a mano. Personalizable y perfecta para regalos especiales durante la temporada.', 749.99, 3, 'coleccion'),
(12, 'Xmas - Tree', 'Arbolito navideño con nombre bordado a mano y detalles decorativos. Ideal para acompañar decoraciones artesanales de temporada.', 749.99, 1, 'coleccion');
  
  
INSERT INTO pedido (fecha_pedido, total, estado, id_pago, id_envio, id_usuario) VALUES
('2025-10-29', 599.99, 'pagado',   1, 1, 12),
('2025-11-01', 749.99, 'pendiente',2, 2, 13),
('2025-11-03', 995.99, 'pagado',   3, 3, 14),
('2025-11-04', 449.99, 'enviado',  4, 4, 15),
('2025-10-31', 949.99, 'pagado',   5, 5, 16);
  
 INSERT INTO `envio` (direccion_envio, numero_guia, fecha_envio, fecha_entrega_estimada, esatdo) VALUES
('Av. Tlalpan 234, Benito Juárez', 'ESTF-98234155MX', '2025-10-30', '2025-11-02', 'en tránsito'),
('Eje Central 1021, Cuauhtémoc, CDMX', 'DHL-556782903MX', '2025-11-01', '2025-11-04', 'pendiente'),
('Calle Norte 77 #18, GAM, CDMX', 'ESTF-77234018MX', '2025-11-03', '2025-11-06', 'en tránsito'),
('Av. Insurgentes 803, Miguel Hidalgo, CDMX', 'FDX-662934781MX', '2025-11-04', '2025-11-07', 'en tránsito'),
('Calz. de Tlalpan 1500, Coyoacán, CDMX', 'DHL-903284551MX', '2025-10-31', '2025-11-03', 'entregado'),
('Iztapala #9, Iztapalapa, CDMX', 'ESTF-448392001MX', '2025-11-02', '2025-11-05', 'pendiente');
  
INSERT INTO pago (metodo, monto, fecha_pago, estado) VALUES
('tarjeta',        599.99, '2025-10-29 00:00:00', 'completado'),
('paypal',         749.99, '2025-11-01 00:00:00', 'pendiente'),
('tarjeta',        995.99, '2025-11-03 00:00:00', 'completado'),
('transferencia',  449.99, '2025-11-04 00:00:00', 'completado'),
('efectivo',       949.99, '2025-10-31 00:00:00', 'completado'),
('tarjeta',        599.99, '2025-11-02 00:00:00', 'fallido');
  
  
  
  SELECT id_usuario FROM usuario;
  
  SELECT * FROM pago;
SELECT * FROM envio;
SELECT * FROM usuario;