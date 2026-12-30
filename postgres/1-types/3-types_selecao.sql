
-- Utilizado na função processa classificacao
drop type if exists selecao.tp_lista_universal cascade;
create type selecao.tp_lista_universal as
(
	id_oferta_curso bigint,
	id_fase bigint,
	--id_inscricao bigint,
	nr_inscricao bigint,
	nm_candidato character varying,
	fg_classificado boolean, -- Variavel que identifica quem nao foi eliminado
	id_cota_processamento bigint,
	od_cota_universal bigint
);

-- Utilizado na função processa classificacao
drop type if exists selecao.tp_cota_vaga cascade;
create type selecao.tp_cota_vaga as
(
	id_cota bigint,
	nr_vagas bigint,
	od_cota bigint
);

-- Utilizado na função processa classificacao
drop type if exists selecao.tp_cota_migracao cascade;
create type selecao.tp_cota_migracao as
(
	id_cota bigint,
	ar_migracao bigint[],
	od_cota bigint
);


-- Utilizado em selecao.resultado_mc para armazenar as notas e garantir que elas não serão modificadas
-- Nao dropar sob risco de perder os registros da tabela mencionada
drop type if exists selecao.tp_nota cascade;
create type selecao.tp_nota as
(
	cd_materia character varying,
	vr_nota numeric,
	vr_peso numeric,
	vr_nota_final numeric,
	vr_respostas character varying
);

-- Retorno da funcao que faz a classificacao universal das provas
drop type if exists selecao.tp_classificacao_universal_prova cascade;
create type selecao.tp_classificacao_universal_prova as
(
	id_processo bigint,
	id_oferta_curso bigint,
	id_modo_ingresso bigint,
	id_fase bigint,
	id_inscricao bigint,
	nm_candidato character varying,
	dt_nascimento date,
	vr_renda_familiar numeric,
	id_sistema_cotas bigint,
	id_cota_inscricao bigint,
	id_cota_processamento bigint,
	fg_classificado boolean,
	od_cota_universal bigint, -- Alterado em 2025-05-22
	ar_nota selecao.tp_nota[],
	vr_nota_final numeric
);

-- Retorno da funcao que faz a classificao universal do sorteio
drop type if exists selecao.tp_classificacao_universal_sorteio cascade;
create type selecao.tp_classificacao_universal_sorteio as
(
	id_processo bigint,
	id_oferta_curso bigint,
	id_modo_ingresso bigint,
	id_fase bigint,
	id_sorteio bigint,
	id_inscricao bigint,
	nm_candidato character varying,
	id_sistema_cotas bigint,
	id_cota_inscricao bigint,
	id_cota_processamento bigint,
	fg_classificado boolean,
	od_cota_universal bigint, -- Alterado em 2025-05-22
	sq_aleatoria double precision
);

-- Utilizado na função processa classificacao
drop type if exists selecao.tp_classificacao_cotas cascade;
create type selecao.tp_classificacao_cotas as
(
	id_oferta_curso bigint,
	id_fase bigint,
	id_inscricao bigint,
	nm_candidato character varying,
	fg_classificado boolean, -- Variavel que identifica quem nao foi eliminado
	id_cota_processamento bigint,
	od_cota_processamento bigint,
	od_cota_universal bigint,
	id_cota_aprovacao bigint,
	id_cota_origem bigint,
	fg_aprovado boolean -- Variavel interna que uilizada para identificar quem aprovou pela funcao
);

-- Utilizado na função processa classificacao
drop type if exists selecao.tp_oferta_curso cascade;
create type selecao.tp_oferta_curso as
(
	id_processo bigint,
	id_oferta_curso bigint,
	id_modo_ingresso bigint,
	id_sistema_cotas bigint,
	id_modelo_avaliacao bigint,
	id_fase bigint,
	id_chamada bigint
);

drop type if exists selecao.tp_nota_agrupada cascade;
create type selecao.tp_nota_agrupada as
(
	id_prova integer,
	od_materia integer,
	id_materia integer,
	nm_materia character varying,
	cd_materia character varying,
	vr_inicial integer,
	vr_final integer,
	nr_questoes integer
);