CREATE DATABASE IF NOT EXISTS foco
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE foco;

-- 1. Usuários (Login e Cadastro)
CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Matérias / Tarefas de Estudo
CREATE TABLE IF NOT EXISTS materias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    conteudo TEXT NOT NULL,
    hora_inicio TIME NULL,
    hora_fim TIME NULL,
    concluida BOOLEAN NOT NULL DEFAULT FALSE,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_materias_usuario
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
        ON DELETE CASCADE,
    CONSTRAINT chk_materias_horario
        CHECK (
            hora_inicio IS NULL
            OR hora_fim IS NULL
            OR hora_fim >= hora_inicio
        ),
    INDEX idx_materias_usuario_concluida (usuario_id, concluida)
);

-- 3. Dias da semana vinculados a cada matéria
CREATE TABLE IF NOT EXISTS materia_dias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    materia_id INT NOT NULL,
    dia_semana ENUM('Seg', 'Ter', 'Qua', 'Qui', 'Sex', 'Sáb', 'Dom') NOT NULL,
    CONSTRAINT fk_dias_materia
        FOREIGN KEY (materia_id) REFERENCES materias(id)
        ON DELETE CASCADE,
    CONSTRAINT uq_materia_dia UNIQUE (materia_id, dia_semana)
);

-- 4. Anotações por matéria
CREATE TABLE IF NOT EXISTS anotacoes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    materia_id INT NOT NULL UNIQUE,
    texto LONGTEXT NOT NULL,
    horario_salvo VARCHAR(5) NOT NULL DEFAULT '00:00',
    data_atualizacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_anotacoes_materia
        FOREIGN KEY (materia_id) REFERENCES materias(id)
        ON DELETE CASCADE
);
