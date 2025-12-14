-- Ana López fue el primer usuario insertado 1
--Beto García fue el segundo usuario insertado 2
--Asumiendo que 'Fuerza Superior - Principiante' fue la primera rutina insertada 1

-- 15. Registrar 5 ejecuciones de Rutinas (Registro Rutinas)
-- Ana y Beto completan o intentan completar la rutina de Fuerza
INSERT INTO registro_rutinas (usuario_id, rutina_id, fecha_inicio, fecha_fin, estado, puntos_totales_ganados) VALUES
(1, 1, '2025-03-01 18:00:00', '2025-03-01 19:00:00', 'completed', 350), -- Ana, completada
(1, 1, '2025-03-03 17:30:00', '2025-03-03 18:45:00', 'completed', 400), -- Ana, completada, más puntos por mejor rendimiento
(2, 1, '2025-03-02 09:00:00', '2025-03-02 09:45:00', 'abandoned', 150), -- Beto, abandonada
(2, 1, '2025-03-05 19:00:00', '2025-03-05 20:10:00', 'completed', 380), -- Beto, completada
(1, NULL, '2025-03-06 12:00:00', '2025-03-06 12:30:00', 'completed', 100); -- Ana, entrenamiento libre (NULL rutina_id)

-- IDs de los ejercicios en la rutina (1)
-- 1: Press de Banca, 3: Remo en Máquina, 4: Curl de Bíceps, 5: Extensiones de Tríceps
SET @re_press_banca = (SELECT rutina_ejercicio_id FROM rutina_ejercicio WHERE rutina_id = 1 AND ejercicio_id = 1);
SET @re_remo = (SELECT rutina_ejercicio_id FROM rutina_ejercicio WHERE rutina_id = 1 AND ejercicio_id = 3);
SET @re_curl = (SELECT rutina_ejercicio_id FROM rutina_ejercicio WHERE rutina_id = 1 AND ejercicio_id = 4);
SET @re_extension = (SELECT rutina_ejercicio_id FROM rutina_ejercicio WHERE rutina_id = 1 AND ejercicio_id = 5);

-- IDs de los registros de rutina:
SET @registro_ana_1 = 1;
SET @registro_ana_2 = 2;
SET @registro_beto_1 = 3;
SET @registro_beto_2 = 4;
SET @registro_ana_libre = 5;

-- 16. Registrar Series (Registro Series)
INSERT INTO registro_series (registro_rutina_id, rutina_ejercicio_id, serie_num, repeticiones, peso, puntos_ganados) VALUES
-- Press de Banca (4 series)
(@registro_ana_1, @re_press_banca, 1, 10, 20.0, 20),
(@registro_ana_1, @re_press_banca, 2, 10, 20.0, 20),
(@registro_ana_1, @re_press_banca, 3, 9, 22.5, 25),
(@registro_ana_1, @re_press_banca, 4, 8, 22.5, 25),
-- Remo en Máquina (1 serie extra para llegar a 5)
(@registro_ana_1, @re_remo, 1, 12, 30.0, 30);

INSERT INTO registro_series (registro_rutina_id, rutina_ejercicio_id, serie_num, repeticiones, peso, puntos_ganados) VALUES
-- Remo en Máquina
(@registro_ana_1, @re_remo, 2, 12, 30.0, 30),
(@registro_ana_1, @re_remo, 3, 11, 35.0, 35),
(@registro_ana_1, @re_remo, 4, 10, 35.0, 35),
-- Curl de Bíceps
(@registro_ana_1, @re_curl, 1, 12, 10.0, 15),
(@registro_ana_1, @re_curl, 2, 12, 10.0, 15);

INSERT INTO transacciones_puntos (usuario_id, cantidad, tipo, origen, referencia_id) VALUES
(1, 350, 'gain', 'Rutina', 'registro_rutina_id:1'), -- Puntos de la primera rutina de Ana
(1, 400, 'gain', 'Rutina', 'registro_rutina_id:2'), -- Puntos de la segunda rutina de Ana
(2, 380, 'gain', 'Rutina', 'registro_rutina_id:4'), -- Puntos de la rutina de Beto
(1, 100, 'gain', 'Entrenamiento Libre', 'registro_rutina_id:5'), -- Puntos de entrenamiento libre de Ana
(1, 50, 'gain', 'Logro', 'logro_id:1'), -- Logro 'Novato de Acero' para Ana (ID 1)
(2, 100, 'adjust', 'Ajuste Inicial', NULL); -- Puntos de inicio para Beto (6 registros totales)


-- Puntos de Ana (350 + 400 + 100 + 50) = 900. Estrellas ( 5 estrellas por el logro Novato de Acero)
INSERT INTO inventario_usuario (usuario_id, puntos, estrellas) VALUES
(1, 900, 5),
(2, 480, 0); -- Puntos de Beto (380 + 100) = 480

INSERT INTO transacciones_estrellas (usuario_id, cantidad, tipo, origen, referencia_id) VALUES
(1, 5, 'gain', 'Logro', 'logro_id:1'), -- Estrella por el logro 'Novato de Acero'
(1, 10, 'gain', 'Reto Completado', 'reto_id:10'),
(2, 5, 'gain', 'Inscripción', NULL),
(1, -5, 'spend', 'Canje Beneficio', 'canje_id:1'), -- Ana gasta 5 estrellas
(2, 10, 'gain', 'Racha', 'racha_id:1');

INSERT INTO canjes_beneficios (usuario_id, beneficio_id, estrellas_gastadas, referencia) VALUES
(1, 1, 5, 'CANJE-A-1-20250308'),
(2, 3, 10, 'CANJE-B-1-20250310'), -- El beneficio 3 es 'Congelamiento de Racha' (Costo 10 estrellas)
(1, 1, 5, 'CANJE-A-2-20250315'),
(2, 1, 5, 'CANJE-B-2-20250316'),
(1, 1, 5, 'CANJE-A-3-20250320');


INSERT INTO rachas (usuario_id, racha_actual, mejor_racha, fecha_ultima_actividad) VALUES
(1, 10, 15, '2025-03-08'), -- Ana
(2, 5, 5, '2025-03-05'),  -- Beto
(3, 0, 3, '2025-02-28'),  -- Carlos
(4, 7, 7, '2025-03-07'),  -- Diana
(5, 2, 2, '2025-03-09');  -- Eduardo


INSERT INTO amistades (usuario_id_1, usuario_id_2, estado, fecha_aceptacion) VALUES
(1, 2, 'aceptada', NOW()), -- Ana y Beto
(1, 3, 'pendiente', NULL), -- Ana y Carlos
(2, 4, 'aceptada', NOW()), -- Beto y Diana
(3, 4, 'rechazada', NULL), -- Carlos y Diana
(2, 3, 'aceptada', NOW()); -- Beto y Carlos

-- 23. Insertar Retos (min. 5)
INSERT INTO retos (nombre, descripcion, fecha_inicio, fecha_fin, objetivo_puntos_grupal, recompensa_puntos, recompensa_estrellas) VALUES
('Reto del Mes: Marzo', 'Acumular 5000 puntos en 31 días.', '2025-03-01', '2025-03-31', 5000, 1000, 20),
('Reto de Resistencia', 'Completar 10 rutinas de cardio.', '2025-03-10', '2025-03-24', 2000, 500, 10),
('Reto de la Semana', '3 entrenamientos esta semana.', '2025-03-07', '2025-03-14', 1000, 200, 5),
('Reto de Fuerza Máxima', 'Aumentar 10% el peso en Press de Banca.', '2025-04-01', '2025-04-30', 3000, 800, 15),
('Reto de Abdominales', '30 días de abdominales', '2025-05-01', '2025-05-30', 1500, 400, 8);

-- 24. Insertar Participantes en Retos (min. 5)
INSERT INTO retos_participantes (reto_id, usuario_id, puntos_aportados) VALUES
(1, 1, 900), -- Ana participa en Reto 1
(1, 2, 480), -- Beto participa en Reto 1
(2, 1, 0),   -- Ana participa en Reto 2
(3, 2, 200), -- Beto participa en Reto 3
(4, 3, 0);   -- Carlos participa en Reto 4