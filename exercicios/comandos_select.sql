SELECT *
FROM pessoa;

SELECT nome, email, data_nasc
FROM pessoa;

SELECT nome, email, data_nasc
FROM pessoa
OFFSET 2 LIMIT 6;

SELECT nome, email, EXTRACT(YEAR FROM AGE(data_nasc)) AS idade
FROM pessoa;

SELECT COUNT(*) AS quantidade_agendamentos
FROM agendamento;

SELECT dt_consulta, CONCAT('R$ ', ROUND(valor_consulta * 0.95, 2)) AS valor_com_desconto
FROM agendamento;

SELECT p.nome, p.cpf, p.email
FROM pessoa p
INNER JOIN paciente pa ON p.cpf = pa.cpf
WHERE pa.plano_saude = FALSE;

SELECT *
FROM agendamento
WHERE EXTRACT(MONTH FROM dt_agendamento) = EXTRACT(MONTH FROM dt_consulta)
  AND EXTRACT(YEAR FROM dt_agendamento) = EXTRACT(YEAR FROM dt_consulta);

SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pa ON p.cpf = pa.cpf
WHERE p.telefone IS NULL;

SELECT DATE(dt_consulta) AS data_consulta
FROM agendamento
WHERE valor_consulta BETWEEN 50.00 AND 100.00;

SELECT p.cpf, p.nome, p.email
FROM pessoa p
INNER JOIN paciente pa ON p.cpf = pa.cpf
WHERE p.endereco ILIKE '%Natal%';

SELECT p.cpf, p.nome, p.email, p.data_nasc
FROM pessoa p
INNER JOIN paciente pa ON p.cpf = pa.cpf
ORDER BY p.data_nasc;

SELECT COUNT(*) AS quantidade_sem_plano
FROM paciente
WHERE plano_saude = FALSE;

SELECT DATE(dt_consulta) AS dia_consulta,
       MAX(valor_consulta) AS maior_valor,
       MIN(valor_consulta) AS menor_valor
FROM agendamento
GROUP BY DATE(dt_consulta)
ORDER BY dia_consulta;

SELECT AVG(valor_consulta) AS media_valor
FROM agendamento
WHERE EXTRACT(MONTH FROM dt_consulta) = 12;

SELECT DISTINCT p.nome, p.email
FROM pessoa p
INNER JOIN paciente pa ON p.cpf = pa.cpf
INNER JOIN agendamento a ON pa.codigo = a.codigo_paciente
WHERE EXTRACT(MONTH FROM a.dt_consulta) = EXTRACT(MONTH FROM p.data_nasc)
  AND EXTRACT(DAY FROM a.dt_consulta) = EXTRACT(DAY FROM p.data_nasc);

SELECT p.nome, p.email, p.cpf, e.descricao AS especialidade
FROM pessoa p
INNER JOIN medico m ON p.cpf = m.cpf
INNER JOIN medico_especialidade me ON m.crm = me.crm
INNER JOIN especialidade e ON me.id_especialidade = e.id;

SELECT p.nome, m.crm, COUNT(a.crm) AS quantidade_consultas
FROM medico m
INNER JOIN pessoa p ON m.cpf = p.cpf
LEFT JOIN agendamento a ON m.crm = a.crm
GROUP BY p.nome, m.crm;
