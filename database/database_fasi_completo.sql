 ============================================================

DROP TABLE IF EXISTS interacoes CASCADE;
DROP TABLE IF EXISTS palavras_chave CASCADE;
DROP TABLE IF EXISTS respostas CASCADE;
DROP TABLE IF EXISTS perguntas CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;

-- TABELAS
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    descricao TEXT,
    icone VARCHAR(50),
    ativa BOOLEAN DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT NOW(),
    atualizado_em TIMESTAMP DEFAULT NOW()
);

CREATE TABLE perguntas (
    id SERIAL PRIMARY KEY,
    categoria_id INTEGER NOT NULL REFERENCES categorias(id) ON DELETE CASCADE,
    texto TEXT NOT NULL,
    ativa BOOLEAN DEFAULT TRUE,
    ordem INTEGER DEFAULT 0,
    criado_em TIMESTAMP DEFAULT NOW(),
    atualizado_em TIMESTAMP DEFAULT NOW()
);

CREATE TABLE respostas (
    id SERIAL PRIMARY KEY,
    pergunta_id INTEGER NOT NULL REFERENCES perguntas(id) ON DELETE CASCADE,
    texto TEXT NOT NULL,
    tipo VARCHAR(20) DEFAULT 'curta',
    url_anexo TEXT,
    ativa BOOLEAN DEFAULT TRUE,
    criado_em TIMESTAMP DEFAULT NOW(),
    atualizado_em TIMESTAMP DEFAULT NOW()
);

CREATE TABLE palavras_chave (
    id SERIAL PRIMARY KEY,
    pergunta_id INTEGER NOT NULL REFERENCES perguntas(id) ON DELETE CASCADE,
    palavra VARCHAR(100) NOT NULL,
    peso INTEGER DEFAULT 1
);

CREATE TABLE interacoes (
    id SERIAL PRIMARY KEY,
    sessao_id VARCHAR(100),
    mensagem_usuario TEXT NOT NULL,
    pergunta_id INTEGER REFERENCES perguntas(id),
    respondida BOOLEAN DEFAULT FALSE,
    canal VARCHAR(50) DEFAULT 'web',
    feedback VARCHAR(10),
    criado_em TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_palavras_chave_palavra ON palavras_chave(LOWER(palavra));
CREATE INDEX idx_perguntas_categoria ON perguntas(categoria_id);

-- ============================================================
-- CATEGORIAS
-- ============================================================
INSERT INTO categorias (nome, descricao, icone) VALUES
('Matrícula e Disciplinas', 'Matrículas, disciplinas, créditos e grade', '📋'),
('Estágio', 'Disciplinas de Estágio I e II', '🎓'),
('Atividades Flexibilizadas', 'Disciplinas fora do curso ou campus', '🔄'),
('SIGAA', 'Problemas e procedimentos no sistema SIGAA', '💻'),
('Diplomação', 'Outorga de grau e registro de diploma', '📜'),
('Biblioteca e Periódicos', 'Acesso a artigos e periódicos CAPES', '📚');

-- ============================================================
-- PERGUNTA 1: Qual disciplina devo me matricular?
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'Qual disciplina devo me matricular?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(1, 'Consulte o calendário de ofertas do curso disponível no site da Faculdade.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(1, 'qual disciplina', 5),
(1, 'disciplina matricular', 5),
(1, 'me matricular', 5),
(1, 'matricular', 4),
(1, 'qual matéria', 4),
(1, 'escolher disciplina', 4),
(1, 'oferta', 3),
(1, 'calendário', 3);

-- ============================================================
-- PERGUNTA 2: Como solicitar aumento de créditos?
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'Como solicitar aumento de créditos?', 2);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(2, 'Entre em contato diretamente com o Diretor ou Secretário por e-mail ou mensagem.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(2, 'aumento de créditos', 5),
(2, 'aumentar créditos', 5),
(2, 'créditos', 5),
(2, 'creditos', 5),
(2, 'mais créditos', 5),
(2, 'limite de créditos', 4),
(2, 'mais disciplinas', 3);

-- ============================================================
-- PERGUNTA 3: Conflito de horário
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'O sistema não permite que eu faça determinadas disciplinas devido a conflito de horário. O que devo fazer?', 3);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(3, 'Matricule-se em algumas disciplinas e deixe outras para depois. Lembre-se de que você não pode conquistar o mundo de uma vez. Seja paciente.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(3, 'conflito de horário', 5),
(3, 'conflito', 5),
(3, 'choque de horário', 5),
(3, 'mesmo horário', 5),
(3, 'horário', 4),
(3, 'não permite', 4),
(3, 'sistema não deixa', 4);

-- ============================================================
-- PERGUNTA 4: Reprovei em uma disciplina
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'Reprovei em uma disciplina no semestre passado. O que devo fazer?', 4);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(4, 'Estude e espere a próxima oferta da disciplina em um turno diferente do seu. Você poderá cursar essa disciplina novamente quando ela for ofertada (consulte o quadro de ofertas das disciplinas no site do curso).', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(4, 'reprovei', 5),
(4, 'reprovação', 5),
(4, 'reprovou', 5),
(4, 'reprovado', 5),
(4, 'fui reprovado', 5),
(4, 'bomba', 4),
(4, 'perdi a disciplina', 4),
(4, 'refazer disciplina', 4),
(4, 'cursar novamente', 3);

-- ============================================================
-- PERGUNTA 5: Como funcionam as disciplinas de Estágio I e II?
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(2, 'Como funcionam as disciplinas de Estágio I e II?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(5, 'Essas disciplinas estão no quadro de ofertas do curso (no site), mas não são ofertadas diretamente no SIGAA. A direção, junto com a secretaria, realizará a matrícula durante o período definido no quadro de oferta.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(5, 'estágio', 5),
(5, 'estagio', 5),
(5, 'estágio I', 5),
(5, 'estágio II', 5),
(5, 'estágio 1', 5),
(5, 'estágio 2', 5),
(5, 'estagio I', 5),
(5, 'estagio II', 5),
(5, 'disciplina de estágio', 5),
(5, 'matrícula estágio', 4);

-- ============================================================
-- PERGUNTA 6: Me inscrevi em uma disciplina por engano
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'Me inscrevi em uma disciplina por engano que não faz parte da minha grade. O que devo fazer?', 5);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(6, 'Retorne à tela de matrícula e remova a disciplina indesejada. Atenção na próxima vez!', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(6, 'engano', 5),
(6, 'por engano', 5),
(6, 'errado', 5),
(6, 'errei', 5),
(6, 'disciplina errada', 5),
(6, 'remover disciplina', 5),
(6, 'tirar disciplina', 5),
(6, 'excluir disciplina', 4),
(6, 'não faz parte', 4);

-- ============================================================
-- PERGUNTA 7: Avaliação institucional bloqueia matrícula
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(4, 'Recebi a mensagem "Não é possível realizar a matrícula porque você não preencheu a avaliação institucional". O que devo fazer?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(7, 'Você deve completar a Avaliação Institucional antes de realizar a matrícula. Vá na aba "Ensino", selecione a opção "Avaliação Institucional" e preencha a avaliação.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(7, 'avaliação institucional', 5),
(7, 'avaliacao institucional', 5),
(7, 'não preencheu', 5),
(7, 'preencher avaliação', 5),
(7, 'bloqueia matrícula', 4),
(7, 'bloqueado', 4),
(7, 'impedido de matricular', 4);

-- ============================================================
-- PERGUNTA 8: Nenhuma disciplina aparece no SIGAA
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(4, 'Nenhuma disciplina aparece no SIGAA. O que devo fazer?', 2);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(8, 'Adicione as disciplinas manualmente. Siga estes passos: "Adicionar Turma" -> "Adicionar disciplinas por código". Os códigos estão disponíveis na lista de ofertas da FASI.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(8, 'nenhuma disciplina', 5),
(8, 'não aparece', 5),
(8, 'sigaa vazio', 5),
(8, 'sigaa', 5),
(8, 'SIGAA', 5),
(8, 'disciplinas não aparecem', 5),
(8, 'adicionar turma', 5),
(8, 'adicionar disciplina', 4),
(8, 'código', 3);

-- ============================================================
-- PERGUNTA 9: Quando será oferta de uma disciplina?
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(1, 'Quando será a oferta de uma determinada disciplina?', 6);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(9, 'Consulte o calendário de ofertas do curso disponível no site da Faculdade.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(9, 'quando será oferta', 5),
(9, 'quando oferta', 5),
(9, 'próxima oferta', 5),
(9, 'quando vai ter', 5),
(9, 'oferta de disciplina', 5),
(9, 'quando ofertar', 4),
(9, 'previsão de oferta', 4);

-- ============================================================
-- PERGUNTA 10: Outorga de grau / Registro de diploma
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(5, 'Como iniciar o processo de outorga de grau (ou registro de diploma)?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo, url_anexo) VALUES
(10, '1. Entre no SIGAA
2. Localize menu "Ensino"
3. Localize opção "Solicitação Validação de Documentos para Registro de Diploma"
4. Anexar: Diploma de Ensino Médio, Carteira de Identidade e Declaração de Quitação da Biblioteca', 'curta', 'https://sigaa.ufpa.br');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(10, 'outorga', 5),
(10, 'outorga de grau', 5),
(10, 'diploma', 5),
(10, 'registro de diploma', 5),
(10, 'grau', 4),
(10, 'formatura', 4),
(10, 'formar', 4),
(10, 'formando', 4),
(10, 'concluir curso', 4),
(10, 'conclusão', 3);

-- ============================================================
-- PERGUNTA 11: Atividade flexibilizada fora da UFPA
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(3, 'O aluno pode fazer disciplina (atividade flexibilizada) fora da UFPA? Se sim, como será computada no SIGAA?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(11, 'Sim, o aluno pode cursar disciplinas em outras Instituições de Ensino Superior (IES). Para que as horas sejam validadas, a disciplina deve ser de uma área de conhecimento relevante para a sua formação. A Unidade Acadêmica da UFPA ou de outra IES que ofertar a disciplina será a responsável por computar a carga horária. A matrícula e o registro no SIGAA serão realizados de acordo com os procedimentos específicos definidos para o aproveitamento de estudos externos.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(11, 'fora da ufpa', 5),
(11, 'outra instituição', 5),
(11, 'outra IES', 5),
(11, 'flexibilizada fora', 5),
(11, 'flexibilizada', 4),
(11, 'atividade flexibilizada', 4),
(11, 'aproveitamento externo', 4),
(11, 'estudos externos', 4);

-- ============================================================
-- PERGUNTA 12: Atividade flexibilizada fora do Campus de Cametá
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(3, 'O aluno pode fazer disciplina (atividade flexibilizada) na UFPA, mas fora do Campus de Cametá? Se sim, como solicitar?', 2);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(12, 'Sim, é possível cursar disciplinas em outros campi da UFPA. A matrícula nas atividades flexibilizadas dentro da UFPA será feita diretamente pelo SIGAA. Os cursos de graduação da UFPA podem disponibilizar vagas de livre acesso em suas disciplinas, que são destinadas a alunos de cursos com essa modalidade de flexibilização.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(12, 'fora do campus', 5),
(12, 'outro campus', 5),
(12, 'outros campi', 5),
(12, 'cametá', 5),
(12, 'fora de cametá', 5),
(12, 'livre acesso', 4),
(12, 'flexibilizada ufpa', 4);

-- ============================================================
-- PERGUNTA 13: Quais tipos de disciplinas flexibilizadas? Restrições?
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(3, 'O aluno pode fazer quais tipos de disciplinas (atividade flexibilizada)? Existe alguma restrição?', 3);
INSERT INTO respostas (pergunta_id, texto, tipo) VALUES
(13, 'O aluno pode escolher as disciplinas de acordo com seus interesses e preferências. A principal restrição é que a reserva de vagas para as atividades flexibilizadas não se aplica a disciplinas como TCC, estágios e práticas que sejam regulamentadas por normas específicas. Nesses casos, o aluno deve seguir as regras de seu curso.', 'curta');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(13, 'quais tipos', 5),
(13, 'tipos de disciplina', 5),
(13, 'restrição', 5),
(13, 'restrições', 5),
(13, 'pode fazer', 4),
(13, 'flexibilizada restrição', 4),
(13, 'limitação', 3);

-- ============================================================
-- PERGUNTA 14: Como acessar periódicos CAPES
-- ============================================================
INSERT INTO perguntas (categoria_id, texto, ordem) VALUES
(6, 'Como posso acessar artigos e periódicos científicos usando meu login institucional da UFPA?', 1);
INSERT INTO respostas (pergunta_id, texto, tipo, url_anexo) VALUES
(14, 'O acesso ao acervo de periódicos da CAPES é um benefício para toda a comunidade acadêmica. Siga este passo a passo:

1. Acesse o Portal de Periódicos da CAPES: https://www.periodicos.capes.gov.br/
2. Clique em "ACESSO CAFE" no menu superior
3. Selecione "UFPA" na lista de instituições e clique em "Enviar"
4. Faça login com seu e-mail institucional completo (ex: seulogin@ufpa.br)
5. Pronto! Você terá acesso a todas as bases de periódicos e artigos científicos.

Para buscar uma base específica (ex: IEEE Xplore):
- Navegue até Acervo > Lista de bases e coleções
- Digite o nome da base na busca e clique em "Enviar"', 'curta', 'https://www.periodicos.capes.gov.br/');
INSERT INTO palavras_chave (pergunta_id, palavra, peso) VALUES
(14, 'periódicos', 5),
(14, 'periodicos', 5),
(14, 'periódico', 5),
(14, 'periodico', 5),
(14, 'artigos', 5),
(14, 'artigo', 5),
(14, 'capes', 5),
(14, 'CAPES', 5),
(14, 'ieee', 5),
(14, 'IEEE', 5),
(14, 'científico', 4),
(14, 'cientifico', 4),
(14, 'login institucional', 4),
(14, 'acervo digital', 4),
(14, 'portal de periódicos', 4),
(14, 'biblioteca digital', 4),
(14, 'acesso cafe', 4),
(14, 'base de dados', 3);

-- ============================================================
-- FUNÇÕES
-- ============================================================

CREATE OR REPLACE FUNCTION buscar_resposta(texto_usuario TEXT)
RETURNS TABLE (
    pergunta_id INTEGER,
    pergunta_texto TEXT,
    resposta_texto TEXT,
    categoria_nome VARCHAR(100),
    categoria_icone VARCHAR(50),
    relevancia BIGINT
) AS $$
BEGIN
    RETURN QUERY
    SELECT 
        p.id, p.texto, r.texto, c.nome, c.icone, SUM(pk.peso)
    FROM palavras_chave pk
    JOIN perguntas p ON pk.pergunta_id = p.id
    JOIN respostas r ON r.pergunta_id = p.id AND r.ativa = TRUE
    JOIN categorias c ON p.categoria_id = c.id
    WHERE p.ativa = TRUE AND c.ativa = TRUE
      AND LOWER(texto_usuario) LIKE '%' || LOWER(pk.palavra) || '%'
    GROUP BY p.id, p.texto, r.texto, c.nome, c.icone
    ORDER BY SUM(pk.peso) DESC
    LIMIT 3;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION listar_categorias()
RETURNS TABLE (id INTEGER, nome VARCHAR(100), icone VARCHAR(50), total_perguntas BIGINT) AS $$
BEGIN
    RETURN QUERY
    SELECT c.id, c.nome, c.icone, COUNT(p.id)
    FROM categorias c
    LEFT JOIN perguntas p ON p.categoria_id = c.id AND p.ativa = TRUE
    WHERE c.ativa = TRUE
    GROUP BY c.id, c.nome, c.icone
    ORDER BY c.nome;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- TESTE: Verifique se todas as perguntas respondem
-- Execute após importar para validar:
-- ============================================================
-- SELECT * FROM buscar_resposta('reprovei');
-- SELECT * FROM buscar_resposta('diploma');
-- SELECT * FROM buscar_resposta('SIGAA');
-- SELECT * FROM buscar_resposta('estágio');
-- SELECT * FROM buscar_resposta('periódicos');
-- SELECT * FROM buscar_resposta('créditos');
-- SELECT * FROM buscar_resposta('conflito');
-- SELECT * FROM buscar_resposta('engano');
-- SELECT * FROM buscar_resposta('avaliação institucional');
-- SELECT * FROM buscar_resposta('flexibilizada');
-- SELECT * FROM buscar_resposta('fora da ufpa');
-- SELECT * FROM buscar_resposta('outro campus');
-- SELECT * FROM buscar_resposta('restrição');
-- SELECT * FROM buscar_resposta('capes');
