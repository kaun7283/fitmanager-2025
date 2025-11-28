-- 1) Todos os alunos que têm matrícula ativa + quantas vezes já vieram esse mês
SELECT 
    aluno.nome,
    aluno.cpf,
    plano.nome,
    matricula.data_vencimento,
    COUNT(registro_presenca.id) AS total_de_vezes_que_veio
FROM aluno
JOIN matricula ON aluno.id = matricula.aluno_id
JOIN plano ON matricula.plano_id = plano.id
LEFT JOIN registro_presenca ON aluno.id = registro_presenca.aluno_id
WHERE matricula.status = 'ATIVA'
GROUP BY aluno.nome, aluno.cpf, plano.nome, matricula.data_vencimento;

-- 2) Ranking dos alunos que mais vieram na academia (em novembro)
SELECT 
    aluno.nome,
    aluno.cpf,
    COUNT(registro_presenca.id) AS total_de_entradas
FROM aluno
LEFT JOIN registro_presenca ON aluno.id = registro_presenca.aluno_id
WHERE MONTH(registro_presenca.data_hora_entrada) = 11
   OR registro_presenca.data_hora_entrada IS NULL
GROUP BY aluno.nome, aluno.cpf
ORDER BY total_de_entradas DESC;

-- 3) Quem veio na academia nos últimos 7 dias (25 de novembro pra trás)
SELECT 
    aluno.nome,
    aluno.cpf,
    registro_presenca.data_hora_entrada
FROM aluno
JOIN registro_presenca ON aluno.id = registro_presenca.aluno_id
WHERE registro_presenca.data_hora_entrada >= '2025-11-19'
ORDER BY registro_presenca.data_hora_entrada DESC;

-- 4) Quantas vezes cada aluno veio em cada dia (pra ver frequência diária)
SELECT 
    aluno.nome,
    DATE(registro_presenca.data_hora_entrada) AS dia,
    COUNT(*) AS quantas_vezes_veio_no_dia
FROM aluno
JOIN registro_presenca ON aluno.id = registro_presenca.aluno_id
GROUP BY aluno.nome, DATE(registro_presenca.data_hora_entrada)
ORDER BY dia DESC, aluno.nome;

-- 5) Alunos que vieram mais de 5 vezes esse mês
SELECT 
    aluno.nome,
    aluno.cpf,
    COUNT(registro_presenca.id) AS total_de_vezes
FROM aluno
JOIN registro_presenca ON aluno.id = registro_presenca.aluno_id
WHERE MONTH(registro_presenca.data_hora_entrada) = 11
GROUP BY aluno.nome, aluno.cpf
HAVING COUNT(registro_presenca.id) > 5;