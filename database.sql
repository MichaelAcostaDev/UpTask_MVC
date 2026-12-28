CREATE TABLE IF NOT EXISTS usuarios (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(180) NOT NULL,
    password VARCHAR(255) NOT NULL,
    token VARCHAR(255) DEFAULT NULL,
    confirmado TINYINT(1) NOT NULL DEFAULT 0,
    PRIMARY KEY (id),
    UNIQUE KEY usuarios_email_unique (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS proyectos (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    proyecto VARCHAR(100) NOT NULL,
    url VARCHAR(32) NOT NULL,
    propietarioId INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY proyectos_url_unique (url),
    CONSTRAINT proyectos_propietario_fk
        FOREIGN KEY (propietarioId) REFERENCES usuarios(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS tareas (
    id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    estado TINYINT(1) NOT NULL DEFAULT 0,
    proyectoId INT UNSIGNED NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT tareas_proyecto_fk
        FOREIGN KEY (proyectoId) REFERENCES proyectos(id)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO usuarios (nombre, email, password, confirmado)
VALUES (
    'Local Demo',
    'demo@uptask.local',
    '$2y$12$YNHHjVJ5tQFausEuVJoiJuUTtwQiJSuJCnW2gWSyL3Cn.vohK86j2',
    1
)
ON DUPLICATE KEY UPDATE
    nombre = VALUES(nombre),
    password = VALUES(password),
    confirmado = VALUES(confirmado);
