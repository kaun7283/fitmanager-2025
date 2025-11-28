CREATE DATABASE IF NOT EXISTS fitmanager;
USE fitmanager;

CREATE TABLE aluno (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(20),
    data_nascimento DATE,
    data_cadastro DATE DEFAULT (CURDATE())
);

CREATE TABLE plano (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    duracao_meses INT NOT NULL
);

CREATE TABLE matricula (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT,
    plano_id INT,
    data_inicio DATE NOT NULL,
    data_vencimento DATE NOT NULL,
    status ENUM('ATIVA', 'BLOQUEADA', 'CANCELADA') DEFAULT 'ATIVA',
    FOREIGN KEY (aluno_id) REFERENCES aluno(id),
    FOREIGN KEY (plano_id) REFERENCES plano(id)
);

CREATE TABLE registro_presenca (
    id INT AUTO_INCREMENT PRIMARY KEY,
    aluno_id INT,
    data_hora_entrada DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_hora_saida DATETIME NULL,
    FOREIGN KEY (aluno_id) REFERENCES aluno(id)
);