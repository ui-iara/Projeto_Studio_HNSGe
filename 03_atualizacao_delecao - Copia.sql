-- --- UPDATE (Atualizar Dados) ---

-- 1. Mudar status de uma demanda para 'Em Produção'
UPDATE DEMANDA
SET id_status = 2 
WHERE id_demanda = 3;

-- 2. Trocar o designer de uma demanda
UPDATE DEMANDA
SET id_designer = 2 
WHERE id_demanda = 1;

-- 3. Adiar o prazo das demandas de prioridade 'Baixa'
UPDATE DEMANDA
SET data_entrega_prevista = DATE_ADD(data_entrega_prevista, INTERVAL 2 DAY)
WHERE prioridade = 'Baixa';


-- --- DELETE (Apagar Dados) ---

-- 1. Deletar demandas canceladas de um título específico
DELETE FROM DEMANDA
WHERE titulo = 'Comunicado Férias' AND id_status = 5;

-- 2. Remover um tipo de demanda antigo
DELETE FROM TIPO_DEMANDA
WHERE descricao = 'Vídeo Institucional';

-- 3. Limpar histórico antigo
DELETE FROM DEMANDA
WHERE data_solicitacao < '2020-01-01';