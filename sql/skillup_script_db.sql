CREATE DATABASE IF NOT EXISTS skillup_db;
USE skillup_db;

/*
DROP TABLE IF EXISTS favorito;
DROP TABLE IF EXISTS reserva;
DROP TABLE IF EXISTS tutorias;
DROP TABLE IF EXISTS horario_tutor;
DROP TABLE IF EXISTS recurso_biblioteca;
DROP TABLE IF EXISTS perfil_tutor;
DROP TABLE IF EXISTS categoria_recurso;
DROP TABLE IF EXISTS materia;
DROP TABLE IF EXISTS usuario;
*/

CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    tipo_usuario VARCHAR(20) NOT NULL,
    contrasena VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    foto MEDIUMBLOB,
    foto_tipo VARCHAR(50),
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE materia (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    area VARCHAR(100)
);

CREATE TABLE categoria_recurso (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

CREATE TABLE perfil_tutor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT UNIQUE NOT NULL,
    id_materia INT NOT NULL,
    nivel VARCHAR(50),
    precio_base DECIMAL(10, 0),
    experiencia VARCHAR(100),
    modalidad VARCHAR(20) DEFAULT 'VIRTUAL',
    foto MEDIUMBLOB,
    foto_tipo VARCHAR(50),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (id_materia) REFERENCES materia(id) ON DELETE RESTRICT
);

CREATE TABLE recurso_biblioteca (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_categoria INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    tipo_recurso VARCHAR(50) NOT NULL,
    url_archivo VARCHAR(255),
    descripcion TEXT,
    FOREIGN KEY (id_categoria) REFERENCES categoria_recurso(id) ON DELETE CASCADE
);

CREATE TABLE horario_tutor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_perfil_tutor INT NOT NULL,
    dia_semana VARCHAR(15) NOT NULL DEFAULT 'LUNES',
    hora_inicio TIME NOT NULL,
    cupos INT NOT NULL DEFAULT 1,
    activo BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (id_perfil_tutor) REFERENCES perfil_tutor(id) ON DELETE CASCADE
);

CREATE TABLE tutorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_perfil_tutor INT NOT NULL,
    id_materia INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    descripcion TEXT,
    dia_semana VARCHAR(15) NOT NULL DEFAULT 'LUNES',
    fecha DATE NULL,
    hora_inicio TIME NOT NULL,
    duracion_minutos INT DEFAULT 60,
    cupos INT NOT NULL DEFAULT 1,
    precio DECIMAL(10, 0) NOT NULL,
    modalidad VARCHAR(20) NOT NULL,
    foto MEDIUMBLOB,
    foto_tipo VARCHAR(50),
    FOREIGN KEY (id_perfil_tutor) REFERENCES perfil_tutor(id) ON DELETE CASCADE,
    FOREIGN KEY (id_materia) REFERENCES materia(id) ON DELETE RESTRICT
);

CREATE TABLE reserva (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_tutoria INT NOT NULL,
    fecha_reserva TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado VARCHAR(20) DEFAULT 'CONFIRMADA',
    FOREIGN KEY (id_usuario) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (id_tutoria) REFERENCES tutorias(id) ON DELETE CASCADE
);

CREATE TABLE favorito (
    id_usuario INT NOT NULL,
    id_recurso INT NOT NULL,
    fecha_agregado TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id_usuario, id_recurso),
    FOREIGN KEY (id_usuario) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (id_recurso) REFERENCES recurso_biblioteca(id) ON DELETE CASCADE
);