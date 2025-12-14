CREATE DATABASE gymquest
    DEFAULT CHARACTER SET = 'utf8mb4';

-- GIMNASIOS 
CREATE TABLE gimnasios (
    gimnasio_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    direccion VARCHAR(255),
    horario VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- USUARIOS 
CREATE TABLE usuarios (
    usuario_id INT AUTO_INCREMENT PRIMARY KEY,
    gimnasio_id INT NULL,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash CHAR(60) NOT NULL,
    fecha_nacimiento DATE NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (gimnasio_id) REFERENCES gimnasios(gimnasio_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- ENTRENADORES 
CREATE TABLE entrenadores (
    entrenador_id INT AUTO_INCREMENT PRIMARY KEY,
    gimnasio_id INT NULL,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(150) UNIQUE,
    especialidad VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (gimnasio_id) REFERENCES gimnasios(gimnasio_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- RELACIÓN USUARIO-ENTRENADOR 
CREATE TABLE usuarios_entrenadores (
    usuario_id INT NOT NULL,
    entrenador_id INT NOT NULL,
    fecha_asignacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    activo BOOLEAN DEFAULT TRUE,
    PRIMARY KEY (usuario_id, entrenador_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (entrenador_id) REFERENCES entrenadores(entrenador_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- PROGRESO FÍSICO

CREATE TABLE progreso_fisico (
    progreso_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_registro DATE NOT NULL,
    peso DECIMAL(6,2) NULL,
    estatura DECIMAL(5,2) NULL,
    foto_url VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- EJERCICIOS Y RUTINAS 

CREATE TABLE categorias_musculares (
    categoria_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE ejercicios (
    ejercicio_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (nombre)
);

CREATE TABLE ejercicio_categoria (
    ejercicio_id INT NOT NULL,
    categoria_id INT NOT NULL,
    PRIMARY KEY (ejercicio_id, categoria_id),
    FOREIGN KEY (ejercicio_id) REFERENCES ejercicios(ejercicio_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (categoria_id) REFERENCES categorias_musculares(categoria_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE rutinas (
    rutina_id INT AUTO_INCREMENT PRIMARY KEY,
    creador_entrenador_id INT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    dificultad ENUM('beginner','intermediate','advanced') NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (creador_entrenador_id) REFERENCES entrenadores(entrenador_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE rutina_ejercicio (
    rutina_ejercicio_id INT AUTO_INCREMENT PRIMARY KEY,
    rutina_id INT NOT NULL,
    ejercicio_id INT NOT NULL,
    series_configuradas INT NOT NULL,
    repeticiones_configuradas INT NULL,
    tiempo_segundos INT NULL,
    descanso_segundos INT NULL,
    orden INT DEFAULT 0,
    FOREIGN KEY (rutina_id) REFERENCES rutinas(rutina_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (ejercicio_id) REFERENCES ejercicios(ejercicio_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    UNIQUE (rutina_id, ejercicio_id)
);

-- REGISTROS DE ENTRENAMIENTO
CREATE TABLE registro_rutinas (
    registro_rutina_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    rutina_id INT NULL,
    fecha_inicio TIMESTAMP NOT NULL,
    fecha_fin TIMESTAMP NULL,
    estado ENUM('in_progress','completed','abandoned') DEFAULT 'in_progress',
    puntos_totales_ganados INT DEFAULT 0,
    estrellas_ganadas INT DEFAULT 0,
    comentario VARCHAR(255) NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (rutina_id) REFERENCES rutinas(rutina_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE registro_series (
    registro_serie_id INT AUTO_INCREMENT PRIMARY KEY,
    registro_rutina_id INT NOT NULL,
    rutina_ejercicio_id INT NULL,
    serie_num INT NOT NULL,
    repeticiones INT NULL,
    peso DECIMAL(6,2) NULL,
    puntos_ganados INT NOT NULL,
    FOREIGN KEY (registro_rutina_id) REFERENCES registro_rutinas(registro_rutina_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (rutina_ejercicio_id) REFERENCES rutina_ejercicio(rutina_ejercicio_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- SISTEMA DE PUNTOS Y ESTRELLAS

-- Sólo dejaré el actual, se va a actualizar con backend
CREATE TABLE inventario_usuario (
    usuario_id INT PRIMARY KEY,
    puntos INT DEFAULT 0,
    estrellas INT DEFAULT 0,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- SISTEM. PARA AUDITAR
CREATE TABLE transacciones_puntos (
    transaccion_punto_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cantidad INT NOT NULL,
    tipo ENUM('gain','spend','adjust','expire') NOT NULL,
    origen VARCHAR(100) NOT NULL,
    referencia_id VARCHAR(100) NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE transacciones_estrellas (
    transaccion_estrella_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    cantidad INT NOT NULL,
    tipo ENUM('gain','spend','adjust') NOT NULL,
    origen VARCHAR(100) NOT NULL,
    referencia_id VARCHAR(100) NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- CATÁLOGO DE BENEFICIOS

CREATE TABLE beneficios (
    beneficio_id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    descripcion TEXT,
    costo_estrellas INT NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    limite_por_usuario INT DEFAULT NULL,
    limite_total INT DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Auditoría de canjes (INMUTABLE)
CREATE TABLE canjes_beneficios (
    canje_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    beneficio_id INT NOT NULL,
    estrellas_gastadas INT NOT NULL,
    fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    referencia VARCHAR(100) NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (beneficio_id) REFERENCES beneficios(beneficio_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- RACHAS Y CONGELAMIENTOS

CREATE TABLE rachas (
    usuario_id INT PRIMARY KEY,
    racha_actual INT DEFAULT 0,
    mejor_racha INT DEFAULT 0,
    fecha_ultima_actividad DATE NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE inventario_congelamientos (
    usuario_id INT PRIMARY KEY,
    cantidad INT DEFAULT 0,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE congelamientos_usados (
    congelamiento_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    fecha_aplicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    semana_inicio DATE NOT NULL,
    semana_fin DATE NOT NULL,
    referencia VARCHAR(100) NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- SISTEMA DE BOOSTS

CREATE TABLE boost (
    boost_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    porcentaje DECIMAL(5,2) NOT NULL,
    fecha_inicio DATETIME NOT NULL,
    fecha_fin DATETIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE boost_usos (
    boost_uso_id INT AUTO_INCREMENT PRIMARY KEY,
    boost_id INT NOT NULL,
    registro_rutina_id INT NOT NULL,
    fecha_aplicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    puntos_extra INT NOT NULL,
    FOREIGN KEY (boost_id) REFERENCES boost(boost_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (registro_rutina_id) REFERENCES registro_rutinas(registro_rutina_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- AMISTADES Y RETOS 
-- Necesita mejorar porque puede ser inscosistente

-- Tabla con estado de amistad
CREATE TABLE amistades (
    usuario_id_1 INT NOT NULL,
    usuario_id_2 INT NOT NULL,
    estado ENUM('pendiente', 'aceptada', 'rechazada') DEFAULT 'pendiente',
    fecha_solicitud TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_aceptacion TIMESTAMP NULL,
    PRIMARY KEY (usuario_id_1, usuario_id_2),
    CHECK (usuario_id_1 < usuario_id_2),
    FOREIGN KEY (usuario_id_1) REFERENCES usuarios(usuario_id),
    FOREIGN KEY (usuario_id_2) REFERENCES usuarios(usuario_id)
);

CREATE TABLE retos (
    reto_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    objetivo_puntos_grupal INT NOT NULL,
    recompensa_puntos INT DEFAULT 0,
    recompensa_estrellas INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retos_participantes (
    reto_participante_id INT AUTO_INCREMENT PRIMARY KEY,
    reto_id INT NOT NULL,
    usuario_id INT NOT NULL,
    puntos_aportados INT DEFAULT 0,
    auto_aceptado BOOLEAN DEFAULT TRUE,
    estado ENUM('active','finished','withdrawn') DEFAULT 'active',
    recibio_boost BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (reto_id) REFERENCES retos(reto_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- LOGROS (ACHIEVEMENTS)

CREATE TABLE logros (
    logro_id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    description TEXT NULL,
    icon_url VARCHAR(255) NULL,
    condition_type ENUM('racha','cardio_time','checkins','fecha_especial','rutinas','otro') NOT NULL,
    condition_value VARCHAR(100) NULL,
    premio_estrellas INT DEFAULT 0,
    premio_puntos INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE usuarios_logros (
    usuario_id INT NOT NULL,
    logro_id INT NOT NULL,
    unlocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (usuario_id, logro_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (logro_id) REFERENCES logros(logro_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- FEED SOCIAL 
CREATE TABLE etiquetas_feed (
    etiqueta_id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_etiqueta VARCHAR(50) UNIQUE NOT NULL,
    color_hex CHAR(7) NULL
);

CREATE TABLE posts (
    post_id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NULL,
    gimnasio_id INT NULL,
    fecha_publicacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    titulo VARCHAR(150) NOT NULL,
    cuerpo TEXT NULL,
    imagen_url VARCHAR(255) NULL,
    eliminado BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(usuario_id)
        ON DELETE SET NULL ON UPDATE CASCADE,
    FOREIGN KEY (gimnasio_id) REFERENCES gimnasios(gimnasio_id)
        ON DELETE SET NULL ON UPDATE CASCADE
);

CREATE TABLE post_etiquetas (
    post_id INT NOT NULL,
    etiqueta_id INT NOT NULL,
    PRIMARY KEY (post_id, etiqueta_id),
    FOREIGN KEY (post_id) REFERENCES posts(post_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (etiqueta_id) REFERENCES etiquetas_feed(etiqueta_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ÍNDICES 

CREATE INDEX idx_usuarios_email ON usuarios(email);
CREATE INDEX idx_registro_rutinas_usuario_fecha ON registro_rutinas(usuario_id, fecha_inicio);
CREATE INDEX idx_transacciones_puntos_usuario_fecha ON transacciones_puntos(usuario_id, fecha);
CREATE INDEX idx_retos_grupo ON retos(grupo_id);
CREATE INDEX idx_posts_gimnasio ON posts(gimnasio_id);
CREATE INDEX idx_progreso_fisico_usuario_fecha ON progreso_fisico(usuario_id, fecha_registro);

-- MAQUINAS

CREATE TABLE maquinas (
    maquina_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    video_url VARCHAR(255),
    ubi_img_url VARCHAR(255)
);

-- MODIFICACIÓN: EJERCICIOS ahora referencia máquina

ALTER TABLE EJERCICIOS
ADD COLUMN maquina_id BIGINT UNSIGNED NULL,
ADD CONSTRAINT fk_ejercicio_maquina
    FOREIGN KEY (maquina_id) REFERENCES MAQUINAS(maquina_id);