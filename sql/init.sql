CREATE TABLE examen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    texto VARCHAR(100)
);

INSERT INTO examen (texto) VALUES ('¡Hola! La base de datos se configuró sola.');
INSERT INTO examen (texto) VALUES ('El Nivel 1 está funcionando perfectamente.');

CREATE TABLE IF NOT EXISTS examen (
    id INT AUTO_INCREMENT PRIMARY KEY,
    texto VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    email VARCHAR(100)
);

INSERT IGNORE INTO usuarios (nombre, email) VALUES ('Tome', 'tome@lab.com');
