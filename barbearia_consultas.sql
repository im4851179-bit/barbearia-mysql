-- =====================================================
-- Consultas de negócio - banco barbearia
-- Execute uma de cada vez, selecionando só a consulta
-- =====================================================

USE barbearia;

-- 1) Qual serviço fatura mais? (só agendamentos concluídos)
SELECT
    s.nome AS servico,
    COUNT(*) AS vezes_realizado,
    SUM(i.preco_cobrado) AS faturamento
FROM item_agendamento i
JOIN servico s       ON s.id_servico = i.id_servico
JOIN agendamento a   ON a.id_agendamento = i.id_agendamento
WHERE a.status = 'concluido'
GROUP BY s.id_servico, s.nome
ORDER BY faturamento DESC;

-- 2) Qual o horário de pico? (exclui cancelados)
SELECT
    HOUR(data_hora) AS hora,
    COUNT(*) AS agendamentos
FROM agendamento
WHERE status <> 'cancelado'
GROUP BY HOUR(data_hora)
ORDER BY agendamentos DESC;

-- 3) Quem não volta há 60 dias?
-- Com os dados de teste, esta consulta volta vazia, porque
-- todas as visitas estão dentro dos últimos 60 dias.
-- Para ver resultados, troque 60 por 30.
SELECT
    c.nome AS cliente,
    c.telefone,
    MAX(a.data_hora) AS ultima_visita
FROM cliente c
LEFT JOIN agendamento a
       ON a.id_cliente = c.id_cliente
      AND a.status = 'concluido'
GROUP BY c.id_cliente, c.nome, c.telefone
HAVING ultima_visita IS NULL
    OR ultima_visita < CURDATE() - INTERVAL 60 DAY
ORDER BY ultima_visita;
