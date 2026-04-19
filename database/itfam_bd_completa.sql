-- ============================================================
--  BASE DE DATOS COMPLETA - Instituto Tecnológico Fabio Amable Mota
--  Versión normalizada y lista para conectar con Laravel
--  Generada por: Equipo Backend (Nick & Wesley)
-- ============================================================

DROP DATABASE IF EXISTS itfam;
CREATE DATABASE itfam CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE itfam;

-- ============================================================
-- TABLA: areas
-- Especialidades / tracks del instituto
-- ============================================================
CREATE TABLE areas (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    codigo     VARCHAR(10)  NOT NULL UNIQUE,
    nombre     VARCHAR(100) NOT NULL,
    descripcion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

INSERT INTO areas (codigo, nombre) VALUES
('EE',   'Equipos Electrónicos'),
('CEPS', 'Cuidado de Enfermería y Promoción de la Salud'),
('IE',   'Instalaciones Eléctricas'),
('EV',   'Electromecánica de Vehículos'),
('MECA', 'Mecatrónica'),
('GAT',  'Gestión Administrativa y Tributaria'),
('DAAI', 'Desarrollo y Administración de Aplicaciones de Informática');


-- ============================================================
-- TABLA: materias
-- Materias transversales que se imparten en todos los cursos
-- ============================================================
CREATE TABLE materias (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(100) NOT NULL,
    area_id    INT UNSIGNED NULL COMMENT 'NULL = materia general/transversal',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (area_id) REFERENCES areas(id) ON DELETE SET NULL
);

INSERT INTO materias (nombre, area_id) VALUES
-- Materias generales (todas las especialidades)
('Lengua Española', NULL),
('Matemáticas', NULL),
('Ciencias Sociales', NULL),
('Ciencias Naturales', NULL),
('Educación Artística', NULL),
('Lenguas Extranjeras (Inglés)', NULL),
('Educación Física', NULL),
('Formación Orientada al Trabajo (FOT)', NULL),
-- Materias técnicas por especialidad
('Equipos Electrónicos - Técnica', (SELECT id FROM areas WHERE codigo='EE')),
('Cuidado de Enfermería - Técnica', (SELECT id FROM areas WHERE codigo='CEPS')),
('Instalaciones Eléctricas - Técnica', (SELECT id FROM areas WHERE codigo='IE')),
('Electromecánica de Vehículos - Técnica', (SELECT id FROM areas WHERE codigo='EV')),
('Mecatrónica - Técnica', (SELECT id FROM areas WHERE codigo='MECA')),
('Gestión Administrativa y Tributaria - Técnica', (SELECT id FROM areas WHERE codigo='GAT')),
('Desarrollo de Aplicaciones Informáticas - Técnica', (SELECT id FROM areas WHERE codigo='DAAI'));


-- ============================================================
-- TABLA: roles
-- Roles del sistema (para autenticación con Laravel)
-- ============================================================
CREATE TABLE roles (
    id     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE
);

INSERT INTO roles (nombre) VALUES
('admin'),
('maestro'),
('estudiante');


-- ============================================================
-- TABLA: maestros
-- Todos los docentes del centro
-- ============================================================
CREATE TABLE maestros (
    id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(150) NOT NULL,
    email          VARCHAR(100)  NULL,
    area_id        INT UNSIGNED  NULL COMMENT 'Área/especialidad principal',
    carga_horaria  VARCHAR(20)   NULL,
    activo         BOOLEAN       NOT NULL DEFAULT TRUE,
    created_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (area_id) REFERENCES areas(id) ON DELETE SET NULL
);

INSERT INTO maestros (nombre_completo, email, area_id, carga_horaria) VALUES
-- Lengua Española
('Simona Del Carmen Almanzar Leclerc', 'simonaalmanzar@itfam.edu.do', NULL, '40 Horas'),
('Vervelis Márquez Alcántara',         'vervelismarquez@itfam.edu.do', NULL, '40 Horas'),
('Nelson Antonio Arciega Espina',      NULL, NULL, '40 Horas'),
('Glennys Ventura Brito',              NULL, NULL, NULL),
-- Matemáticas
('Wilson Antonio Abreu Cardenes',      'wilsonabreu@itfam.edu.do', NULL, '40 Horas'),
('Yaderis Marine Bautista Batista',    'yaderisbautista@itfam.edu.do', NULL, '40 Horas'),
('Alan Hernandez',                     NULL, NULL, NULL),
('Jefree Antonio Contreras Medina',    NULL, NULL, NULL),
-- Ciencias Sociales
('Diomary Dominico Mosate',            'diomaridominico@itfam.edu.do', NULL, '40 Horas'),
('Salvador Encarnacion',               NULL, NULL, NULL),
('Crisania Rojas',                     NULL, NULL, NULL),
('Luisa Ramirez',                      NULL, NULL, '40 Horas'),
-- Ciencias Naturales
('Altagracia María Rivas De Rivas',    'altagraciarivas@itfam.edu.do', NULL, '40 Horas'),
('Criser Ventura Amador',              'criserventura@itfam.edu.do', NULL, '40 Horas'),
('Raysa Jaqueline Castro Mendez',      'raysacastro@itfam.edu.do', NULL, '40 Horas'),
('Elizabeth Marte García',             NULL, NULL, NULL),
-- Educación Física
('Sugey Josefina Sánchez Tejeda',      'sugeysanchez@itfam.edu.do', NULL, '40 Horas'),
('Omar Aquiles Medrano',               'amadomedina@itfam.edu.do', NULL, '40 Horas'),
('Juan Arias',                         'juanarias@itfam.edu.do', NULL, '40 Horas'),
-- GAT
('Esther De Los Santos',               NULL, (SELECT id FROM areas WHERE codigo='GAT'), NULL),
('Cricer Ventura',                     NULL, (SELECT id FROM areas WHERE codigo='GAT'), NULL),
('Diomary Dominico',                   'diomaridominico@itfam.edu.do', (SELECT id FROM areas WHERE codigo='GAT'), NULL),
('Arelis Altagracia Rijo Guerrero',    'arelisrijo@itfam.edu.do', (SELECT id FROM areas WHERE codigo='GAT'), '40 Horas'),
('Breiny Valencia',                    NULL, (SELECT id FROM areas WHERE codigo='GAT'), '40 Horas'),
-- DAAI
('Eddy Duran Guzmán',                  'eddyduran@itfam.edu.do', (SELECT id FROM areas WHERE codigo='DAAI'), '40 Horas'),
('Luis Estevez Correa',                NULL, (SELECT id FROM areas WHERE codigo='DAAI'), '40 Horas'),
('Niurkys Guzman',                     NULL, (SELECT id FROM areas WHERE codigo='DAAI'), NULL),
('Franny Herrera',                     NULL, (SELECT id FROM areas WHERE codigo='DAAI'), NULL),
-- CEPS
('Nidia Santana Arias',                NULL, (SELECT id FROM areas WHERE codigo='CEPS'), '40 Horas'),
('Emilia Josefina Duval Mendez',       NULL, (SELECT id FROM areas WHERE codigo='CEPS'), '40 Horas'),
-- IE
('Abraham Lima Mateo',                 'abrahanlima@itfam.edu.do', (SELECT id FROM areas WHERE codigo='IE'), '40 Horas'),
('Roberto Rodríguez Vargas',           'robertorodriguez@itfam.edu.do', (SELECT id FROM areas WHERE codigo='IE'), '40 Horas'),
('Maria Mercedes Heredia',             NULL, (SELECT id FROM areas WHERE codigo='IE'), NULL),
-- Mecatrónica
('Alexander Meran Vallejo',            NULL, (SELECT id FROM areas WHERE codigo='MECA'), '40 Horas'),
('Jesus Rosario Santana',              NULL, (SELECT id FROM areas WHERE codigo='MECA'), NULL),
-- EE
('Yonny De Los Santos',                NULL, (SELECT id FROM areas WHERE codigo='EE'), '40 Horas'),
('Angela Altagracia Sanchez Brujan',   NULL, (SELECT id FROM areas WHERE codigo='EE'), NULL),
-- EV
('Francis Charles',                    'charlesfrancis@itfam.edu.do', (SELECT id FROM areas WHERE codigo='EV'), '40 Horas');


-- ============================================================
-- TABLA: cursos
-- Cada sección del instituto (ej: "4to A GAT", "5to DAAI B")
-- ============================================================
CREATE TABLE cursos (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    grado      ENUM('4to','5to','6to') NOT NULL,
    seccion    VARCHAR(5)   NULL COMMENT 'A, B, C, etc.',
    area_id    INT UNSIGNED NOT NULL,
    maestro_id INT UNSIGNED NULL COMMENT 'Maestro titular/de área',
    nombre_completo VARCHAR(120) GENERATED ALWAYS AS
                    (CONCAT(grado, ' ', IFNULL(seccion,''), ' - ', area_id)) VIRTUAL,
    activo     BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (area_id)    REFERENCES areas(id),
    FOREIGN KEY (maestro_id) REFERENCES maestros(id) ON DELETE SET NULL
);

-- Helper: get maestro id by partial name
-- (done inline below)

INSERT INTO cursos (grado, seccion, area_id, maestro_id) VALUES
-- ===== 4TO =====
('4to', 'A',  (SELECT id FROM areas WHERE codigo='EE'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Alan Hernandez%' LIMIT 1)),
('4to', NULL, (SELECT id FROM areas WHERE codigo='CEPS'), NULL),
('4to', 'A',  (SELECT id FROM areas WHERE codigo='IE'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Maria Mercedes%' LIMIT 1)),
('4to', 'A',  (SELECT id FROM areas WHERE codigo='EV'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Francis Charles%' LIMIT 1)),
('4to', 'A',  (SELECT id FROM areas WHERE codigo='MECA'), NULL),
('4to', 'A',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Esther De Los Santos%' LIMIT 1)),
('4to', 'B',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Cricer Ventura%' LIMIT 1)),
('4to', 'C',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Diomary Dominico%' AND area_id IS NOT NULL LIMIT 1)),
('4to', 'A',  (SELECT id FROM areas WHERE codigo='DAAI'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Luis Estevez%' LIMIT 1)),
('4to', 'B',  (SELECT id FROM areas WHERE codigo='DAAI'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Franny Herrera%' LIMIT 1)),
-- ===== 5TO =====
('5to', 'A',  (SELECT id FROM areas WHERE codigo='CEPS'), NULL),
('5to', 'A',  (SELECT id FROM areas WHERE codigo='EE'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Angela%Brujan%' LIMIT 1)),
('5to', NULL, (SELECT id FROM areas WHERE codigo='IE'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Roberto Rodríguez%' LIMIT 1)),
('5to', NULL, (SELECT id FROM areas WHERE codigo='EV'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Juan Arias%' LIMIT 1)),
('5to', NULL, (SELECT id FROM areas WHERE codigo='MECA'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Jesus Rosario%' LIMIT 1)),
('5to', 'A',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Salvador Encarnacion%' LIMIT 1)),
('5to', 'B',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Glennys Ventura%' LIMIT 1)),
('5to', 'A',  (SELECT id FROM areas WHERE codigo='DAAI'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Eddy Duran%' LIMIT 1)),
('5to', 'B',  (SELECT id FROM areas WHERE codigo='DAAI'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Niurkys%' LIMIT 1)),
-- ===== 6TO =====
('6to', 'A',  (SELECT id FROM areas WHERE codigo='DAAI'), NULL),
('6to', 'B',  (SELECT id FROM areas WHERE codigo='DAAI'), NULL),
('6to', 'C',  (SELECT id FROM areas WHERE codigo='DAAI'), NULL),
('6to', 'A',  (SELECT id FROM areas WHERE codigo='GAT'), NULL),
('6to', 'B',  (SELECT id FROM areas WHERE codigo='GAT'), NULL),
('6to', 'C',  (SELECT id FROM areas WHERE codigo='GAT'),
                (SELECT id FROM maestros WHERE nombre_completo LIKE '%Crisania Rojas%' LIMIT 1)),
('6to', NULL, (SELECT id FROM areas WHERE codigo='MECA'), NULL),
('6to', NULL, (SELECT id FROM areas WHERE codigo='EV'), NULL),
('6to', NULL, (SELECT id FROM areas WHERE codigo='IE'), NULL),
('6to', NULL, (SELECT id FROM areas WHERE codigo='EE'), NULL),
('6to', NULL, (SELECT id FROM areas WHERE codigo='CEPS'), NULL);


-- ============================================================
-- TABLA: estudiantes
-- UN SOLO lugar para todos los estudiantes
-- ============================================================
CREATE TABLE estudiantes (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    apellidos   VARCHAR(100) NOT NULL,
    nombres     VARCHAR(100) NOT NULL,
    sexo        ENUM('M','F') NOT NULL,
    nacimiento  DATE NULL,
    activo      BOOLEAN NOT NULL DEFAULT TRUE,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);


-- ============================================================
-- TABLA: inscripciones
-- Qué estudiante está en qué curso (y en qué año escolar)
-- ============================================================
CREATE TABLE inscripciones (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    estudiante_id INT UNSIGNED NOT NULL,
    curso_id      INT UNSIGNED NOT NULL,
    anio_escolar  CHAR(9)      NOT NULL DEFAULT '2025-2026',
    numero_lista  INT UNSIGNED NULL,
    activo        BOOLEAN NOT NULL DEFAULT TRUE,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_inscripcion (estudiante_id, curso_id, anio_escolar),
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id) ON DELETE CASCADE,
    FOREIGN KEY (curso_id)      REFERENCES cursos(id)      ON DELETE CASCADE
);


-- ============================================================
-- TABLA: logros_errores
-- Registro de conducta / desempeño por estudiante
-- ============================================================
CREATE TABLE logros_errores (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    inscripcion_id  INT UNSIGNED NOT NULL,
    maestro_id      INT UNSIGNED NOT NULL,
    tipo            ENUM('logro','error') NOT NULL,
    descripcion     TEXT NOT NULL,
    accion_correctiva TEXT NULL COMMENT 'Solo si tipo = error',
    fecha           DATE NOT NULL DEFAULT (CURRENT_DATE),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (inscripcion_id) REFERENCES inscripciones(id) ON DELETE CASCADE,
    FOREIGN KEY (maestro_id)     REFERENCES maestros(id)      ON DELETE CASCADE
);


-- ============================================================
-- TABLA: meritos
-- Puntaje acumulado de méritos por estudiante por período
-- ============================================================
CREATE TABLE meritos (
    id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    inscripcion_id  INT UNSIGNED NOT NULL,
    periodo         VARCHAR(20)  NOT NULL COMMENT 'Ej: 1er Trimestre',
    puntos_logros   DECIMAL(5,2) NOT NULL DEFAULT 0,
    puntos_errores  DECIMAL(5,2) NOT NULL DEFAULT 0,
    promedio        DECIMAL(5,2) GENERATED ALWAYS AS (puntos_logros - puntos_errores) STORED,
    nivel           VARCHAR(30)  GENERATED ALWAYS AS (
        CASE
            WHEN (puntos_logros - puntos_errores) >= 90 THEN 'Excelente'
            WHEN (puntos_logros - puntos_errores) >= 75 THEN 'Muy Bueno'
            WHEN (puntos_logros - puntos_errores) >= 60 THEN 'Bueno'
            WHEN (puntos_logros - puntos_errores) >= 45 THEN 'Regular'
            ELSE 'Necesita Mejorar'
        END
    ) STORED,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_merito (inscripcion_id, periodo),
    FOREIGN KEY (inscripcion_id) REFERENCES inscripciones(id) ON DELETE CASCADE
);


-- ============================================================
-- TABLA: usuarios
-- Cuentas de acceso al sistema (para Laravel Auth)
-- ============================================================
CREATE TABLE usuarios (
    id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL UNIQUE,
    password     VARCHAR(255) NOT NULL,
    rol_id       INT UNSIGNED NOT NULL,
    maestro_id   INT UNSIGNED NULL,
    estudiante_id INT UNSIGNED NULL,
    remember_token VARCHAR(100) NULL,
    email_verified_at TIMESTAMP NULL,
    activo       BOOLEAN NOT NULL DEFAULT TRUE,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (rol_id)       REFERENCES roles(id),
    FOREIGN KEY (maestro_id)   REFERENCES maestros(id)    ON DELETE SET NULL,
    FOREIGN KEY (estudiante_id) REFERENCES estudiantes(id) ON DELETE SET NULL
);

-- Usuario admin por defecto (contraseña: admin1234 — cambiar en producción)
INSERT INTO usuarios (nombre, email, password, rol_id) VALUES
('Administrador ITFAM', 'admin@itfam.edu.do',
'$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi',  -- bcrypt de "password"
(SELECT id FROM roles WHERE nombre='admin'));


-- ============================================================
-- ============================================================
--   DATOS: ESTUDIANTES + INSCRIPCIONES
-- ============================================================
-- ============================================================

-- Helper procedure para insertar estudiante e inscribirlo en un curso
-- Uso interno del script — no necesario en producción Laravel
DELIMITER $$

CREATE PROCEDURE insertar_estudiante(
    IN p_apellidos   VARCHAR(100),
    IN p_nombres     VARCHAR(100),
    IN p_sexo        CHAR(1),
    IN p_nacimiento  DATE,
    IN p_numero      INT,
    IN p_grado       ENUM('4to','5to','6to'),
    IN p_seccion     VARCHAR(5),
    IN p_area_codigo VARCHAR(10)
)
BEGIN
    DECLARE v_est_id   INT UNSIGNED;
    DECLARE v_curso_id INT UNSIGNED;
    DECLARE v_area_id  INT UNSIGNED;

    SELECT id INTO v_area_id FROM areas WHERE codigo = p_area_codigo;

    SELECT id INTO v_curso_id FROM cursos
    WHERE grado = p_grado
        AND area_id = v_area_id
        AND (seccion = p_seccion OR (seccion IS NULL AND p_seccion IS NULL))
    LIMIT 1;

    INSERT INTO estudiantes (apellidos, nombres, sexo, nacimiento)
    VALUES (p_apellidos, p_nombres, p_sexo, p_nacimiento);

    SET v_est_id = LAST_INSERT_ID();

    INSERT INTO inscripciones (estudiante_id, curso_id, numero_lista, anio_escolar)
    VALUES (v_est_id, v_curso_id, p_numero, '2025-2026');
END$$

DELIMITER ;

-- ============================================================
-- 4TO EE (4to A - Alan Hernandez)
-- ============================================================
CALL insertar_estudiante('Abreu Cuevas','Roosvel Jesus','M','2010-04-20',1,'4to','A','EE');
CALL insertar_estudiante('Beltre Terrero','Maria Valley','F','2010-06-30',2,'4to','A','EE');
CALL insertar_estudiante('Betance Diaz','Gabriel Andres','M','2010-05-26',3,'4to','A','EE');
CALL insertar_estudiante('Collado Santana','Elian Zoel','M','2008-10-13',4,'4to','A','EE');
CALL insertar_estudiante('De Los Santos Contreras','Valery','F','2010-10-22',5,'4to','A','EE');
CALL insertar_estudiante('Duval Moreta','Manuel Abdiel','M','2011-02-07',6,'4to','A','EE');
CALL insertar_estudiante('Encarnacion Soriano','Maiker Elias','M','2009-05-18',7,'4to','A','EE');
CALL insertar_estudiante('Frias Caro','Enmanuel','M','2010-03-04',8,'4to','A','EE');
CALL insertar_estudiante('Guerrero Francis','Wesley Nicol','F','2010-12-05',9,'4to','A','EE');
CALL insertar_estudiante('Herrera Sosa','Marcos Jesus','M','2011-02-15',10,'4to','A','EE');
CALL insertar_estudiante('Jimenez Feliz','Wanel Elias','M','2010-12-09',11,'4to','A','EE');
CALL insertar_estudiante('Marchena Mendez','Juan','M','2010-02-26',12,'4to','A','EE');
CALL insertar_estudiante('Martinez','Adyrel Roque','M','2010-02-27',13,'4to','A','EE');
CALL insertar_estudiante('Melendez Fernandez','Marcos Aurelio','M','2010-01-25',14,'4to','A','EE');
CALL insertar_estudiante('Mojica Evangelista','Maicol Miguel','M','2010-09-05',15,'4to','A','EE');
CALL insertar_estudiante('Montero Berbere','Roanny Carolina','F','2011-02-23',16,'4to','A','EE');
CALL insertar_estudiante('Nivar Hernandez','Rodolfo Brenier','M','2010-01-04',17,'4to','A','EE');
CALL insertar_estudiante('Ortiz','Pavel Enrique','M','2010-07-26',18,'4to','A','EE');
CALL insertar_estudiante('Perdomo Perdomo','Brianna Yiranda','F','2009-05-12',19,'4to','A','EE');
CALL insertar_estudiante('Perez Guerrero','Jumarlyn','M','2010-07-02',20,'4to','A','EE');
CALL insertar_estudiante('Pozo Rosa','Shaeylin Esther','F','2010-11-16',21,'4to','A','EE');
CALL insertar_estudiante('Prebisterio','Dylan Alexis','M','2010-04-21',22,'4to','A','EE');
CALL insertar_estudiante('Rijo Camilo','Lisander Noel','M','2010-01-27',23,'4to','A','EE');
CALL insertar_estudiante('Torres Polanco','Heyden Bismarck','M','2010-11-16',24,'4to','A','EE');

-- ============================================================
-- 4TO CEPS
-- ============================================================
CALL insertar_estudiante('Amador Valdez','Arlenys','F',NULL,1,'4to',NULL,'CEPS');
CALL insertar_estudiante('Arias Peralta','Axel Adonis','M',NULL,2,'4to',NULL,'CEPS');
CALL insertar_estudiante('Barrientos Almanzar','Yaneliris Esther','F',NULL,3,'4to',NULL,'CEPS');
CALL insertar_estudiante('Caraballo','Luz Victoria','F',NULL,4,'4to',NULL,'CEPS');
CALL insertar_estudiante('Carmona Fernandez','Rachel Anyioli','F',NULL,5,'4to',NULL,'CEPS');
CALL insertar_estudiante('Castro Carvajal','Sarah Yoneirys','F',NULL,6,'4to',NULL,'CEPS');
CALL insertar_estudiante('De Leon Feliz','Dayelin Massiel','F',NULL,7,'4to',NULL,'CEPS');
CALL insertar_estudiante('Farias Lapaix','Luisa Maria','F',NULL,8,'4to',NULL,'CEPS');
CALL insertar_estudiante('Feliciano Reynoso','Rachely','F',NULL,9,'4to',NULL,'CEPS');
CALL insertar_estudiante('Feliz Carrasco','Danna Mel','F',NULL,10,'4to',NULL,'CEPS');
CALL insertar_estudiante('Florian Sena','Chantal Rubi','F',NULL,11,'4to',NULL,'CEPS');
CALL insertar_estudiante('Henriquez Urbaez','Jacson','M',NULL,12,'4to',NULL,'CEPS');
CALL insertar_estudiante('Hernandez Reyes','Andreina','F',NULL,13,'4to',NULL,'CEPS');
CALL insertar_estudiante('Javier Potroreal','Yafrissel','F',NULL,14,'4to',NULL,'CEPS');
CALL insertar_estudiante('Jimenez Ventura','Franchelis','F',NULL,15,'4to',NULL,'CEPS');
CALL insertar_estudiante('Lara Mateo','Yariellis','F',NULL,16,'4to',NULL,'CEPS');
CALL insertar_estudiante('Lebron Montero','Smellyn','F',NULL,17,'4to',NULL,'CEPS');
CALL insertar_estudiante('Mancebo Marte','Nunys Yafreyssy','F',NULL,18,'4to',NULL,'CEPS');
CALL insertar_estudiante('Mateo Diaz','Emely Pilar','F',NULL,19,'4to',NULL,'CEPS');
CALL insertar_estudiante('Medina Mejia','Hadassah','F',NULL,20,'4to',NULL,'CEPS');
CALL insertar_estudiante('Montilla Ventura','Hasly Michel','F',NULL,21,'4to',NULL,'CEPS');
CALL insertar_estudiante('Morel Vargas','Merelli Graciela','F',NULL,22,'4to',NULL,'CEPS');
CALL insertar_estudiante('Morfa Cotorreal','Astry Tatiana','F',NULL,23,'4to',NULL,'CEPS');
CALL insertar_estudiante('Moronta Marmolejos','Leslie Abigail','F',NULL,24,'4to',NULL,'CEPS');
CALL insertar_estudiante('Mota Perez','Katy Abigail','F',NULL,25,'4to',NULL,'CEPS');
CALL insertar_estudiante('Ortiz Suncar','Elaine Altagracia','F',NULL,26,'4to',NULL,'CEPS');
CALL insertar_estudiante('Santana La Chapel','Heidy Esmeralda','F',NULL,27,'4to',NULL,'CEPS');
CALL insertar_estudiante('Santana Rodriguez','Suileidy Kisary','F',NULL,28,'4to',NULL,'CEPS');
CALL insertar_estudiante('Valentin Soto','Jaylene','F',NULL,29,'4to',NULL,'CEPS');
CALL insertar_estudiante('Valoy Tordio','Genesis Maciel','F',NULL,30,'4to',NULL,'CEPS');

-- ============================================================
-- 4TO IE (Maria Mercedes Heredia)
-- ============================================================
CALL insertar_estudiante('Alseme','Wisbeline','F',NULL,1,'4to','A','IE');
CALL insertar_estudiante('Batista Ramirez','Alan Gabriel','M',NULL,2,'4to','A','IE');
CALL insertar_estudiante('Branagan Almonte','Isaias Robert','M',NULL,3,'4to','A','IE');
CALL insertar_estudiante('De La Cruz','Angel','M',NULL,4,'4to','A','IE');
CALL insertar_estudiante('Del Carmen Eusebio','Adelin Javier','M',NULL,5,'4to','A','IE');
CALL insertar_estudiante('Gomez','Waivers','M',NULL,6,'4to','A','IE');
CALL insertar_estudiante('Gutierrez Avellino','Junior Rafael','M',NULL,7,'4to','A','IE');
CALL insertar_estudiante('Jimenez Montero','Leidy Yuberlin','F',NULL,8,'4to','A','IE');
CALL insertar_estudiante('Lopez Jimenez','Idarmi Yasmin','F',NULL,9,'4to','A','IE');
CALL insertar_estudiante('Mella Fanfan','Joy Rafael','M',NULL,10,'4to','A','IE');
CALL insertar_estudiante('Montero','Ronny Samuel','M',NULL,11,'4to','A','IE');
CALL insertar_estudiante('Morfa','Justin Alberto','M',NULL,12,'4to','A','IE');
CALL insertar_estudiante('Morillo','Ashley Jazmin','F',NULL,13,'4to','A','IE');
CALL insertar_estudiante('Ogando Lugo','Merelin','F',NULL,14,'4to','A','IE');
CALL insertar_estudiante('Pena Polanco','Jan Luis','M',NULL,15,'4to','A','IE');
CALL insertar_estudiante('Pichardo Rodriguez','Raylin Alberto','M',NULL,16,'4to','A','IE');
CALL insertar_estudiante('Quelix Polanco','Esthward','M',NULL,17,'4to','A','IE');
CALL insertar_estudiante('Ramirez Gomes','Enmanuel','M',NULL,18,'4to','A','IE');
CALL insertar_estudiante('Rodriguez Martinez','Jowen Esthir','M',NULL,19,'4to','A','IE');
CALL insertar_estudiante('Santos Rondon','Leudy','M',NULL,20,'4to','A','IE');

-- ============================================================
-- 4TO EV (Francis Charles)
-- ============================================================
CALL insertar_estudiante('Alceme','Jenny','F',NULL,1,'4to','A','EV');
CALL insertar_estudiante('Arias Lora','Darwin Alexis','M',NULL,2,'4to','A','EV');
CALL insertar_estudiante('Barrios Marcano','Richard Alejandro','M',NULL,3,'4to','A','EV');
CALL insertar_estudiante('Caceresmartinez','Johansel Alexander','M',NULL,4,'4to','A','EV');
CALL insertar_estudiante('Caraballo Florian','Jose Francisco','M',NULL,5,'4to','A','EV');
CALL insertar_estudiante('De La Cruz Ruiz','Jose Alexander','M',NULL,6,'4to','A','EV');
CALL insertar_estudiante('De Leon Reyes','Ysael','M',NULL,7,'4to','A','EV');
CALL insertar_estudiante('Del Rosario Hernandez','Ricardo Jatniel','M',NULL,8,'4to','A','EV');
CALL insertar_estudiante('Dipre Martinez','Jean Michael','M',NULL,9,'4to','A','EV');
CALL insertar_estudiante('Fabian','Yonjandy Marcelino','M',NULL,10,'4to','A','EV');
CALL insertar_estudiante('Ferreras Medina','Roniel','M',NULL,11,'4to','A','EV');
CALL insertar_estudiante('La Vista Rojas','Danna Isabella','F',NULL,12,'4to','A','EV');
CALL insertar_estudiante('Lamar Sanchez','Jeshley','F',NULL,13,'4to','A','EV');
CALL insertar_estudiante('Leon Sidney','Daniela','F',NULL,14,'4to','A','EV');
CALL insertar_estudiante('Mejia Pimentel','Ilianny','F',NULL,15,'4to','A','EV');
CALL insertar_estudiante('Montero Montero','Darlin','M',NULL,16,'4to','A','EV');
CALL insertar_estudiante('Nina Ortiz','Spencer Jose','M',NULL,17,'4to','A','EV');
CALL insertar_estudiante('Rojas De Jesus','Samuel Armando','M',NULL,18,'4to','A','EV');
CALL insertar_estudiante('Santiago Moreta','Rosmeiri','F',NULL,19,'4to','A','EV');
CALL insertar_estudiante('Sosa','Josemanuel','M',NULL,20,'4to','A','EV');
CALL insertar_estudiante('Vallana De La Cruz','Enguel','M',NULL,21,'4to','A','EV');

-- ============================================================
-- 4TO MECATRONICA
-- ============================================================
CALL insertar_estudiante('Adames Vidal','Amin Arturo','M',NULL,1,'4to','A','MECA');
CALL insertar_estudiante('Baez Garcia','Isabel Avigail','F',NULL,2,'4to','A','MECA');
CALL insertar_estudiante('Baez Tejeda','Astrid Carolina','F',NULL,3,'4to','A','MECA');
CALL insertar_estudiante('Basilis Garcia','Diana Rosalba','F',NULL,4,'4to','A','MECA');
CALL insertar_estudiante('Bocio Trinidad','Milagros Dessire','F',NULL,5,'4to','A','MECA');
CALL insertar_estudiante('Canals Quezada','Rosemy','F',NULL,6,'4to','A','MECA');
CALL insertar_estudiante('Castillo','Yessy','F',NULL,7,'4to','A','MECA');
CALL insertar_estudiante('Duarte De Los Santos','Margaret','F',NULL,8,'4to','A','MECA');
CALL insertar_estudiante('Encarnacion Victoriano','Luis Mario','M',NULL,9,'4to','A','MECA');
CALL insertar_estudiante('Feliz Pimentel','Erick Jonas','M',NULL,10,'4to','A','MECA');
CALL insertar_estudiante('Fernandez Bocio','Abigail','F',NULL,11,'4to','A','MECA');
CALL insertar_estudiante('Fernandez Suero','Jefferson','M',NULL,12,'4to','A','MECA');
CALL insertar_estudiante('Ferrer Romero','Erick Sebastian','M',NULL,13,'4to','A','MECA');
CALL insertar_estudiante('Garcia','Cristal Marie','F',NULL,14,'4to','A','MECA');
CALL insertar_estudiante('Genao Quezada','Genesis Nicole','F',NULL,15,'4to','A','MECA');
CALL insertar_estudiante('Geronimo Cabrera','Christian','M',NULL,16,'4to','A','MECA');
CALL insertar_estudiante('Gomez Mora','Joel Isaac','M',NULL,17,'4to','A','MECA');
CALL insertar_estudiante('Guzman Taveras','Karol Rolesii','F',NULL,18,'4to','A','MECA');
CALL insertar_estudiante('Heredia','Abigail','F',NULL,19,'4to','A','MECA');
CALL insertar_estudiante('Herrera Romero','Chris Adrian','M',NULL,20,'4to','A','MECA');
CALL insertar_estudiante('Morales','Aaron Josue','M',NULL,21,'4to','A','MECA');
CALL insertar_estudiante('Nunez Ramirez','Isaac Benjamin','M',NULL,22,'4to','A','MECA');
CALL insertar_estudiante('Olacio Perez','Elian Alexander','M',NULL,23,'4to','A','MECA');
CALL insertar_estudiante('Pequero','Miguel Ariel','M',NULL,24,'4to','A','MECA');
CALL insertar_estudiante('Puello Segura','Hamley Saul','M',NULL,25,'4to','A','MECA');
CALL insertar_estudiante('Reyes Contreras','Maick Dylan','M',NULL,26,'4to','A','MECA');
CALL insertar_estudiante('Rodriguez Frias','Jordanl','M',NULL,27,'4to','A','MECA');
CALL insertar_estudiante('Rosso Guzman','Wansel Gabriel','M',NULL,28,'4to','A','MECA');
CALL insertar_estudiante('Sanchez Arias','Laishe Deivellys','F',NULL,29,'4to','A','MECA');
CALL insertar_estudiante('Santos Jerez','Jesus Emmanuel','M',NULL,30,'4to','A','MECA');
CALL insertar_estudiante('Taveras','Kevin Alexandar','M',NULL,31,'4to','A','MECA');
CALL insertar_estudiante('Vasquez','Eliana','F',NULL,32,'4to','A','MECA');
CALL insertar_estudiante('Veras Guzman','Annia Leonedys','F',NULL,33,'4to','A','MECA');

-- ============================================================
-- 4TO GAT A (Esther De Los Santos)
-- ============================================================
CALL insertar_estudiante('Abad Alcantara','Arodys Estefany','F','2010-12-28',1,'4to','A','GAT');
CALL insertar_estudiante('Acosta Montero','Chantal','F','2010-09-04',2,'4to','A','GAT');
CALL insertar_estudiante('Adames De Jesus','Jader Estefani','F','2010-05-21',3,'4to','A','GAT');
CALL insertar_estudiante('Adames Luciano','Emely Alexa','F','2010-09-28',4,'4to','A','GAT');
CALL insertar_estudiante('Alonzo Veras','Liss Marie','F','2011-01-28',5,'4to','A','GAT');
CALL insertar_estudiante('Aracena Antuna','Randy Manuel','M','2010-03-01',6,'4to','A','GAT');
CALL insertar_estudiante('Baez Coronado','Dariel','M','2010-08-12',7,'4to','A','GAT');
CALL insertar_estudiante('Calderon Medina','Jeyson Gabriel','M','2009-03-25',8,'4to','A','GAT');
CALL insertar_estudiante('Camacho Rodriguez','Sarai','F','2009-09-29',9,'4to','A','GAT');
CALL insertar_estudiante('Candelario Lopez','Sheila','F','2010-10-30',10,'4to','A','GAT');
CALL insertar_estudiante('De La Cruz Marte','Raquel','F','2010-01-08',11,'4to','A','GAT');
CALL insertar_estudiante('Del Rosario','Camila','F','2010-05-20',12,'4to','A','GAT');
CALL insertar_estudiante('Espinal Reyes','Erika','F','2010-04-09',13,'4to','A','GAT');
CALL insertar_estudiante('Fernandez Diaz','Katherine','F','2010-07-12',14,'4to','A','GAT');
CALL insertar_estudiante('Gonzalez Urena','Miguel','M','2010-02-14',15,'4to','A','GAT');
CALL insertar_estudiante('Hernandez Lopez','Nicole','F','2010-06-02',16,'4to','A','GAT');
CALL insertar_estudiante('Jimenez Rodriguez','Alberto','M','2010-03-19',17,'4to','A','GAT');
CALL insertar_estudiante('Lopez Vargas','Daniela','F','2010-08-23',18,'4to','A','GAT');
CALL insertar_estudiante('Martinez Perez','Ashley','F','2010-09-10',19,'4to','A','GAT');
CALL insertar_estudiante('Medina Rosario','Luis','M','2010-05-16',20,'4to','A','GAT');
CALL insertar_estudiante('Mendez Paulino','Carmen','F','2010-12-01',21,'4to','A','GAT');
CALL insertar_estudiante('Perez Castillo','Anderson','M','2010-07-27',22,'4to','A','GAT');
CALL insertar_estudiante('Rodriguez Peralta','Marilyn','F','2010-02-06',23,'4to','A','GAT');
CALL insertar_estudiante('Santos Garcia','Jennifer','F','2010-03-11',24,'4to','A','GAT');

-- ============================================================
-- 4TO GAT B (Cricer Ventura)
-- ============================================================
CALL insertar_estudiante('De Jesus Roa','Anailys Camila','F','2010-08-20',1,'4to','B','GAT');
CALL insertar_estudiante('Dino Fragoso','Ilianny Lucia','F','2010-01-28',2,'4to','B','GAT');
CALL insertar_estudiante('Escoboso Feliz','Sherby Fernanda','F','2010-03-28',3,'4to','B','GAT');
CALL insertar_estudiante('Espinosa Rodriguez','Annie Escarlet','F','2010-03-03',4,'4to','B','GAT');
CALL insertar_estudiante('Garcia Ramirez','Clarisleydi','F','2010-12-04',5,'4to','B','GAT');
CALL insertar_estudiante('Gomez Guzman','Janser Johnniel','M','2011-02-01',6,'4to','B','GAT');
CALL insertar_estudiante('Gonzalez Maria','Genesis','F','2010-09-28',7,'4to','B','GAT');
CALL insertar_estudiante('Hernandez De Leon','Isabel Marie','F','2010-04-30',8,'4to','B','GAT');
CALL insertar_estudiante('Hernandez Ventura','Lisanlly','F','2010-12-10',9,'4to','B','GAT');
CALL insertar_estudiante('Inoa Hernandez','Ambar Andreina','F','2010-01-19',10,'4to','B','GAT');
CALL insertar_estudiante('Jaquez Delgado','Dayra Nazaret','F','2010-06-17',11,'4to','B','GAT');
CALL insertar_estudiante('Javier Taveras','Fariela','F','2010-10-18',12,'4to','B','GAT');
CALL insertar_estudiante('Liriano','Leanny','F','2009-11-20',13,'4to','B','GAT');
CALL insertar_estudiante('Lopez Reyes','Yadira','F','2010-04-20',14,'4to','B','GAT');
CALL insertar_estudiante('Lorenzo Heredia','Perla Nicol','F','2010-08-27',15,'4to','B','GAT');
CALL insertar_estudiante('Mancebo Belen','Jandry Michell','F','2010-12-14',16,'4to','B','GAT');
CALL insertar_estudiante('Matos Rodriguez','Maria Fernanda','F','2011-01-12',17,'4to','B','GAT');
CALL insertar_estudiante('Medina','Yamilet','F','2011-04-18',18,'4to','B','GAT');
CALL insertar_estudiante('Medina Espinosa','Amalia Michell','F','2010-02-12',19,'4to','B','GAT');
CALL insertar_estudiante('Mendez Mateo','Perla Massiel','F','2011-01-21',20,'4to','B','GAT');
CALL insertar_estudiante('Mesa Amador','Nailyn','F','2009-02-14',21,'4to','B','GAT');
CALL insertar_estudiante('Montero Montero','Yamilka','F','2010-12-16',22,'4to','B','GAT');
CALL insertar_estudiante('Morillo Hernandez','Jomairy','F','2010-08-16',23,'4to','B','GAT');
CALL insertar_estudiante('Orozco Montero','Madelin Sofia','F','2010-05-18',24,'4to','B','GAT');
CALL insertar_estudiante('Ortiz Reyes','Ashley','F','2010-07-16',25,'4to','B','GAT');
CALL insertar_estudiante('Ozuna Ogando','Nicauri','F','2009-02-09',26,'4to','B','GAT');
CALL insertar_estudiante('Sanchez Mateo','Luis Manuel','M','2010-03-24',27,'4to','B','GAT');

-- ============================================================
-- 4TO GAT C (Diomary Dominico)
-- ============================================================
CALL insertar_estudiante('Barrera De La Cruz','Sheila Estefani','F','2010-07-07',1,'4to','C','GAT');
CALL insertar_estudiante('Diaz Vasquez','Kiara Betzaida','F','2010-08-31',2,'4to','C','GAT');
CALL insertar_estudiante('Gonzalez Zarzuela','Anderson','M',NULL,3,'4to','C','GAT');
CALL insertar_estudiante('Nivar Encarnacion','Elianna Rachel','F','2010-01-07',4,'4to','C','GAT');
CALL insertar_estudiante('Nunez Carrasco','Carla Jhiret','F','2010-09-10',5,'4to','C','GAT');
CALL insertar_estudiante('Nunez Sanchez','Sorielly Esmailin','F','2010-10-08',6,'4to','C','GAT');
CALL insertar_estudiante('Padilla Robles','Nahomy Nicole','F','2010-05-04',7,'4to','C','GAT');
CALL insertar_estudiante('Pena De La Cruz','Wisneiry Solang','F','2010-08-13',8,'4to','C','GAT');
CALL insertar_estudiante('Pena Segura','Carla Berenice','F','2010-01-19',9,'4to','C','GAT');
CALL insertar_estudiante('Perez','Wesly Aimar','F','2009-01-13',10,'4to','C','GAT');
CALL insertar_estudiante('Perez Martinez','Shirley Madelaine','F','2010-10-28',11,'4to','C','GAT');
CALL insertar_estudiante('Polanco Duarte','Chantal','F','2010-10-18',12,'4to','C','GAT');
CALL insertar_estudiante('Puello Perez','Angel De Jesus','M','2009-12-08',13,'4to','C','GAT');
CALL insertar_estudiante('Ramirez Familia','Lisbeth','F','2010-03-24',14,'4to','C','GAT');
CALL insertar_estudiante('Ramirez Ramirez','Eridania','F','2010-04-12',15,'4to','C','GAT');
CALL insertar_estudiante('Rijo De La Rosa','Esmeling','M','2010-01-20',16,'4to','C','GAT');
CALL insertar_estudiante('Rodriguez De La Cruz','Lisbeth','F','2010-08-25',17,'4to','C','GAT');
CALL insertar_estudiante('Rosario Mejia','Emely','F','2010-11-20',18,'4to','C','GAT');
CALL insertar_estudiante('Rosso Guzman','Wisleidy','F','2011-01-15',19,'4to','C','GAT');
CALL insertar_estudiante('Sanchez Garcia','Angely','F','2010-08-28',20,'4to','C','GAT');
CALL insertar_estudiante('Santos Rosario','Ashley','F','2010-11-24',21,'4to','C','GAT');
CALL insertar_estudiante('Sosa Encarnacion','Vielka','F','2010-05-18',22,'4to','C','GAT');
CALL insertar_estudiante('Suarez Suero','Yalina','F','2010-02-14',23,'4to','C','GAT');
CALL insertar_estudiante('Tejeda Amancio','Darleny','F','2009-11-22',24,'4to','C','GAT');
CALL insertar_estudiante('Valdez Ramirez','Landy','M','2009-10-04',25,'4to','C','GAT');
CALL insertar_estudiante('Vargas Perez','Cristal','F','2010-06-30',26,'4to','C','GAT');

-- ============================================================
-- 4TO DAAI A (Luis Estevez)
-- ============================================================
CALL insertar_estudiante('Acosta Carpio','Franklin Emmanuel','M','2010-12-10',1,'4to','A','DAAI');
CALL insertar_estudiante('Andre','Kimberly','F','2010-07-08',2,'4to','A','DAAI');
CALL insertar_estudiante('Aquino Tavera','Melany Lorianny','F','2010-06-23',3,'4to','A','DAAI');
CALL insertar_estudiante('Aracena Guzman','Adam','M','2010-07-15',4,'4to','A','DAAI');
CALL insertar_estudiante('Arias','Obbie Johansel','M','2010-10-14',5,'4to','A','DAAI');
CALL insertar_estudiante('Betances Beras','Ashanty','F','2010-03-04',6,'4to','A','DAAI');
CALL insertar_estudiante('Brea Caraballo','Jaycob Rafael','M','2010-08-02',7,'4to','A','DAAI');
CALL insertar_estudiante('Brito Guerrero','Engel Alexander','M','2010-07-01',8,'4to','A','DAAI');
CALL insertar_estudiante('Carrasco Perez','Dairy Alexa','F','2010-10-16',9,'4to','A','DAAI');
CALL insertar_estudiante('Castillo Torres','Danna Charibel','F',NULL,10,'4to','A','DAAI');
CALL insertar_estudiante('De la Rosa Corporan','Alexa Deyanira','F','2010-03-03',11,'4to','A','DAAI');
CALL insertar_estudiante('De La Rosa Florentino','Belinda','F','2010-07-15',12,'4to','A','DAAI');
CALL insertar_estudiante('De Leon De La Cruz','Brayan Johansel','M','2011-01-13',13,'4to','A','DAAI');
CALL insertar_estudiante('De Leon Moreta','Esmeralda','F','2010-08-14',14,'4to','A','DAAI');
CALL insertar_estudiante('De Los Santos','Mianicole','F','2010-11-17',15,'4to','A','DAAI');
CALL insertar_estudiante('Diaz Cortes','Angel','M','2010-07-03',16,'4to','A','DAAI');
CALL insertar_estudiante('Feliz Manon','Seydi Michel','F','2010-12-07',17,'4to','A','DAAI');
CALL insertar_estudiante('Ferreras Reyes','Raynert Antonio','M','2010-10-02',18,'4to','A','DAAI');
CALL insertar_estudiante('Garo Vasquez','Yeifry','M','2010-07-29',19,'4to','A','DAAI');
CALL insertar_estudiante('Geronimo Ramirez','Johandry','M','2010-07-02',20,'4to','A','DAAI');
CALL insertar_estudiante('Guzman Nunez','Stacy Nicole','F','2010-02-09',21,'4to','A','DAAI');
CALL insertar_estudiante('Heredia Perez','Jandry Alexander','M','2010-10-31',22,'4to','A','DAAI');
CALL insertar_estudiante('Hernandez Gonzalez','Anyela','F','2010-10-13',23,'4to','A','DAAI');
CALL insertar_estudiante('Lara','Isis Nicole','F','2010-03-12',24,'4to','A','DAAI');
CALL insertar_estudiante('Monegro Morel','Marcos David','M','2010-04-09',25,'4to','A','DAAI');
CALL insertar_estudiante('Montero Lebron','Arisnel','F','2010-11-28',26,'4to','A','DAAI');
CALL insertar_estudiante('Moronta','Perla','F','2010-01-14',27,'4to','A','DAAI');
CALL insertar_estudiante('Olivero Rodriguez','Luis Angel','M','2011-01-20',28,'4to','A','DAAI');
CALL insertar_estudiante('Pimentel Polanco','Alba Luz','F','2010-11-14',29,'4to','A','DAAI');
CALL insertar_estudiante('Reyes Cordero','Cristal','F','2010-07-28',30,'4to','A','DAAI');
CALL insertar_estudiante('Reyes Medina','Lisandro David','M','2010-04-20',31,'4to','A','DAAI');
CALL insertar_estudiante('Sanabia Perez','Adonys','M','2010-08-01',32,'4to','A','DAAI');
CALL insertar_estudiante('Torres Perez','Nicole','F','2011-04-18',33,'4to','A','DAAI');

-- ============================================================
-- 4TO DAAI B (Franny Herrera)
-- ============================================================
CALL insertar_estudiante('Castillo','Joshua Mackenzie','M',NULL,1,'4to','B','DAAI');
CALL insertar_estudiante('Matos Guzman','Moises Aaron','M','2010-10-03',2,'4to','B','DAAI');
CALL insertar_estudiante('Mendoza Lamar','Douglas Ezequiel','M','2010-11-02',3,'4to','B','DAAI');
CALL insertar_estudiante('Meran','Liliandri','F','2010-06-02',4,'4to','B','DAAI');
CALL insertar_estudiante('Mercedes Mota','Johannuel Valentin','M','2010-06-14',5,'4to','B','DAAI');
CALL insertar_estudiante('Montero Batista','Jaycee Wilmarie','F','2010-08-11',6,'4to','B','DAAI');
CALL insertar_estudiante('Montero Medina','Jeremy Enmanuel','M','2010-05-18',7,'4to','B','DAAI');
CALL insertar_estudiante('Morillo Garcia','Darilin Calanna','F','2010-11-30',8,'4to','B','DAAI');
CALL insertar_estudiante('Nunes Medina','Gloriaan Marie','F','2009-10-30',9,'4to','B','DAAI');
CALL insertar_estudiante('Palen Medina','Beyanmi Alayn','M','2010-10-25',10,'4to','B','DAAI');
CALL insertar_estudiante('Pena Rodriguez','Rafael Antonio','M','2010-04-24',11,'4to','B','DAAI');
CALL insertar_estudiante('Perez Contreras','Angel Rayniel','M','2010-04-12',12,'4to','B','DAAI');
CALL insertar_estudiante('Perez De Los Santos','Ashley Lismairys','F','2010-09-24',13,'4to','B','DAAI');
CALL insertar_estudiante('Perez Espinal','Juan Alexis Junior','M','2010-02-22',14,'4to','B','DAAI');
CALL insertar_estudiante('Pinales Melendez','Valery Karlenny','F','2011-01-11',15,'4to','B','DAAI');
CALL insertar_estudiante('Quezada','Jensi Fabian','M','2009-11-05',16,'4to','B','DAAI');
CALL insertar_estudiante('Quezada Reyes','Mario Slyker','M',NULL,17,'4to','B','DAAI');
CALL insertar_estudiante('Ramirez Aviles','Shelsy Heyribel','F','2010-07-27',18,'4to','B','DAAI');
CALL insertar_estudiante('Ramirez Garcia','Lia Cristell','F','2011-02-09',19,'4to','B','DAAI');
CALL insertar_estudiante('Reyes Cordero','Cristopher','M','2010-07-28',20,'4to','B','DAAI');
CALL insertar_estudiante('Reyes Heredia','Jandy Manuel','M','2010-12-07',21,'4to','B','DAAI');
CALL insertar_estudiante('Reyes Lopez','Jan Luis','M','2008-01-20',22,'4to','B','DAAI');
CALL insertar_estudiante('Reyes Ogando','Maikel Alexander','M','2010-03-02',23,'4to','B','DAAI');
CALL insertar_estudiante('Rodriguez Jimenez','Angel Daniel','M','2010-08-30',24,'4to','B','DAAI');
CALL insertar_estudiante('Rosario Hernandez','Perla Marie','F','2010-10-18',25,'4to','B','DAAI');
CALL insertar_estudiante('Santana De Los Santos','Yosmairy','F','2010-08-04',26,'4to','B','DAAI');
CALL insertar_estudiante('Savinon Perez','Yulismel Nicol','F','2010-03-24',27,'4to','B','DAAI');
CALL insertar_estudiante('Segura Mateo','Yancarlos','M','2009-12-08',28,'4to','B','DAAI');
CALL insertar_estudiante('Sosa Lopez','Angel Gabriel','M','2010-02-14',29,'4to','B','DAAI');
CALL insertar_estudiante('Terrero Jimenez','Johanny Mercedes','F','2010-06-25',30,'4to','B','DAAI');
CALL insertar_estudiante('Valenzuela De Los Santos','Arisleidy','F','2010-11-20',31,'4to','B','DAAI');
CALL insertar_estudiante('Vargas','Luis Manuel','M','2009-12-16',32,'4to','B','DAAI');

-- ============================================================
-- 5TO CEPS A
-- ============================================================
CALL insertar_estudiante('Beltre Beltre','Claritza','F',NULL,1,'5to','A','CEPS');
CALL insertar_estudiante('Cabrera Martinez','Nashla Rosalis','F',NULL,2,'5to','A','CEPS');
CALL insertar_estudiante('Castillo Morillo','Yasmeily Lisbeth','F',NULL,3,'5to','A','CEPS');
CALL insertar_estudiante('Cuevas Arias','Valery Mariel','F',NULL,4,'5to','A','CEPS');
CALL insertar_estudiante('De los Santos Contreras','Yadexis','F',NULL,5,'5to','A','CEPS');
CALL insertar_estudiante('Ferreras Ramirez','Franchesca Aidee','F',NULL,6,'5to','A','CEPS');
CALL insertar_estudiante('Frias Liriano','Abner Arturo','M',NULL,7,'5to','A','CEPS');
CALL insertar_estudiante('Goris Villegas','Rita Julissa','F',NULL,8,'5to','A','CEPS');
CALL insertar_estudiante('Guerrero Francisco','Arlin Marie','F',NULL,9,'5to','A','CEPS');
CALL insertar_estudiante('Jimenez Garcia','Scarlet Alexa','F',NULL,10,'5to','A','CEPS');
CALL insertar_estudiante('Leon Jimenez','Sarah Camile','F',NULL,11,'5to','A','CEPS');
CALL insertar_estudiante('Mejia Martinez','Perla Paola','F',NULL,12,'5to','A','CEPS');
CALL insertar_estudiante('Moreno Felix','Doranny Mariel','F',NULL,13,'5to','A','CEPS');
CALL insertar_estudiante('Paredes','Carlos Geomar','M',NULL,14,'5to','A','CEPS');
CALL insertar_estudiante('Peguero Beato','Nayalisbeth','F',NULL,15,'5to','A','CEPS');
CALL insertar_estudiante('Pilar Naut','Erika Charlin','F',NULL,16,'5to','A','CEPS');
CALL insertar_estudiante('Reyes Vallejo','Christie Alainne','F',NULL,17,'5to','A','CEPS');
CALL insertar_estudiante('Rodriguez Benitez','Franchesca Aymex','F',NULL,18,'5to','A','CEPS');
CALL insertar_estudiante('Tejada Reyes','Elizabeth','F',NULL,19,'5to','A','CEPS');
CALL insertar_estudiante('Valdez Ortiz','Mariel Liz','F',NULL,20,'5to','A','CEPS');
CALL insertar_estudiante('Vargas Mercede','Dasiris Yohanna','F',NULL,21,'5to','A','CEPS');
CALL insertar_estudiante('Zabala Ramirez','Yaimil','F',NULL,22,'5to','A','CEPS');

-- ============================================================
-- 5TO EE A (Angela Brujan)
-- ============================================================
CALL insertar_estudiante('Almonte Herrera','Gerald Manuel','M',NULL,1,'5to','A','EE');
CALL insertar_estudiante('Balbuena Martinez','Luis Angel','M',NULL,2,'5to','A','EE');
CALL insertar_estudiante('Garcia Gomez','Dalvin Daniel','M',NULL,3,'5to','A','EE');
CALL insertar_estudiante('Guzman Mella','Ana Wilkania Miguelina','F',NULL,4,'5to','A','EE');
CALL insertar_estudiante('Martinez Liranzo','Warlenys','F',NULL,5,'5to','A','EE');
CALL insertar_estudiante('Melendez Encarnacion','Owen','M',NULL,6,'5to','A','EE');
CALL insertar_estudiante('Mella Martin','Luis Ricardo','M',NULL,7,'5to','A','EE');
CALL insertar_estudiante('Pimentel Santos','Justin Leonel','M',NULL,8,'5to','A','EE');
CALL insertar_estudiante('Ramirez Michel','Yassiel Neftaly','M',NULL,9,'5to','A','EE');
CALL insertar_estudiante('Rodriguez Guerrero','Mireya Michelle','F',NULL,10,'5to','A','EE');
CALL insertar_estudiante('Rosario de los Santos','Ashanty Altagracia','F',NULL,11,'5to','A','EE');
CALL insertar_estudiante('Soto Mieses','Gadiel Omar','M',NULL,12,'5to','A','EE');
CALL insertar_estudiante('Trinidad Florian','Brianda','F',NULL,13,'5to','A','EE');
CALL insertar_estudiante('Vicente Cruz','Genesis','F',NULL,14,'5to','A','EE');

-- ============================================================
-- 5TO IE / ELECTRICIDAD (Roberto Rodriguez)
-- ============================================================
CALL insertar_estudiante('Cruz Espinosa','Yirandi','F',NULL,1,'5to',NULL,'IE');
CALL insertar_estudiante('David','Fredreek Gauis','M',NULL,2,'5to',NULL,'IE');
CALL insertar_estudiante('De Dios Cuevas','Ashley Michell','F',NULL,3,'5to',NULL,'IE');
CALL insertar_estudiante('Garcia Pichardo','Genery Maria','F',NULL,4,'5to',NULL,'IE');
CALL insertar_estudiante('Genard Genard','Dief','M',NULL,5,'5to',NULL,'IE');
CALL insertar_estudiante('Glass Reinoso','Saul Enrique','M',NULL,6,'5to',NULL,'IE');
CALL insertar_estudiante('Jimenez','Samara','F',NULL,7,'5to',NULL,'IE');
CALL insertar_estudiante('King','Yosmeldy Esperanza','F',NULL,8,'5to',NULL,'IE');
CALL insertar_estudiante('Liz Noboa','Marielis','F',NULL,9,'5to',NULL,'IE');
CALL insertar_estudiante('Montero Daniel','Elizel','M',NULL,10,'5to',NULL,'IE');
CALL insertar_estudiante('Montero Galarza','Yuniel','M',NULL,11,'5to',NULL,'IE');
CALL insertar_estudiante('Montero Trinidad','Onelis','M',NULL,12,'5to',NULL,'IE');
CALL insertar_estudiante('Ogando Paredes','Greisi Elena','F',NULL,13,'5to',NULL,'IE');
CALL insertar_estudiante('Ramos Leyba','Francis','M',NULL,14,'5to',NULL,'IE');
CALL insertar_estudiante('Rodriguez Medina','Darwin','M',NULL,15,'5to',NULL,'IE');
CALL insertar_estudiante('Tolentino Almonte','Emmely Lizbeth','F',NULL,16,'5to',NULL,'IE');

-- ============================================================
-- 5TO EV (Juan Arias)
-- ============================================================
CALL insertar_estudiante('Almonte Rosario','Christopher Vladimir','M',NULL,1,'5to',NULL,'EV');
CALL insertar_estudiante('Cabrera Montero','Justin Jadriel','M',NULL,2,'5to',NULL,'EV');
CALL insertar_estudiante('Canario Montero','Awdry','F',NULL,3,'5to',NULL,'EV');
CALL insertar_estudiante('Caraballo Taveras','Wilking Jhoel','M',NULL,4,'5to',NULL,'EV');
CALL insertar_estudiante('Castillo','Cristopher','M',NULL,5,'5to',NULL,'EV');
CALL insertar_estudiante('Castillo Suarez','Samuel','M',NULL,6,'5to',NULL,'EV');
CALL insertar_estudiante('De los Santos Alberto','Yohan Manuel','M',NULL,7,'5to',NULL,'EV');
CALL insertar_estudiante('Estrella Serrano','Byron','M',NULL,8,'5to',NULL,'EV');
CALL insertar_estudiante('Etnel Montero','Gianny Alexander','M',NULL,9,'5to',NULL,'EV');
CALL insertar_estudiante('Ferrand Matias','Luis Ernesto','M',NULL,10,'5to',NULL,'EV');
CALL insertar_estudiante('Matos Vargas','Yulienser','M',NULL,11,'5to',NULL,'EV');
CALL insertar_estudiante('Mendez Matos','Amy Alaysha','F',NULL,12,'5to',NULL,'EV');
CALL insertar_estudiante('Mendoza Reyes','Carlos Antonio','M',NULL,13,'5to',NULL,'EV');
CALL insertar_estudiante('Meran Vasquez','Olney','M',NULL,14,'5to',NULL,'EV');
CALL insertar_estudiante('Mercedes Nolasco','Deivi Jesus','M',NULL,15,'5to',NULL,'EV');
CALL insertar_estudiante('Pena Matos','Paulo Eduardo','M',NULL,16,'5to',NULL,'EV');
CALL insertar_estudiante('Perez Ramirez','Jack Emil','M',NULL,17,'5to',NULL,'EV');
CALL insertar_estudiante('Pujols Ramirez','Justin Alexis','M',NULL,18,'5to',NULL,'EV');
CALL insertar_estudiante('Ramirez Garcia','Jaycob Yanmiel','M',NULL,19,'5to',NULL,'EV');
CALL insertar_estudiante('Rodriguez Silfa','Orlando Xavier','M',NULL,20,'5to',NULL,'EV');
CALL insertar_estudiante('Santana Belizaire','Kendalis','F',NULL,21,'5to',NULL,'EV');

-- ============================================================
-- 5TO MECATRONICA (Jesus Rosario)
-- ============================================================
CALL insertar_estudiante('Adon de la Rosa','Ianna Milagros','F',NULL,1,'5to',NULL,'MECA');
CALL insertar_estudiante('Cabrera Reynosa','Gabriel Elias','M',NULL,2,'5to',NULL,'MECA');
CALL insertar_estudiante('Ceballos Peralta','Arisleydi','F',NULL,3,'5to',NULL,'MECA');
CALL insertar_estudiante('De la Cruz Montero','Yeimi Maria','F',NULL,4,'5to',NULL,'MECA');
CALL insertar_estudiante('Ferreras','Cristhian','M',NULL,5,'5to',NULL,'MECA');
CALL insertar_estudiante('Ferreras Alcantara','Edwinson','M',NULL,6,'5to',NULL,'MECA');
CALL insertar_estudiante('Gomez Solis','Vallery Michelle','F',NULL,7,'5to',NULL,'MECA');
CALL insertar_estudiante('Gonzalez Jorge','Wesley Alexander','M',NULL,8,'5to',NULL,'MECA');
CALL insertar_estudiante('Guzman del Rosario','Eddy Stiven','M',NULL,9,'5to',NULL,'MECA');
CALL insertar_estudiante('Heredia Rodriguez','Darluis','M',NULL,10,'5to',NULL,'MECA');
CALL insertar_estudiante('Lantigua De La Rosa','Lismeiry','F',NULL,11,'5to',NULL,'MECA');
CALL insertar_estudiante('Meran Mateo','Ronny','M',NULL,12,'5to',NULL,'MECA');
CALL insertar_estudiante('Portes Sanchez','Ashley Michelle','F',NULL,13,'5to',NULL,'MECA');
CALL insertar_estudiante('Robles','Nashla','F',NULL,14,'5to',NULL,'MECA');
CALL insertar_estudiante('Rodriguez Diaz','Edickson Yadiel','M',NULL,15,'5to',NULL,'MECA');
CALL insertar_estudiante('Rodriguez Bido','Darnelis Railin','F',NULL,16,'5to',NULL,'MECA');
CALL insertar_estudiante('Rosa Mateo','Joel Jerinel','M',NULL,17,'5to',NULL,'MECA');
CALL insertar_estudiante('Sanchez Mercedes','Ginger Mariceli','F',NULL,18,'5to',NULL,'MECA');
CALL insertar_estudiante('Santos Martinez','Alexander','M',NULL,19,'5to',NULL,'MECA');
CALL insertar_estudiante('Terrero Diaz','Darwin Steven','M',NULL,20,'5to',NULL,'MECA');
CALL insertar_estudiante('Zayas Salazar','Keury Johan','M',NULL,21,'5to',NULL,'MECA');

-- ============================================================
-- 5TO GAT A (Salvador Encarnacion)
-- ============================================================
CALL insertar_estudiante('Arnaud Ramirez','Raycelis','F',NULL,1,'5to','A','GAT');
CALL insertar_estudiante('Bueno Espinosa','Lesli Yoely','F',NULL,2,'5to','A','GAT');
CALL insertar_estudiante('Burgos Cruz','Edward Adiel','M',NULL,3,'5to','A','GAT');
CALL insertar_estudiante('Cristo Peralta','Helen Anyelis','F',NULL,4,'5to','A','GAT');
CALL insertar_estudiante('Crucey Lopez','Joseph','M',NULL,5,'5to','A','GAT');
CALL insertar_estudiante('Felix Troncoso','Emil Edwardo','M',NULL,6,'5to','A','GAT');
CALL insertar_estudiante('Florian Santana','Josia Albert','M',NULL,7,'5to','A','GAT');
CALL insertar_estudiante('German','Keily Franchelys','F',NULL,8,'5to','A','GAT');
CALL insertar_estudiante('Gonzalez Nunez','Genesis Abigail','F',NULL,9,'5to','A','GAT');
CALL insertar_estudiante('Lopez Leger','Yhunior Alberto','M',NULL,10,'5to','A','GAT');
CALL insertar_estudiante('Mercado Carpio','Yara Marcel','F',NULL,11,'5to','A','GAT');
CALL insertar_estudiante('Mota Pimentel','Octavio Andres','M',NULL,12,'5to','A','GAT');
CALL insertar_estudiante('Ogando Rojas','Yuleidi','F',NULL,13,'5to','A','GAT');
CALL insertar_estudiante('Perez Matos','Sarah','F',NULL,14,'5to','A','GAT');
CALL insertar_estudiante('Perez Perez','Nashly Mary','F',NULL,15,'5to','A','GAT');
CALL insertar_estudiante('Polanco Sanchez','Balerin Alexa','F',NULL,16,'5to','A','GAT');
CALL insertar_estudiante('Quero Hernandez','Whilkirys','F',NULL,17,'5to','A','GAT');
CALL insertar_estudiante('Ramirez Peralta','Yuliana Anelis','F',NULL,18,'5to','A','GAT');
CALL insertar_estudiante('Reyes Ramirez','Elianni Arisleidy','F',NULL,19,'5to','A','GAT');
CALL insertar_estudiante('Rodriguez Caraballo','Cyrano Omil','M',NULL,20,'5to','A','GAT');
CALL insertar_estudiante('Segura Garcia','Henrry Esteban','M',NULL,21,'5to','A','GAT');
CALL insertar_estudiante('Sosa','Issa Camila','F',NULL,22,'5to','A','GAT');
CALL insertar_estudiante('Zorrilla Acevedo','Any Leidy','F',NULL,23,'5to','A','GAT');

-- ============================================================
-- 5TO GAT B (Glennys Ventura)
-- ============================================================
CALL insertar_estudiante('Alonso Morla','Camila','F',NULL,1,'5to','B','GAT');
CALL insertar_estudiante('Aquino Henriquez','Robenlly Alexandra','F',NULL,2,'5to','B','GAT');
CALL insertar_estudiante('Castillo Tejada','Jassiel Lexani','F',NULL,3,'5to','B','GAT');
CALL insertar_estudiante('Diaz Navarro','Eimy Elizabeth','F',NULL,4,'5to','B','GAT');
CALL insertar_estudiante('Fabian De La Cruz','Dianny Carolina','F',NULL,5,'5to','B','GAT');
CALL insertar_estudiante('Feliz Perez','Lenny Minerva','F',NULL,6,'5to','B','GAT');
CALL insertar_estudiante('Garcia Vargas','Mariyerlin','F',NULL,7,'5to','B','GAT');
CALL insertar_estudiante('Grullon Rodriguez','Juliana','F',NULL,8,'5to','B','GAT');
CALL insertar_estudiante('Hernandez Yrizarry','Aylet Chantal','F',NULL,9,'5to','B','GAT');
CALL insertar_estudiante('Jose Aviles','Natanael','M',NULL,10,'5to','B','GAT');
CALL insertar_estudiante('Marcelino Martinez','Francelina Jael','F',NULL,11,'5to','B','GAT');
CALL insertar_estudiante('Marrero','Yerifer Elminia','F',NULL,12,'5to','B','GAT');
CALL insertar_estudiante('Mercado Pena','Yerelin Annellis','F',NULL,13,'5to','B','GAT');
CALL insertar_estudiante('Montero Carrasco','Francis Elias','M',NULL,14,'5to','B','GAT');
CALL insertar_estudiante('Palmero Torres','Marilenny Esmeralda','F',NULL,15,'5to','B','GAT');
CALL insertar_estudiante('Peralta Justo','Franchesca Ireni','F',NULL,16,'5to','B','GAT');
CALL insertar_estudiante('Perez Martinez','Esmeralda','F',NULL,17,'5to','B','GAT');
CALL insertar_estudiante('Reyes de Jesus','Sarah','F',NULL,18,'5to','B','GAT');
CALL insertar_estudiante('Rivera Encarnacion','Rolaine','F',NULL,19,'5to','B','GAT');
CALL insertar_estudiante('Rosa Familia','Jacob Jael','M',NULL,20,'5to','B','GAT');
CALL insertar_estudiante('Santana Figaris','Lia Maria','F',NULL,21,'5to','B','GAT');
CALL insertar_estudiante('Tavarez Feliz','Bianny Cristal','F',NULL,22,'5to','B','GAT');
CALL insertar_estudiante('Tavarez Reyes','Yisbel Smaili','F',NULL,23,'5to','B','GAT');
CALL insertar_estudiante('Taylor Lopez','Glory Elianny','F',NULL,24,'5to','B','GAT');
CALL insertar_estudiante('Valdez Dume','Amely Yasbell','F',NULL,25,'5to','B','GAT');
CALL insertar_estudiante('Veras Alejandro','Dayani','F',NULL,26,'5to','B','GAT');
CALL insertar_estudiante('Villanueva Aguiar','Diana Jarenny','F',NULL,27,'5to','B','GAT');

-- ============================================================
-- 5TO DAAI A (Eddy Duran)
-- ============================================================
CALL insertar_estudiante('Arias Abad','Elvin Javier','M',NULL,1,'5to','A','DAAI');
CALL insertar_estudiante('Aristy Santana','Danna Paola','F',NULL,2,'5to','A','DAAI');
CALL insertar_estudiante('Bueno Paniagua','Lizmeiry','F',NULL,3,'5to','A','DAAI');
CALL insertar_estudiante('Cordero Manon','Yandel','M',NULL,4,'5to','A','DAAI');
CALL insertar_estudiante('Diaz Lachapell','Samuel Ohniel','M',NULL,5,'5to','A','DAAI');
CALL insertar_estudiante('Duran Perez','Camila','F',NULL,6,'5to','A','DAAI');
CALL insertar_estudiante('Florian Medina','Francis Jacsell','M',NULL,7,'5to','A','DAAI');
CALL insertar_estudiante('Fragoso Sanchez','Loranny Abigail','F',NULL,8,'5to','A','DAAI');
CALL insertar_estudiante('Frias Mendez','Roxnel Emanuel','M',NULL,9,'5to','A','DAAI');
CALL insertar_estudiante('Gomez Gonzalez','Jonas','M',NULL,10,'5to','A','DAAI');
CALL insertar_estudiante('Guzman Capellan','Loraine Sawry','F',NULL,11,'5to','A','DAAI');
CALL insertar_estudiante('Guzman Matos','Ronald','M',NULL,12,'5to','A','DAAI');
CALL insertar_estudiante('Herrera Pena','Elizabeth','F',NULL,13,'5to','A','DAAI');
CALL insertar_estudiante('Hiciano Capellan','Miguel Alexander','M',NULL,14,'5to','A','DAAI');
CALL insertar_estudiante('Jimenez Santos','Juan Isaul','M',NULL,15,'5to','A','DAAI');
CALL insertar_estudiante('Lopez Tineo','Anferny Abraham','M',NULL,16,'5to','A','DAAI');
CALL insertar_estudiante('Martinez Nin','Heicha Yolainy','F',NULL,17,'5to','A','DAAI');
CALL insertar_estudiante('Matos Minyety','Dayron Starlin','M',NULL,18,'5to','A','DAAI');
CALL insertar_estudiante('Matos Polanco','Yan','M',NULL,19,'5to','A','DAAI');
CALL insertar_estudiante('Ogando Ramirez','Keury Daviel','M',NULL,20,'5to','A','DAAI');
CALL insertar_estudiante('Paulino Cuevas','Linette Jasiel','F',NULL,21,'5to','A','DAAI');
CALL insertar_estudiante('Perez','Eliander Ross','M',NULL,22,'5to','A','DAAI');
CALL insertar_estudiante('Pina Cruz','Jose Edwardo','M',NULL,23,'5to','A','DAAI');
CALL insertar_estudiante('Polanco Moreta','Rosa Rashelys','F',NULL,24,'5to','A','DAAI');
CALL insertar_estudiante('Ramirez de Leon','Wanyer Joel','M',NULL,25,'5to','A','DAAI');
CALL insertar_estudiante('Rodriguez Gonzalez','Stanly','M',NULL,26,'5to','A','DAAI');
CALL insertar_estudiante('Villalona Membreno','Genesis Lorenlisa','F',NULL,27,'5to','A','DAAI');

-- ============================================================
-- 5TO DAAI B (Niurkys Guzman)
-- ============================================================
CALL insertar_estudiante('Acosta Lorenzo','Ismael Antonio','M',NULL,1,'5to','B','DAAI');
CALL insertar_estudiante('Adammes Vidal','Alan David','M',NULL,2,'5to','B','DAAI');
CALL insertar_estudiante('Amarante Encarnacion','Nayeli Odette','F',NULL,3,'5to','B','DAAI');
CALL insertar_estudiante('Angomas Hessous','Ramona Angelina','F',NULL,4,'5to','B','DAAI');
CALL insertar_estudiante('Batista Castillo','Masierilin Yiseida','F',NULL,5,'5to','B','DAAI');
CALL insertar_estudiante('Castillo Diaz','Yofran Daniel','M',NULL,6,'5to','B','DAAI');
CALL insertar_estudiante('Cordero Tejeda','Luis Ezequiel','M',NULL,7,'5to','B','DAAI');
CALL insertar_estudiante('De la Cruz Pineda','Esteysi Paola','F',NULL,8,'5to','B','DAAI');
CALL insertar_estudiante('De Oleo Gonzalez','Ismael','M',NULL,9,'5to','B','DAAI');
CALL insertar_estudiante('Garcia Mancebo','Asherlin Jeansnovi','F',NULL,10,'5to','B','DAAI');
CALL insertar_estudiante('Gomera Garcia','Ambar','F',NULL,11,'5to','B','DAAI');
CALL insertar_estudiante('Hernandez de Oleo','Emely','F',NULL,12,'5to','B','DAAI');
CALL insertar_estudiante('Jimenez Martinez','Juan Esteban','M',NULL,13,'5to','B','DAAI');
CALL insertar_estudiante('Leonardo Volquez','Danna Paulina','F',NULL,14,'5to','B','DAAI');
CALL insertar_estudiante('Lopez Fabian','Keishly Aneliz','F',NULL,15,'5to','B','DAAI');
CALL insertar_estudiante('Marte Feliz','Yismerlin Massiel','F',NULL,16,'5to','B','DAAI');
CALL insertar_estudiante('Mora Castillo','Albert','M',NULL,17,'5to','B','DAAI');
CALL insertar_estudiante('Ortiz Guerrero','Nathalia Isabel','F',NULL,18,'5to','B','DAAI');
CALL insertar_estudiante('Perez Oviedo','Joseph Angeli','M',NULL,19,'5to','B','DAAI');
CALL insertar_estudiante('Perez de la Cruz','Maria Enidia','F',NULL,20,'5to','B','DAAI');
CALL insertar_estudiante('Pichardo Jerez','Angel Adiel','M',NULL,21,'5to','B','DAAI');
CALL insertar_estudiante('Pimentel Hinojosa','Elaine','F',NULL,22,'5to','B','DAAI');
CALL insertar_estudiante('Portes Fabal','Angela Anabela','F',NULL,23,'5to','B','DAAI');
CALL insertar_estudiante('Rodriguez Galvez','Ramsiel','M',NULL,24,'5to','B','DAAI');
CALL insertar_estudiante('Sanchez Polanco','Juan Alberto','M',NULL,25,'5to','B','DAAI');
CALL insertar_estudiante('Santos','Kendry Alexis','M',NULL,26,'5to','B','DAAI');
CALL insertar_estudiante('Seijas Hernandez','Jeanderson Idanis','M',NULL,27,'5to','B','DAAI');
CALL insertar_estudiante('Silverio Feliz','Denzel Alexander','M',NULL,28,'5to','B','DAAI');
CALL insertar_estudiante('Terrero Bautista','Esther','F',NULL,29,'5to','B','DAAI');
CALL insertar_estudiante('Valdez Ortiz','Liz Mariel','F',NULL,30,'5to','B','DAAI');

-- ============================================================
-- 6TO DAAI A
-- ============================================================
CALL insertar_estudiante('Abreu Acosta','Jacvelin Magdalena','F',NULL,1,'6to','A','DAAI');
CALL insertar_estudiante('Abreu Maria','Helen Nicole','F',NULL,2,'6to','A','DAAI');
CALL insertar_estudiante('Beltre Duran','Luant Avel','M',NULL,3,'6to','A','DAAI');
CALL insertar_estudiante('Cabrera Carrasco','Randy','M',NULL,4,'6to','A','DAAI');
CALL insertar_estudiante('Cabrera Pena','Brianny Franchezca','F',NULL,5,'6to','A','DAAI');
CALL insertar_estudiante('Camilo Encarnacion','Marcos Antonio','M',NULL,6,'6to','A','DAAI');
CALL insertar_estudiante('Castro Rosario','Daniris Mercedes','F',NULL,7,'6to','A','DAAI');
CALL insertar_estudiante('Cepeda Ventura','Diego','M',NULL,8,'6to','A','DAAI');
CALL insertar_estudiante('De La Cruz Garcia','Jorsay Lariel','M',NULL,9,'6to','A','DAAI');
CALL insertar_estudiante('Duarte Segura','Arianny Esmerelin','F',NULL,10,'6to','A','DAAI');
CALL insertar_estudiante('Familia Quezada','Yatzirys Lisbeth','F',NULL,11,'6to','A','DAAI');
CALL insertar_estudiante('Feliz Matias','Roberto Angel','M',NULL,12,'6to','A','DAAI');
CALL insertar_estudiante('Garcia','Elianna Amarilis','F',NULL,13,'6to','A','DAAI');
CALL insertar_estudiante('Garcia Corales','Daniela Francisca','F',NULL,14,'6to','A','DAAI');
CALL insertar_estudiante('Garcia Melo','Carmen Rosa','F',NULL,15,'6to','A','DAAI');
CALL insertar_estudiante('Martinez Cuesta','Adrian Osilis','M',NULL,16,'6to','A','DAAI');
CALL insertar_estudiante('Martinez Medina','Danna Victaly','F',NULL,17,'6to','A','DAAI');
CALL insertar_estudiante('Mendez Brea','Jokayra Anabel','F',NULL,18,'6to','A','DAAI');
CALL insertar_estudiante('Mercedes Hernandez','Jadiel','M',NULL,19,'6to','A','DAAI');
CALL insertar_estudiante('Olea Rojas','Karen Stephenie','F',NULL,20,'6to','A','DAAI');
CALL insertar_estudiante('Otano Balbuena','Jose Angel','M',NULL,21,'6to','A','DAAI');
CALL insertar_estudiante('Paniagua Castro','Alisha Celeste','F',NULL,22,'6to','A','DAAI');
CALL insertar_estudiante('Paredes Capellan','Jamal Yousef','M',NULL,23,'6to','A','DAAI');
CALL insertar_estudiante('Rodriguez Aybar','Melany Steisy','F',NULL,24,'6to','A','DAAI');
CALL insertar_estudiante('Santana Frias','Angel Dayer','M',NULL,25,'6to','A','DAAI');
CALL insertar_estudiante('Then De Los Santos','Freceylis','F',NULL,26,'6to','A','DAAI');
CALL insertar_estudiante('Tolentino Pierre','Jolyver','M',NULL,27,'6to','A','DAAI');

-- ============================================================
-- 6TO DAAI B
-- ============================================================
CALL insertar_estudiante('Agramonte Mendoza','Olianny Altagracia','F',NULL,1,'6to','B','DAAI');
CALL insertar_estudiante('Amador Bautista','Jose Armando','M',NULL,2,'6to','B','DAAI');
CALL insertar_estudiante('Bautista Rosario','Suleika','F',NULL,3,'6to','B','DAAI');
CALL insertar_estudiante('Beltre Duran','Lian Avel','M',NULL,4,'6to','B','DAAI');
CALL insertar_estudiante('Corporan Perez','Wesley Jesus','M',NULL,5,'6to','B','DAAI');
CALL insertar_estudiante('Correa Munoz','Denallely Shantal','F',NULL,6,'6to','B','DAAI');
CALL insertar_estudiante('Coste Rodriguez','Priscila','F',NULL,7,'6to','B','DAAI');
CALL insertar_estudiante('Cruz Batista','Adrian','M',NULL,8,'6to','B','DAAI');
CALL insertar_estudiante('De Leon Aquino','Michael','M',NULL,9,'6to','B','DAAI');
CALL insertar_estudiante('De Los Santos Lorenzo','Franny Alana','F',NULL,10,'6to','B','DAAI');
CALL insertar_estudiante('De Los Santos Poche','Jeral Bolivar','M',NULL,11,'6to','B','DAAI');
CALL insertar_estudiante('Encarnacion Consuegra','Scarlet','F',NULL,12,'6to','B','DAAI');
CALL insertar_estudiante('Feliz Quezada','Jaelys Esther','F',NULL,13,'6to','B','DAAI');
CALL insertar_estudiante('Florentino Paulino','Naomi Alejandra','F',NULL,14,'6to','B','DAAI');
CALL insertar_estudiante('Garcia Rivas','Mayelin Adalai','F',NULL,15,'6to','B','DAAI');
CALL insertar_estudiante('Gil Garcia','Geral de Jesus','M',NULL,16,'6to','B','DAAI');
CALL insertar_estudiante('Gomez Abreu','Johaly','F',NULL,17,'6to','B','DAAI');
CALL insertar_estudiante('Maria Jerez','Nick Steven','M',NULL,18,'6to','B','DAAI');
CALL insertar_estudiante('Mercedes De La Rosa','Saul Jose','M',NULL,19,'6to','B','DAAI');
CALL insertar_estudiante('Montero','Adrian Ariel','M',NULL,20,'6to','B','DAAI');
CALL insertar_estudiante('Montero Guillen','Wesli Miguel','M',NULL,21,'6to','B','DAAI');
CALL insertar_estudiante('Mora','Vicky Samantha','F',NULL,22,'6to','B','DAAI');
CALL insertar_estudiante('Moreno Cruz','Edilenny','F',NULL,23,'6to','B','DAAI');
CALL insertar_estudiante('Paulino De Los Santos','Darishel','F',NULL,24,'6to','B','DAAI');
CALL insertar_estudiante('Peralta Tejada','Alenis Juliana','F',NULL,25,'6to','B','DAAI');
CALL insertar_estudiante('Perez Tejeda','Daniel Alexander','M',NULL,26,'6to','B','DAAI');
CALL insertar_estudiante('Prophete Prophete','Hangela Maria','F',NULL,27,'6to','B','DAAI');
CALL insertar_estudiante('Ramirez Del Rosario','Luisamell','F',NULL,28,'6to','B','DAAI');
CALL insertar_estudiante('Rivera Reyes','Juan De Dios','M',NULL,29,'6to','B','DAAI');
CALL insertar_estudiante('Sosa Duran','Leonardo','M',NULL,30,'6to','B','DAAI');
CALL insertar_estudiante('Thompson Pena','Ashly Michel','F',NULL,31,'6to','B','DAAI');

-- ============================================================
-- 6TO DAAI C
-- ============================================================
CALL insertar_estudiante('Antigua','Lia Ginette','F',NULL,1,'6to','C','DAAI');
CALL insertar_estudiante('Baez Ferreira','Noelvis','M',NULL,2,'6to','C','DAAI');
CALL insertar_estudiante('Baez Terrero','Dacna Priscila','F',NULL,3,'6to','C','DAAI');
CALL insertar_estudiante('Cuesta Sosa','Abdel Rashid','M',NULL,4,'6to','C','DAAI');
CALL insertar_estudiante('Cueva Santiago','Sebastian','M',NULL,5,'6to','C','DAAI');
CALL insertar_estudiante('Cuevas Diaz','Hector Xavier','M',NULL,6,'6to','C','DAAI');
CALL insertar_estudiante('Diaz Gonzalez','Zoe Yireht','F',NULL,7,'6to','C','DAAI');
CALL insertar_estudiante('Florian Ventura','Zaid','M',NULL,8,'6to','C','DAAI');
CALL insertar_estudiante('Guillandeaux Miranda','Steven Jesus','M',NULL,9,'6to','C','DAAI');
CALL insertar_estudiante('Gutierrez Franco','Juliana Darlenis','F',NULL,10,'6to','C','DAAI');
CALL insertar_estudiante('Herrera Montero','Keysi Yohanna','F',NULL,11,'6to','C','DAAI');
CALL insertar_estudiante('Justo Arias','Jois Miller','F',NULL,12,'6to','C','DAAI');
CALL insertar_estudiante('Lara Minier','Lisbeth Angelina','F',NULL,13,'6to','C','DAAI');
CALL insertar_estudiante('Lebron Rodriguez','Angel Malcony','M',NULL,14,'6to','C','DAAI');
CALL insertar_estudiante('Mejia Gomez','Sophy Marie','F',NULL,15,'6to','C','DAAI');
CALL insertar_estudiante('Montero Medina','Winser Enmanuel','M',NULL,16,'6to','C','DAAI');
CALL insertar_estudiante('Pilar Naut','Chadwin Herminio','M',NULL,17,'6to','C','DAAI');
CALL insertar_estudiante('Pimentel Gutierrez','Jeury Alexander','M',NULL,18,'6to','C','DAAI');
CALL insertar_estudiante('Polanco Ayala','Ashley Denisse','F',NULL,19,'6to','C','DAAI');
CALL insertar_estudiante('Ramirez Vicente','Laudy','F',NULL,20,'6to','C','DAAI');
CALL insertar_estudiante('Ramos Taveras','Elaine','F',NULL,21,'6to','C','DAAI');
CALL insertar_estudiante('Reyes Lantigua','Stacy Mariel','F',NULL,22,'6to','C','DAAI');
CALL insertar_estudiante('Urenas Salazar','Christopher De Jesus','M',NULL,23,'6to','C','DAAI');
CALL insertar_estudiante('Valenzuela De Paula','Angel Sebastian','M',NULL,24,'6to','C','DAAI');
CALL insertar_estudiante('Zalzuela Santana','Marianny','F',NULL,25,'6to','C','DAAI');

-- ============================================================
-- 6TO GAT A
-- ============================================================
CALL insertar_estudiante('Agramonte Montero','Anneida Dellanira','F',NULL,1,'6to','A','GAT');
CALL insertar_estudiante('Alcime Dubuisson','Belquis','F',NULL,2,'6to','A','GAT');
CALL insertar_estudiante('Amparo Amparo','Cindy Estefany','F',NULL,3,'6to','A','GAT');
CALL insertar_estudiante('Batista Pena','Elizabeth','F',NULL,4,'6to','A','GAT');
CALL insertar_estudiante('Bautista','Aurelianny','F',NULL,5,'6to','A','GAT');
CALL insertar_estudiante('Cerda Reyes','Amberlys Crystal','F',NULL,6,'6to','A','GAT');
CALL insertar_estudiante('Cespedes Villanueva','Diana Janeisy','F',NULL,7,'6to','A','GAT');
CALL insertar_estudiante('Chalas Urena','Dashairy','F',NULL,8,'6to','A','GAT');
CALL insertar_estudiante('D Oleo Reyes','Genesis Yuliana','F',NULL,9,'6to','A','GAT');
CALL insertar_estudiante('Eugenio Valdez','Rocio','F',NULL,10,'6to','A','GAT');
CALL insertar_estudiante('Galva Polanco','Viannel Andreina','F',NULL,11,'6to','A','GAT');
CALL insertar_estudiante('Machado Santos','Rashellys Michelle','F',NULL,12,'6to','A','GAT');
CALL insertar_estudiante('Manzanillo Custodio','Ayleen Stacy','F',NULL,13,'6to','A','GAT');
CALL insertar_estudiante('Marcelino Gomez','Ashley Altagracia','F',NULL,14,'6to','A','GAT');
CALL insertar_estudiante('Martinez','Anaily Maria','F',NULL,15,'6to','A','GAT');
CALL insertar_estudiante('Martinez Tejeda','Genesis Alexandra','F',NULL,16,'6to','A','GAT');
CALL insertar_estudiante('Mateo Castillo','Karin Yamilet','F',NULL,17,'6to','A','GAT');
CALL insertar_estudiante('Mateo Concepcion','Wilkely Eliazar','F',NULL,18,'6to','A','GAT');
CALL insertar_estudiante('Nunez Bello','Asheley Altagracia','F',NULL,19,'6to','A','GAT');
CALL insertar_estudiante('Ortiz Nunez','Henyelly Scarlet','F',NULL,20,'6to','A','GAT');
CALL insertar_estudiante('Ortiz Suncar','Enmanuel Emilio','M',NULL,21,'6to','A','GAT');
CALL insertar_estudiante('Pimentel Mosquea','Camely','F',NULL,22,'6to','A','GAT');
CALL insertar_estudiante('Reyes Castillo','Adalgisa Frankely','F',NULL,23,'6to','A','GAT');
CALL insertar_estudiante('Reyes Ortiz','Ashley Marbell','F',NULL,24,'6to','A','GAT');
CALL insertar_estudiante('Rivas Minaya','Iris Nadine','F',NULL,25,'6to','A','GAT');
CALL insertar_estudiante('Sanchez Rodriguez','Jeandra Marie','F',NULL,26,'6to','A','GAT');
CALL insertar_estudiante('Sosa Aguero','Ashlye Mayelqui','F',NULL,27,'6to','A','GAT');
CALL insertar_estudiante('Suarez Matos','Keilin Jaismel','F',NULL,28,'6to','A','GAT');
CALL insertar_estudiante('Tejeda Ramirez','Smeidy Alejandra','F',NULL,29,'6to','A','GAT');
CALL insertar_estudiante('Urena Mora','Yeri Chana','F',NULL,30,'6to','A','GAT');
CALL insertar_estudiante('Uribe Vasquez','Cristaly Masiel','F',NULL,31,'6to','A','GAT');

-- ============================================================
-- 6TO GAT B
-- ============================================================
CALL insertar_estudiante('Aquino Henriquez','Robelissa Alexandra','F',NULL,1,'6to','B','GAT');
CALL insertar_estudiante('Collins Cabrera','Beyron Lexter','M',NULL,2,'6to','B','GAT');
CALL insertar_estudiante('Comas Cabrera','Emily Camila','F',NULL,3,'6to','B','GAT');
CALL insertar_estudiante('Constant','Eroldine','F',NULL,4,'6to','B','GAT');
CALL insertar_estudiante('De La Rosa De Jesus','Victor Aramis','M',NULL,5,'6to','B','GAT');
CALL insertar_estudiante('De La Rosa Mendoza','Jasmari','F',NULL,6,'6to','B','GAT');
CALL insertar_estudiante('Fabian Ogando','Yelianni Esther','F',NULL,7,'6to','B','GAT');
CALL insertar_estudiante('Ferreras Alcantara','Mannely','F',NULL,8,'6to','B','GAT');
CALL insertar_estudiante('Ferreras Diaz','Rosa Esther','F',NULL,9,'6to','B','GAT');
CALL insertar_estudiante('Geronimo Mercedes','Ismailin Maciel','F',NULL,10,'6to','B','GAT');
CALL insertar_estudiante('Gomez Arias','Mia Nicolet','F',NULL,11,'6to','B','GAT');
CALL insertar_estudiante('Matos D Oleo','Alanna Michel','F',NULL,12,'6to','B','GAT');
CALL insertar_estudiante('Medina Nolasco','Yuleimi','F',NULL,13,'6to','B','GAT');
CALL insertar_estudiante('Palacios Perez','Madison Lusiana','F',NULL,14,'6to','B','GAT');
CALL insertar_estudiante('Pena','Elaine Aridianny','F',NULL,15,'6to','B','GAT');
CALL insertar_estudiante('Pena Herezme','Leslie','F',NULL,16,'6to','B','GAT');
CALL insertar_estudiante('Pena Perez','Ashley Yorgelys','F',NULL,17,'6to','B','GAT');
CALL insertar_estudiante('Perdomo Aponte','Brayelin Nicole','F',NULL,18,'6to','B','GAT');
CALL insertar_estudiante('Ramirez Nunez','Nashla Succe','F',NULL,19,'6to','B','GAT');
CALL insertar_estudiante('Romero Soriano','Ashley Coral','F',NULL,20,'6to','B','GAT');
CALL insertar_estudiante('Salvador Montero','Lahia','F',NULL,21,'6to','B','GAT');
CALL insertar_estudiante('Santo','Dajany Charmin','F',NULL,22,'6to','B','GAT');
CALL insertar_estudiante('Solano Meran','Maryorie Arianna','F',NULL,23,'6to','B','GAT');
CALL insertar_estudiante('Solano Tatis','Daniela Ninoska','F',NULL,24,'6to','B','GAT');
CALL insertar_estudiante('Terrero Beltre','Camila','F',NULL,25,'6to','B','GAT');

-- ============================================================
-- 6TO GAT C (Crisania Rojas)
-- ============================================================
CALL insertar_estudiante('Arias Rodriguez','Will David Arias','M',NULL,1,'6to','C','GAT');
CALL insertar_estudiante('Arredondo Polanco','Ingrid Altagracia','F',NULL,2,'6to','C','GAT');
CALL insertar_estudiante('Bautista Florian','Yorkiris','F',NULL,3,'6to','C','GAT');
CALL insertar_estudiante('Castillo Contreras','Railisa','F',NULL,4,'6to','C','GAT');
CALL insertar_estudiante('Corporan Lantigua','Allyson Marie','F',NULL,5,'6to','C','GAT');
CALL insertar_estudiante('Cuevas Paniagua','Yuneri','F',NULL,6,'6to','C','GAT');
CALL insertar_estudiante('De Los Santos Lemos','Dananyelis','F',NULL,7,'6to','C','GAT');
CALL insertar_estudiante('Frias Terrero','Daniela Virginia Altagracia','F',NULL,8,'6to','C','GAT');
CALL insertar_estudiante('Gonzalez Ramirez','Solanlly Smaling','F',NULL,9,'6to','C','GAT');
CALL insertar_estudiante('Grullon Camacho','Astrid Camila','F',NULL,10,'6to','C','GAT');
CALL insertar_estudiante('Guenen Rodriguez','Elianny Mariel','F',NULL,11,'6to','C','GAT');
CALL insertar_estudiante('Guzman Mateo','Anyelina','F',NULL,12,'6to','C','GAT');
CALL insertar_estudiante('Juliao Lopez','Greyci Yadelin','F',NULL,13,'6to','C','GAT');
CALL insertar_estudiante('Montero Montero','Marlin Lucia','F',NULL,14,'6to','C','GAT');
CALL insertar_estudiante('Montero Ogando','Jade Denis','F',NULL,15,'6to','C','GAT');
CALL insertar_estudiante('Montilla Salvador','Anjali Marie','F',NULL,16,'6to','C','GAT');
CALL insertar_estudiante('Moreno Abreu','Camila Michelle','F',NULL,17,'6to','C','GAT');
CALL insertar_estudiante('Moreno Marte','Laura Masiel','F',NULL,18,'6to','C','GAT');
CALL insertar_estudiante('Moreta Pereyra','Bethania','F',NULL,19,'6to','C','GAT');
CALL insertar_estudiante('Mueses Reynoso','Wendy Michel','F',NULL,20,'6to','C','GAT');
CALL insertar_estudiante('Munoz Abreu','Joana Aimar','F',NULL,21,'6to','C','GAT');
CALL insertar_estudiante('Perez Rosso','Nathali','F',NULL,22,'6to','C','GAT');
CALL insertar_estudiante('Perez Rodriguez','Luz Meiry','F',NULL,23,'6to','C','GAT');
CALL insertar_estudiante('Pichardo Figueroa','Hardy Nicolle','F',NULL,24,'6to','C','GAT');
CALL insertar_estudiante('Pichardo Quiroz','Araisleidy','F',NULL,25,'6to','C','GAT');
CALL insertar_estudiante('Portes','Alexandra','F',NULL,26,'6to','C','GAT');
CALL insertar_estudiante('Reyes Peguero','Jaroline Sanllery','F',NULL,27,'6to','C','GAT');

-- ============================================================
-- 6TO MECATRONICA
-- ============================================================
CALL insertar_estudiante('Aquino Custodio','Tiffany','F',NULL,1,'6to',NULL,'MECA');
CALL insertar_estudiante('Asencio De Los Santos','Jade Berenice','F',NULL,2,'6to',NULL,'MECA');
CALL insertar_estudiante('Diaz Rosario','Anferny','M',NULL,3,'6to',NULL,'MECA');
CALL insertar_estudiante('Eusebio German','Xaire Crysmel','F',NULL,4,'6to',NULL,'MECA');
CALL insertar_estudiante('Fermin Sanchez','Wesley Antonio','M',NULL,5,'6to',NULL,'MECA');
CALL insertar_estudiante('Garcia Jose','Isabella Marie','F',NULL,6,'6to',NULL,'MECA');
CALL insertar_estudiante('Gomez Perez','Justin Edwardo','M',NULL,7,'6to',NULL,'MECA');
CALL insertar_estudiante('Gomez Mora','Jonas Moises','M',NULL,8,'6to',NULL,'MECA');
CALL insertar_estudiante('Gonzalez Diaz','Zahira Stephany','F',NULL,9,'6to',NULL,'MECA');
CALL insertar_estudiante('Gonzalez Jimenez','Scarlet','F',NULL,10,'6to',NULL,'MECA');
CALL insertar_estudiante('Gonzalez Marte','Kiara','F',NULL,11,'6to',NULL,'MECA');
CALL insertar_estudiante('Leger Canario','Brayan Alexis','M',NULL,12,'6to',NULL,'MECA');
CALL insertar_estudiante('Leon Almonte','Yibran Nicolas','M',NULL,13,'6to',NULL,'MECA');
CALL insertar_estudiante('Mateo Jean','Nael Julio','M',NULL,14,'6to',NULL,'MECA');
CALL insertar_estudiante('Monegro Tapia','Byron Abel','M',NULL,15,'6to',NULL,'MECA');
CALL insertar_estudiante('Montero Vicente','Erick Elias','M',NULL,16,'6to',NULL,'MECA');
CALL insertar_estudiante('Ortega Mordan','Jelmayolin Libets','F',NULL,17,'6to',NULL,'MECA');
CALL insertar_estudiante('Placido Garcia','Aaliyah','F',NULL,18,'6to',NULL,'MECA');
CALL insertar_estudiante('Polanco Vidal','Laura Elisa','F',NULL,19,'6to',NULL,'MECA');
CALL insertar_estudiante('Roberto Gonzalez','Josias Emile','M',NULL,20,'6to',NULL,'MECA');
CALL insertar_estudiante('Rodriguez Figuereo','Adam Luis','M',NULL,21,'6to',NULL,'MECA');
CALL insertar_estudiante('Sandoval','Henrique Isnady','M',NULL,22,'6to',NULL,'MECA');
CALL insertar_estudiante('Torres Cuevas','Josue Walkin','M',NULL,23,'6to',NULL,'MECA');
CALL insertar_estudiante('Trejo Montas','Geisha Thais','F',NULL,24,'6to',NULL,'MECA');
CALL insertar_estudiante('Valdez Polanco','Stewart','M',NULL,25,'6to',NULL,'MECA');

-- ============================================================
-- 6TO EV
-- ============================================================
CALL insertar_estudiante('Clase Martinez','Nathanael','M',NULL,1,'6to',NULL,'EV');
CALL insertar_estudiante('Dortalina Lopez','Byron Deniel','M',NULL,2,'6to',NULL,'EV');
CALL insertar_estudiante('Ferrand Belen','Oscar Gabriel','M',NULL,3,'6to',NULL,'EV');
CALL insertar_estudiante('Ferreras Alcantara','Eddison','M',NULL,4,'6to',NULL,'EV');
CALL insertar_estudiante('Goris Villegas','Alcides Yunior','M',NULL,5,'6to',NULL,'EV');
CALL insertar_estudiante('Guillermo Luciano','Wagner','M',NULL,6,'6to',NULL,'EV');
CALL insertar_estudiante('Hernandez Camilo','Pablo Hanoi','M',NULL,7,'6to',NULL,'EV');
CALL insertar_estudiante('Hidalgo Suardi','Crisneiris','F',NULL,8,'6to',NULL,'EV');
CALL insertar_estudiante('Montero Campana','Jenniffer Franyelis','F',NULL,9,'6to',NULL,'EV');
CALL insertar_estudiante('Moreno Lebron','Eddily Yaneris','F',NULL,10,'6to',NULL,'EV');
CALL insertar_estudiante('Moreta Castaneda','Michael Josue','M',NULL,11,'6to',NULL,'EV');
CALL insertar_estudiante('Mota Perez','Isaac Benjamin','M',NULL,12,'6to',NULL,'EV');
CALL insertar_estudiante('Novas Montero','Steven','M',NULL,13,'6to',NULL,'EV');
CALL insertar_estudiante('Ramirez Geronimo','Sael','M',NULL,14,'6to',NULL,'EV');
CALL insertar_estudiante('Reyes Santos','Emanuel','M',NULL,15,'6to',NULL,'EV');
CALL insertar_estudiante('Robles Angulo','Abdiel Miqueas','M',NULL,16,'6to',NULL,'EV');
CALL insertar_estudiante('Suarez Perez','Mariann Victoria','F',NULL,17,'6to',NULL,'EV');
CALL insertar_estudiante('Tejada De La Cruz','Joel Elias','M',NULL,18,'6to',NULL,'EV');
CALL insertar_estudiante('Valdez Lora','Alexis De Jesus','M',NULL,19,'6to',NULL,'EV');

-- ============================================================
-- 6TO IE
-- ============================================================
CALL insertar_estudiante('Castillo Cruz','Zorangie Elizmarth','F',NULL,1,'6to',NULL,'IE');
CALL insertar_estudiante('Chavez De Los Santos','Yulianna Esther','F',NULL,2,'6to',NULL,'IE');
CALL insertar_estudiante('De Jesus Cedano','Carlos David','M',NULL,3,'6to',NULL,'IE');
CALL insertar_estudiante('De Oleo Hidalgo','Laian Ali','M',NULL,4,'6to',NULL,'IE');
CALL insertar_estudiante('Genao Lopez','Sally Nairobi','F',NULL,5,'6to',NULL,'IE');
CALL insertar_estudiante('Germosen Arias','Ashanty Edily','F',NULL,6,'6to',NULL,'IE');
CALL insertar_estudiante('Gonzalez Martinez','Jose Carlos','M',NULL,7,'6to',NULL,'IE');
CALL insertar_estudiante('Hernandez','Enyel','M',NULL,8,'6to',NULL,'IE');
CALL insertar_estudiante('Lugo Marte','Nicolas','M',NULL,9,'6to',NULL,'IE');
CALL insertar_estudiante('Moreta Cuevas','Skarly Lizbeth','F',NULL,10,'6to',NULL,'IE');
CALL insertar_estudiante('Padilla Gonzalez','Oscarlin','F',NULL,11,'6to',NULL,'IE');
CALL insertar_estudiante('Percinal Gonzalez','Brayan Issac','M',NULL,12,'6to',NULL,'IE');
CALL insertar_estudiante('Perez De Los Santos','Perla Lismer','F',NULL,13,'6to',NULL,'IE');
CALL insertar_estudiante('Rodriguez Montero','Ericka Albelis','F',NULL,14,'6to',NULL,'IE');
CALL insertar_estudiante('Rojas Valenzuela','Luisande','M',NULL,15,'6to',NULL,'IE');
CALL insertar_estudiante('Tavarez Moreno','Eric Alejandro','M',NULL,16,'6to',NULL,'IE');
CALL insertar_estudiante('Tejeda Ramirez','Stacy Andrea','F',NULL,17,'6to',NULL,'IE');
CALL insertar_estudiante('Urbaez Rodriguez','Nobel Arsenis','M',NULL,18,'6to',NULL,'IE');
CALL insertar_estudiante('Vasquez Sanchez','Darianny','F',NULL,19,'6to',NULL,'IE');
CALL insertar_estudiante('Vilaseca Inoa','Daniela','F',NULL,20,'6to',NULL,'IE');

-- ============================================================
-- 6TO EE
-- ============================================================
CALL insertar_estudiante('Agramonte Reyes','Enmanuel','M',NULL,1,'6to',NULL,'EE');
CALL insertar_estudiante('Almanzar Rodriguez','Wilber','M',NULL,2,'6to',NULL,'EE');
CALL insertar_estudiante('Amador Guzman','Osvaldo','M',NULL,3,'6to',NULL,'EE');
CALL insertar_estudiante('Amador Valdez','Alan Albis','M',NULL,4,'6to',NULL,'EE');
CALL insertar_estudiante('Arciniega Mora','Jayder Nicolas','M',NULL,5,'6to',NULL,'EE');
CALL insertar_estudiante('Bido Martinez','Gabriel Jesus','M',NULL,6,'6to',NULL,'EE');
CALL insertar_estudiante('Castillo Rosario','Isaac Aurelio','M',NULL,7,'6to',NULL,'EE');
CALL insertar_estudiante('Castro','Danawil Vaniushka','F',NULL,8,'6to',NULL,'EE');
CALL insertar_estudiante('De la Rosa Hernandez','Adrian Alfonso','M',NULL,9,'6to',NULL,'EE');
CALL insertar_estudiante('Figuereo','Daniel Alexis','M',NULL,10,'6to',NULL,'EE');
CALL insertar_estudiante('Gil Cespedes','Bruce Antonio','M',NULL,11,'6to',NULL,'EE');
CALL insertar_estudiante('Gonet Ortiz','Israel David','M',NULL,12,'6to',NULL,'EE');
CALL insertar_estudiante('Hernandez Tavarez','Andiel Jesus','M',NULL,13,'6to',NULL,'EE');
CALL insertar_estudiante('Jimenez Urbaez','Ashley Lucia','F',NULL,14,'6to',NULL,'EE');
CALL insertar_estudiante('Laurencio','Randi','M',NULL,15,'6to',NULL,'EE');
CALL insertar_estudiante('Maldonado Morel','Pedro Osvaldo','M',NULL,16,'6to',NULL,'EE');
CALL insertar_estudiante('Martinez Robles','Justin Javiel','M',NULL,17,'6to',NULL,'EE');
CALL insertar_estudiante('Moreno Marte','Evelt Manuel','M',NULL,18,'6to',NULL,'EE');
CALL insertar_estudiante('Ortiz Sanchez','Cristian Miguel','M',NULL,19,'6to',NULL,'EE');
CALL insertar_estudiante('Reyes Alcantara','Branyaury','M',NULL,20,'6to',NULL,'EE');
CALL insertar_estudiante('Rosario Cabreara','Albaceli','F',NULL,21,'6to',NULL,'EE');
CALL insertar_estudiante('Torres Abreu','Ali Ismail','M',NULL,22,'6to',NULL,'EE');
CALL insertar_estudiante('Valenzuela Linares','Jeremy Dariel','M',NULL,23,'6to',NULL,'EE');

-- ============================================================
-- 6TO CEPS
-- ============================================================
CALL insertar_estudiante('Christmas Ferreira','Yashnai','F',NULL,1,'6to',NULL,'CEPS');
CALL insertar_estudiante('Contreras Lamiz','Nayrobi Kaitlin','F',NULL,2,'6to',NULL,'CEPS');
CALL insertar_estudiante('De Jesus Fortuna','Beldalbin','F',NULL,3,'6to',NULL,'CEPS');
CALL insertar_estudiante('De la Cruz Beltre','Yarismel','F',NULL,4,'6to',NULL,'CEPS');
CALL insertar_estudiante('De Leon Montero','Marianni','F',NULL,5,'6to',NULL,'CEPS');
CALL insertar_estudiante('De Leon Reynoso','Danisha Jenner','F',NULL,6,'6to',NULL,'CEPS');
CALL insertar_estudiante('Encarnacion Tejada','Hillari Maria','F',NULL,7,'6to',NULL,'CEPS');
CALL insertar_estudiante('Gil Aquino','Jhoheny Alexa','F',NULL,8,'6to',NULL,'CEPS');
CALL insertar_estudiante('Gutierrez Medina','Crystal Aimee','F',NULL,9,'6to',NULL,'CEPS');
CALL insertar_estudiante('Lara Soto','Denny Yamell','F',NULL,10,'6to',NULL,'CEPS');
CALL insertar_estudiante('Matos Sanchez','Yoendri','F',NULL,11,'6to',NULL,'CEPS');
CALL insertar_estudiante('Mejia Lima','Yuliani','F',NULL,12,'6to',NULL,'CEPS');
CALL insertar_estudiante('Montes De Oca Grullon','Cristal Aiza','F',NULL,13,'6to',NULL,'CEPS');
CALL insertar_estudiante('Montero Matos','Reycheld Maite','F',NULL,14,'6to',NULL,'CEPS');
CALL insertar_estudiante('Nin Henriquez','Ashly','F',NULL,15,'6to',NULL,'CEPS');
CALL insertar_estudiante('Oran De La Cruz','Yismeiry','F',NULL,16,'6to',NULL,'CEPS');
CALL insertar_estudiante('Pelegrin Jimenez','Eliandra Noemi','F',NULL,17,'6to',NULL,'CEPS');
CALL insertar_estudiante('Pena Batista','Beroni Diorquis','F',NULL,18,'6to',NULL,'CEPS');
CALL insertar_estudiante('Perez Martinez','Ashlyn','F',NULL,19,'6to',NULL,'CEPS');
CALL insertar_estudiante('Perez Vidal','Karla Ivexy','F',NULL,20,'6to',NULL,'CEPS');
CALL insertar_estudiante('Pichardo Amador','Windelys','F',NULL,21,'6to',NULL,'CEPS');
CALL insertar_estudiante('Ramirez Vargas','Eimy Michelle','F',NULL,22,'6to',NULL,'CEPS');
CALL insertar_estudiante('Santana Hernandez','Shelsi Alianni','F',NULL,23,'6to',NULL,'CEPS');
CALL insertar_estudiante('Ysnady','Esther Fanie','F',NULL,24,'6to',NULL,'CEPS');

-- ============================================================
-- Limpiar el procedure auxiliar (ya no se necesita)
-- ============================================================
DROP PROCEDURE IF EXISTS insertar_estudiante;


-- ============================================================
-- VISTAS ÚTILES PARA EL BACKEND / REPORTES
-- ============================================================

-- Vista: listado completo de estudiantes con su curso
CREATE VIEW v_estudiantes_cursos AS
SELECT
    e.id             AS estudiante_id,
    e.apellidos,
    e.nombres,
    e.sexo,
    e.nacimiento,
    a.codigo         AS area_codigo,
    a.nombre         AS area_nombre,
    c.grado,
    c.seccion,
    i.numero_lista,
    i.anio_escolar,
    CONCAT(m.apellidos, ', ', m.nombres) AS estudiante_full,
    ma.nombre_completo AS maestro_titular
FROM inscripciones  i
JOIN estudiantes    e  ON e.id = i.estudiante_id
JOIN cursos         c  ON c.id = i.curso_id
JOIN areas          a  ON a.id = c.area_id
LEFT JOIN maestros  ma ON ma.id = c.maestro_id
-- alias trick para nombre completo
LEFT JOIN estudiantes m ON m.id = e.id
WHERE i.activo = TRUE;

-- Vista: resumen de matrícula por curso
CREATE VIEW v_matricula_por_curso AS
SELECT
    c.grado,
    c.seccion,
    a.codigo  AS area,
    COUNT(i.id)                        AS total_matriculados,
    SUM(e.sexo = 'M')                  AS masculinos,
    SUM(e.sexo = 'F')                  AS femeninos,
    ma.nombre_completo                 AS maestro_titular,
    i.anio_escolar
FROM cursos       c
JOIN areas        a  ON a.id = c.area_id
LEFT JOIN maestros ma ON ma.id = c.maestro_id
LEFT JOIN inscripciones i ON i.curso_id = c.id AND i.activo = TRUE
LEFT JOIN estudiantes e   ON e.id = i.estudiante_id
GROUP BY c.id, i.anio_escolar;

-- Vista: méritos con nombre de estudiante
CREATE VIEW v_meritos_estudiantes AS
SELECT
    e.apellidos,
    e.nombres,
    a.codigo        AS area,
    c.grado,
    c.seccion,
    me.periodo,
    me.puntos_logros,
    me.puntos_errores,
    me.promedio,
    me.nivel
FROM meritos        me
JOIN inscripciones  i  ON i.id  = me.inscripcion_id
JOIN estudiantes    e  ON e.id  = i.estudiante_id
JOIN cursos         c  ON c.id  = i.curso_id
JOIN areas          a  ON a.id  = c.area_id;


-- ============================================================
-- RESUMEN FINAL
-- ============================================================
SELECT 'areas'        AS tabla, COUNT(*) AS registros FROM areas
UNION ALL
SELECT 'maestros',      COUNT(*) FROM maestros
UNION ALL
SELECT 'cursos',        COUNT(*) FROM cursos
UNION ALL
SELECT 'materias',      COUNT(*) FROM materias
UNION ALL
SELECT 'estudiantes',   COUNT(*) FROM estudiantes
UNION ALL
SELECT 'inscripciones', COUNT(*) FROM inscripciones
UNION ALL
SELECT 'roles',         COUNT(*) FROM roles
UNION ALL
SELECT 'usuarios',      COUNT(*) FROM usuarios;
