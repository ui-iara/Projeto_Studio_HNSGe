-- Consulta 1: Listar todas as demandas com nome do solicitante, nome do designer e status atual
SELECT 
    d.titulo,
    u_solic.nome AS solicitante,
    u_desig.nome AS designer,
    s.descricao AS status_atual,
    d.data_entrega_prevista
FROM DEMANDA d
JOIN USUARIO u_solic ON d.id_solicitante = u_solic.id_usuario
JOIN USUARIO u_desig ON d.id_designer = u_desig.id_usuario
JOIN STATUS s ON d.id_status = s.id_status;

-- Consulta 2: Contar quantas demandas cada Designer tem "Em Produção"
SELECT 
    u.nome AS designer,
    COUNT(d.id_demanda) AS total_demandas
FROM DEMANDA d
JOIN USUARIO u ON d.id_designer = u.id_usuario
WHERE d.id_status = 2 
GROUP BY u.nome;

-- Consulta 3: Listar apenas as demandas de prioridade 'Alta' ordenadas por data
SELECT titulo, prioridade, data_entrega_prevista
FROM DEMANDA
WHERE prioridade = 'Alta'
ORDER BY data_entrega_prevista ASC;

-- Consulta 4: Mostrar quais setores mais solicitam demandas
SELECT 
    setor.nome_setor,
    COUNT(d.id_demanda) AS quantidade_pedidos
FROM DEMANDA d
JOIN USUARIO u ON d.id_solicitante = u.id_usuario
JOIN SETOR setor ON u.id_setor = setor.id_setor
GROUP BY setor.nome_setor
ORDER BY quantidade_pedidos DESC
LIMIT 3;