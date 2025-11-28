-- Dados de teste
INSERT INTO plano (nome, valor, duracao_meses) VALUES
('Mensal', 99.90, 1),('Trimestral', 270.00, 3),('Semestral', 510.00, 6),('Anual', 950.00, 12);

INSERT INTO aluno (nome, cpf, telefone, data_nascimento) VALUES
('João Silva', '123.456.789-00', '(11)98765-4321', '1998-05-20'),
('Maria Oliveira', '987.654.321-00', '(11)91234-5678', '2001-08-15'),
('Pedro Santos', '111.222.333-44', '(11)99888-7766', '1995-03-10');

INSERT INTO matricula (aluno_id, plano_id, data_inicio, data_vencimento, status) VALUES
(1, 1, '2025-11-01', '2025-12-01', 'ATIVA'),
(2, 3, '2025-09-01', '2026-03-01', 'ATIVA'),
(3, 1, '2025-10-01', '2025-11-01', 'BLOQUEADA');