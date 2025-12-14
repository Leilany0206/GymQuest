INSERT INTO gimnasios (nombre, direccion, horario) VALUES
('Gimnasio Élite Fitness', 'Av. Principal #123, Zona Centro', 'L-V: 6:00-22:00, S: 8:00-18:00');

INSERT INTO maquinas (nombre, video_url, ubi_img_url) VALUES
('Prensa de Piernas', 'https://youtu.be/bNsrqXUIJqc?si=W1r8nXbPG-2kRpDK', 'https://png.pngtree.com/png-vector/20241205/ourmid/pngtree-leg-press-machine-png-image_14602741.png'),
('Máquina de Remo', 'https://youtu.be/dfstLjtyG1Q?si=-BSh0sBVCdPtBHHz', 'https://images.jhtassets.com/57651c9b1b4a1637fd114f74275ef1aec33067a6/transformed/w_1250'),
('Cinta de Correr', 'https://youtu.be/dfstLjtyG1Q?si=-BSh0sBVCdPtBHHz', 'https://images.jhtassets.com/57651c9b1b4a1637fd114f74275ef1aec33067a6/transformed/w_1250'),
('Banco de Pesas Ajustable', 'https://youtu.be/dfstLjtyG1Q?si=-BSh0sBVCdPtBHHz', 'https://images.jhtassets.com/57651c9b1b4a1637fd114f74275ef1aec33067a6/transformed/w_1250'),
('Máquina de Poleas', 'http://vid.gimnasioelite.com/poleas', 'https://images.jhtassets.com/57651c9b1b4a1637fd114f74275ef1aec33067a6/transformed/w_1250');

INSERT INTO categorias_musculares (nombre) VALUES
('Pecho'),
('Espalda'),
('Piernas'),
('Bíceps'),
('Tríceps'),
('Hombros'),
('Abdominales'),
('Cardio');

INSERT INTO ejercicios (nombre, descripcion, maquina_id) VALUES
('Press de Banca con Barra', 'Ejercicio fundamental para el pecho.', 4), -- Banco de Pesas
('Sentadilla Libre', 'Ejercicio compuesto para tren inferior.', NULL),
('Remo en Máquina', 'Ejercicio de espalda para dorsales.', 2),     -- Máquina de Remo
('Curl de Bíceps con Barra', 'Aislar y desarrollar los bíceps.', 4),    -- Banco de Pesas
('Extensiones de Tríceps en Polea', 'Aislar y desarrollar los tríceps.', 5), -- Máquina de Poleas
('Prensa 45º', 'Variación de sentadilla con prensa.', 1),              -- Prensa de Piernas
('Carrera en Cinta', 'Ejercicio cardiovascular de alta intensidad.', 3); -- Cinta de Correr

INSERT INTO ejercicio_categoria (ejercicio_id, categoria_id) VALUES
(1, 1), -- Press de Banca -> Pecho
(1, 6), -- Press de Banca -> Hombros
(2, 3), -- Sentadilla -> Piernas
(3, 2), -- Remo en Máquina -> Espalda
(4, 4), -- Curl de Bíceps -> Bíceps
(5, 5), -- Extensiones Tríceps -> Tríceps
(6, 3), -- Prensa 45º -> Piernas
(7, 8); -- Carrera en Cinta -> Cardio

INSERT INTO entrenadores (gimnasio_id, nombre, email) VALUES
(1, 'Ricardo Strong', 'ricardo.strong@elite.com'),
(1, 'Laura Veloz', 'laura.veloz@elite.com'),
(1, 'Marco Músculo', 'marco.musculo@elite.com');

INSERT INTO usuarios (gimnasio_id, nombre, email, password_hash, fecha_nacimiento) VALUES
(1, 'Ana López', 'ana.lopez@email.com', 'abc123', '1995-07-20'),
(1, 'Beto García', 'beto.garcia@email.com', 'abc123', '1988-02-15'),
(1, 'Carlos Ruiz', 'carlos.ruiz@email.com', 'abc123', '2000-11-05'),
(1, 'Diana Soto', 'diana.soto@email.com', 'abc123', '1992-04-30'),
(1, 'Eduardo Torres', 'eduardo.torres@email.com', 'abc123', '1975-09-10');

INSERT INTO usuarios_entrenadores (usuario_id, entrenador_id, activo) VALUES
(1, 1, TRUE),  -- Ana López con Ricardo Strong
(2, 2, TRUE),  -- Beto García con Laura Veloz
(3, 1, TRUE),  -- Carlos Ruiz con Ricardo Strong
(4, 2, FALSE), -- Diana Soto (tuvo a Laura Veloz, pero ya no)
(5, 3, TRUE);  -- Eduardo Torres con Marco Músculo

INSERT INTO progreso_fisico (usuario_id, fecha_registro, peso, estatura, foto_url) VALUES
(1, '2025-01-01', 65.50, 1.68, 'http://fotos.gimnasioelite.com/ana_0101'),
(1, '2025-02-01', 64.90, 1.68, 'http://fotos.gimnasioelite.com/ana_0201'),
(2, '2025-01-05', 85.00, 1.80, 'http://fotos.gimnasioelite.com/beto_0105'),
(2, '2025-02-05', 84.50, 1.80, NULL),
(2, '2025-03-05', 84.00, 1.80, NULL);

INSERT INTO rutinas (creador_entrenador_id, nombre, descripcion, dificultad) VALUES
(1, 'Fuerza Superior - Principiante', 'Rutina enfocada en el tren superior y fuerza básica.', 'beginner');

SET @rutina_fuerza_id = LAST_INSERT_ID();

-- Los ejercicios insertados tienen IDs del 1 al 7:
-- 1: Press de Banca, 2: Sentadilla, 3: Remo en Máquina, 4: Curl Bíceps, 5: Extensiones Tríceps, 6: Prensa 45º, 7: Carrera
INSERT INTO rutina_ejercicio (rutina_id, ejercicio_id, series_configuradas, repeticiones_configuradas, descanso_segundos, orden) VALUES
(@rutina_fuerza_id, 1, 4, 10, 90, 1), -- Press de Banca
(@rutina_fuerza_id, 3, 4, 12, 75, 2), -- Remo en Máquina
(@rutina_fuerza_id, 4, 3, 12, 60, 3), -- Curl de Bíceps
(@rutina_fuerza_id, 5, 3, 12, 60, 4); -- Extensiones de Tríceps

INSERT INTO beneficios (titulo, descripcion, costo_estrellas, limite_por_usuario) VALUES
('Bebida Energética Gratis', 'Canjea tus estrellas por una bebida energética.', 5, 5),
('Sesión de Masaje 15min', 'Masaje de relajación de 15 minutos.', 20, 2),
('Congelamiento de Racha', 'Un congelamiento de racha para un día perdido.', 10, 10),
('Camiseta Exclusiva', 'Camiseta del Gimnasio Élite Fitness.', 50, 1),
('Descuento 10% Mensualidad', 'Aplica un 10% de descuento en tu próxima mensualidad.', 75, NULL);

INSERT INTO logros (titulo, description, condition_type, condition_value, premio_estrellas, premio_puntos) VALUES
('Novato de Acero', 'Completa tu primera rutina.', 'rutinas', '1', 5, 50),
('Racha de la Semana', 'Mantén una racha de 7 días.', 'racha', '7', 10, 100),
('Veterano del Mes', 'Haz 15 check-ins en un mes.', 'checkins', '15', 20, 250),
('Día de Piernas', 'Completa la rutina de piernas.', 'otro', 'rutina_piernas_ok', 5, 50),
('Cumpleaños Fitness', '¡Entrena el día de tu cumpleaños!', 'fecha_especial', 'true', 15, 150);

INSERT INTO etiquetas_feed (nombre_etiqueta, color_hex) VALUES
('Entrenamiento', '#3498db'),
('Nutrición', '#2ecc71'),
('Eventos', '#f39c12'),
('Tips', '#9b59b6');

