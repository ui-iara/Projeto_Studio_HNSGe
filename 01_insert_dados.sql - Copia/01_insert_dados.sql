
-- 1. Inserindo Setores
INSERT INTO SETOR (id_setor, nome_setor) VALUES 
(1, 'Marketing'),
(2, 'UTI Adulto'),
(3, 'Recursos Humanos'),
(4, 'Diretoria Médica');

-- 2. Inserindo Tipos de Demanda
INSERT INTO TIPO_DEMANDA (id_tipo, descricao) VALUES 
(1, 'Banner Impresso'),
(2, 'Post para Redes Sociais'),
(3, 'Vídeo Institucional'),
(4, 'Comunicado Interno (E-mail)');

-- 3. Inserindo Status
INSERT INTO STATUS (id_status, descricao) VALUES 
(1, 'Pendente'),
(2, 'Em Produção'),
(3, 'Em Aprovação'),
(4, 'Concluído'),
(5, 'Cancelado');

-- 4. Inserindo Usuários (Designers e Solicitantes)
INSERT INTO USUARIO (id_usuario, nome, email, senha, perfil, id_setor) VALUES 
(1, 'Ana Designer', 'ana@hnsg.com', '123456', 'Designer', 1),
(2, 'Carlos Criativo', 'carlos@hnsg.com', '123456', 'Designer', 1),
(3, 'Roberto Chefe UTI', 'roberto@hnsg.com', 'senha123', 'Solicitante', 2),
(4, 'Julia do RH', 'julia@hnsg.com', 'rh2025', 'Solicitante', 3);

-- 5. Inserindo Demandas (Os Jobs)
INSERT INTO DEMANDA (titulo, texto_briefing, data_solicitacao, data_entrega_prevista, prioridade, id_solicitante, id_designer, id_tipo, id_status) VALUES 
('Campanha Lavagem das Mãos', 'Criar cartazes para colar nas pias da UTI reforçando a higiene.', '2025-11-01 10:00:00', '2025-11-10', 'Alta', 3, 1, 1, 2),
('Post Dia do Médico', 'Post carrossel com fotos da equipe para o Instagram.', '2025-10-15 14:30:00', '2025-10-18', 'Média', 4, 2, 2, 4),
('Comunicado Férias', 'Template de e-mail sobre o recesso de fim de ano.', '2025-11-20 09:00:00', '2025-11-25', 'Baixa', 4, 1, 4, 1),
('Banner Outubro Rosa', 'Banner gigante para a fachada do hospital.', '2025-09-01 08:00:00', '2025-10-01', 'Alta', 3, 2, 1, 4);