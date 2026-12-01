-- TechRepair: completar los datos al finalizar 5.4. Ejecutar una sola vez.
-- Requiere clientes y técnicos 1, 2, 3; equipo TR-001 y reparación inicial 1.
USE techrepair;

-- PASO 1: ejecuta solo USE y esta consulta antes de continuar.
-- Resultado esperado: 1 equipo, 1 reparación, 0 intervenciones.
SELECT (SELECT COUNT(*) FROM equipo) AS equipos,
       (SELECT COUNT(*) FROM reparacion) AS reparaciones,
       (SELECT COUNT(*) FROM intervencion) AS intervenciones;
-- Si no coincide, NO ejecutes los INSERT. Comprueba también los IDs iniciales.
-- PASO 2: selecciona los INSERT y ejecútalos una sola vez.

INSERT INTO equipo (id_equipo, numero_serie, marca, modelo, id_cliente) VALUES
(2,'TR-002','HP','ProBook',1),
(3,'TR-003','Dell','Inspiron',2),
(4,'TR-004','Asus','VivoBook',3);
INSERT INTO reparacion (id_reparacion,id_equipo,descripcion,fecha_entrada,fecha_cierre,estado,presupuesto) VALUES
(2,2,'Fallo de conexión de red','2026-11-24',NULL,'en_proceso',45.00),
(3,3,'Sustitución del disco SSD','2026-11-20','2026-11-23','cerrada',120.00),
(4,1,'Sobrecalentamiento','2026-11-26',NULL,'pendiente',60.00);
INSERT INTO intervencion (id_reparacion,id_tecnico,fecha_hora,descripcion,minutos) VALUES
(2,2,'2026-11-24 10:00:00','Diagnóstico de la conexión de red',30),
(2,3,'2026-11-24 12:00:00','Revisión de la configuración del sistema',45),
(3,1,'2026-11-20 09:00:00','Diagnóstico del disco',20),
(3,1,'2026-11-23 11:00:00','Sustitución del disco SSD',60);

-- PASO 3: comprueba la carga. Resultado esperado: 4 / 4 / 4.
SELECT (SELECT COUNT(*) FROM equipo) AS equipos,
       (SELECT COUNT(*) FROM reparacion) AS reparaciones,
       (SELECT COUNT(*) FROM intervencion) AS intervenciones;
