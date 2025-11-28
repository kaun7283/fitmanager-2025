-- entradas de presença para testes (João e Maria vieram bastante, Pedro nunca veio)

INSERT INTO registro_presenca (aluno_id, data_hora_entrada) VALUES
-- João Silva veio bastante esse mês
(1, '2025-11-25 07:15:00'),
(1, '2025-11-24 18:30:00'),
(1, '2025-11-23 08:10:00'),
(1, '2025-11-22 19:45:00'),
(1, '2025-11-20 06:55:00'),
(1, '2025-11-18 17:20:00'),
(1, '2025-11-15 09:00:00'),

-- Maria Oliveira veio bastante também
(2, '2025-11-25 17:40:00'),
(2, '2025-11-24 06:50:00'),
(2, '2025-11-23 18:15:00'),
(2, '2025-11-21 19:00:00'),
(2, '2025-11-19 08:30:00'),
(2, '2025-11-17 17:10:00'),

-- Pedro Santos veio só 1 vez no começo do mês (está bloqueado, mas já veio antes)
(3, '2025-11-05 08:20:00');