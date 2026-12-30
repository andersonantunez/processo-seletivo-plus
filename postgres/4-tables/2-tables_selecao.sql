
/*
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
O índice criado pela constraint UNIQUE é interno e gerenciado automaticamente pelo PostgreSQL. 
Você não precisa (nem deve) criar manualmente um índice adicional para a mesma coluna ou conjunto de colunas, a menos que tenha requisitos específicos.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Não é necessário criar um índice adicional para a chave estrangeira (id), porque o índice gerado pela chave primária cobre todas as necessidades de performance para essa coluna.
Se, no futuro, você perceber que há problemas de desempenho específicos em consultas, então podemos revisar o esquema, mas, neste caso, o banco já está otimizando o acesso.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
Se não há consultas frequentes isoladas por id_modulo ou id_acao, você não precisa criar índices individuais.
Se essas colunas são frequentemente usadas em filtros ou joins isolados, adicione os índices.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
*/

-- Essa tabela identifica as pessoas fisicas que podem ser candidatos.
/*
create table selecao.candidato
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	primary key (id),
	foreign key (id) references cup.pessoa_fisica (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.candidato (dh_alteracao);
create index on selecao.candidato (id_sessao_alt);
*/

create table selecao.processo_tipo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_processo_tipo character varying not null,
	cd_processo_tipo character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_processo_tipo), 
	unique (cd_processo_tipo),
	check (cd_processo_tipo ~ '^[A-Z]{2,3}$')
);

create index on selecao.processo_tipo (dh_alteracao);
create index on selecao.processo_tipo (id_sessao_alt);

create table selecao.sistema_cotas
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_sistema_cotas character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_sistema_cotas) 
);

create index on selecao.sistema_cotas (dh_alteracao);
create index on selecao.sistema_cotas (id_sessao_alt);

create table selecao.sistema_cotas_item
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_sistema_cotas bigint not null,
	id_cota bigint not null,
	cd_cota character varying not null,
	nm_cota character varying not null,
	ds_cota character varying not null,
	od_apresentacao bigint not null,
	od_processamento bigint not null,
	od_migracao bigint not null,
	ar_migracao bigint[],
	primary key (id_sistema_cotas, id_cota),
	foreign key (id_sessao_alt) references comum.sessao (id),
	foreign key (id_sistema_cotas) references selecao.sistema_cotas (id)
);

create index on selecao.sistema_cotas_item (dh_alteracao);
create index on selecao.sistema_cotas_item (id_sessao_alt);

create unique index on selecao.sistema_cotas_item (id); --@@@@@
create index on selecao.sistema_cotas_item (id_sistema_cotas);
create index on selecao.sistema_cotas_item (id_cota);

create table selecao.processo_status
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_processo_status character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_processo_status)
);

create index on selecao.processo_status (dh_alteracao);
create index on selecao.processo_status (id_sessao_alt);

create table selecao.processo
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_cliente bigint not null,
	nm_processo character varying not null,
	cd_processo character varying not null,
	nr_ano bigint not null,
	nr_periodo bigint not null,
	id_processo_tipo bigint not null,
	id_processo_status bigint not null,
	id_sistema_cotas bigint not null,
	primary key (id),
	--Aqui precisa de integracao
	--foreign key (id_cliente) references gpa.cliente (id),
	foreign key (id_processo_tipo) references selecao.processo_tipo (id),
	foreign key (id_processo_status) references selecao.processo_status (id),
	foreign key (id_sistema_cotas) references selecao.sistema_cotas (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.processo (dh_alteracao);
create index on selecao.processo (id_sessao_alt);

create index on selecao.processo (id_cliente);
create index on selecao.processo (nm_processo);
create index on selecao.processo (cd_processo);
create index on selecao.processo (nr_ano);
create index on selecao.processo (nr_periodo);
create index on selecao.processo (id_processo_tipo);
create index on selecao.processo (id_processo_status);
create index on selecao.processo (id_sistema_cotas);

create table selecao.banco
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_banco character varying not null,
    cd_banco character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
    unique (cd_banco),
    check (cd_banco ~ '^\d{3}$')
);

create index on selecao.banco (dh_alteracao);
create index on selecao.banco (id_sessao_alt);

create index on selecao.banco (nm_banco);

create table selecao.banco_conta
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    id_banco bigint not null,
    nr_agencia character varying not null,
    dv_agencia character varying,
    nr_conta character varying not null,
    dv_conta character varying,
    primary key (id),
    foreign key (id_banco) references selecao.banco (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
    unique (nr_agencia, dv_agencia, nr_conta, dv_conta)
);

create index on selecao.banco_conta (dh_alteracao);
create index on selecao.banco_conta (id_sessao_alt);

create index on selecao.banco_conta (id_banco);

create table selecao.banco_convenio_bb
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    nr_convenio_cobranca character varying not null,
    nr_convenio_ecommerce character varying,
    nr_contrato character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nr_convenio_cobranca, nr_convenio_ecommerce, nr_contrato), 
    check (nr_contrato ~ '\d{8}$'),
    check (nr_convenio_cobranca ~ '\d{7}$'),
    check (nr_convenio_ecommerce ~ '\d{6}$')
);

create index on selecao.banco_convenio_bb (dh_alteracao);
create index on selecao.banco_convenio_bb (id_sessao_alt);

create table selecao.processo_conta
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_banco_conta bigint not null,
	id_banco_convenio_bb bigint,
	primary key (id),
	foreign key (id) references selecao.processo (id),
	foreign key (id_banco_conta) references selecao.banco_conta (id),
	foreign key (id_banco_convenio_bb) references selecao.banco_convenio_bb (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.processo_conta (dh_alteracao);
create index on selecao.processo_conta (id_sessao_alt);

create index on selecao.processo_conta (id_banco_conta);
create index on selecao.processo_conta (id_banco_convenio_bb);

create table selecao.processo_complemento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	nr_ano bigint not null,
	nr_periodo bigint not null,
	vr_salario_minimo numeric,
	fg_lingua_estrangeira boolean,
	ar_ano_enem bigint[],
	primary key (id),
	foreign key (id) references selecao.processo (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.processo_complemento (dh_alteracao);
create index on selecao.processo_complemento (id_sessao_alt);

create index on selecao.processo_complemento (nr_ano);
create index on selecao.processo_complemento (nr_periodo);

/*
create table selecao.processo_edital
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	nm_edital character varying not null,
	nr_edital character varying,
	primary key (id, id_processo),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.processo_edital (dh_alteracao);
create index on selecao.processo_edital (id_sessao_alt);

create index on selecao.processo_edital (id_processo);
create index on selecao.processo_edital (nm_edital);
create index on selecao.processo_edital (nr_edital);
*/

create table selecao.curso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_curso character varying not null,
	cd_curso character varying,
	fg_exige_prova_pratica boolean not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_curso),
	unique (cd_curso),
	check (cd_curso ~ '^[A-Z0-9]*$')
);

create index on selecao.curso (dh_alteracao);
create index on selecao.curso (id_sessao_alt);

create table selecao.turno
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_turno character varying not null,
	cd_turno character varying,
	cd_legado character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_turno),
	unique (cd_turno),
	check (cd_turno ~ '^[A-Z0-9]{3,5}$'),
	check (cd_legado ~ '^[A-Z0-9]{1}$')
);


create index on selecao.turno (dh_alteracao);
create index on selecao.turno (id_sessao_alt);

create table selecao.modo_ingresso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_modo_ingresso character varying not null,
	--cd_modo_ingresso character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_modo_ingresso)
	--unique (cd_modo_ingresso),
	--check (cd_modo_ingresso ~ '^[A-Z]{2}$')
);

create index on selecao.modo_ingresso (dh_alteracao);
create index on selecao.modo_ingresso (id_sessao_alt);


create table selecao.opcao_ingresso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_opcao_ingresso character varying not null,
	cd_opcao_ingresso character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_opcao_ingresso),
	check (cd_opcao_ingresso ~ '^[A-Z]{2}$')
);

create index on selecao.opcao_ingresso (dh_alteracao);
create index on selecao.opcao_ingresso (id_sessao_alt);

create table selecao.modo_ingresso_opcao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_modo_ingresso bigint not null,
	id_opcao_ingresso bigint not null,
	primary key (id_modo_ingresso, id_opcao_ingresso),
	foreign key (id_modo_ingresso) references selecao.modo_ingresso (id),
	foreign key (id_opcao_ingresso) references selecao.opcao_ingresso (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique(id)
);

create index on selecao.modo_ingresso_opcao (dh_alteracao);
create index on selecao.modo_ingresso_opcao (id_sessao_alt);

create index on selecao.modo_ingresso_opcao (id_modo_ingresso);
create index on selecao.modo_ingresso_opcao (id_opcao_ingresso);

create table selecao.modalidade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_modalidade character varying not null,
	cd_modalidade character varying not null,
	cd_legado character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_modalidade),
	unique (cd_modalidade),
	unique (cd_legado),
	check (cd_modalidade ~ '^[A-Z]{3}$'),
	check (cd_legado ~ '^[A-Z]{1}$')
);

create index on selecao.modalidade (dh_alteracao);
create index on selecao.modalidade (id_sessao_alt);

create table selecao.processo_cobranca
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_modalidade bigint not null,
	id_opcao_ingresso bigint not null,
	vr_cobranca numeric not null,
	primary key (id),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_modalidade) references selecao.modalidade (id),
	foreign key (id_opcao_ingresso) references selecao.opcao_ingresso (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_modalidade, id_opcao_ingresso),
	check (vr_cobranca >= 0)
);

create index on selecao.processo_cobranca (dh_alteracao);
create index on selecao.processo_cobranca (id_sessao_alt);

create index on selecao.processo_cobranca (id_processo);
create index on selecao.processo_cobranca (id_modalidade);
create index on selecao.processo_cobranca (id_opcao_ingresso);


create table selecao.modelo_avaliacao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_modelo_avaliacao character varying not null,
	id_modo_ingresso bigint not null,
	fg_exige_prova_pratica boolean not null,
	fg_aplicacao_propria boolean not null,
	ar_id_modalidade bigint[] not null,
	ar_id_processo_tipo bigint[] not null,
	primary key (id),
	foreign key (id_modo_ingresso) references selecao.modo_ingresso (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.modelo_avaliacao (dh_alteracao);
create index on selecao.modelo_avaliacao (id_sessao_alt);

create index on selecao.modelo_avaliacao (id_modo_ingresso);
create index on selecao.modelo_avaliacao (fg_exige_prova_pratica);
create index on selecao.modelo_avaliacao (fg_aplicacao_propria);

create table selecao.fase
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_fase character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_fase)
);

create index on selecao.fase (dh_alteracao);
create index on selecao.fase (id_sessao_alt);

create table selecao.processo_modelo_avaliacao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_modalidade bigint not null,
	id_fase bigint not null,
	nr_modelo_avaliacao bigint not null,
	id_modelo_avaliacao bigint not null,
	primary key (id),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_modo_ingresso) references selecao.modo_ingresso (id),
	foreign key (id_modalidade) references selecao.modalidade (id),
	foreign key (id_fase) references selecao.fase (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_modo_ingresso, id_modalidade, id_fase, nr_modelo_avaliacao),
	check (id_modo_ingresso not in (0)) -- Precisa liberar o modo de ingresso 3 pois alguns cursos exigem prova prática
);

create index on selecao.processo_modelo_avaliacao (dh_alteracao);
create index on selecao.processo_modelo_avaliacao (id_sessao_alt);

create index on selecao.processo_modelo_avaliacao (id_processo);
create index on selecao.processo_modelo_avaliacao (id_modo_ingresso);
create index on selecao.processo_modelo_avaliacao (id_modalidade);
create index on selecao.processo_modelo_avaliacao (id_fase);
create index on selecao.processo_modelo_avaliacao (nr_modelo_avaliacao);
create index on selecao.processo_modelo_avaliacao (id_modelo_avaliacao);

create table selecao.oferta_curso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	--id_edital bigint not null,
	id_unidade bigint not null,
	id_modalidade bigint not null,
	id_curso bigint not null,
	id_turno bigint not null,
	fg_ativo boolean not null,	
	primary key (id, id_processo, id_modo_ingresso),
	--foreign key (id_edital, id_processo) references selecao.processo_edital (id, id_processo),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_modo_ingresso) references selecao.modo_ingresso (id),
	--Aqui precisa de integracao
	--foreign key (id_unidade) references gpa.unidade (id),
	foreign key (id_modalidade) references selecao.modalidade (id),
	foreign key (id_curso) references selecao.curso (id),
	foreign key (id_turno) references selecao.turno (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_modo_ingresso, id_unidade, id_modalidade, id_curso, id_turno),
	unique (id) --unique ID
);

create index on selecao.oferta_curso (dh_alteracao);
create index on selecao.oferta_curso (id_sessao_alt);

create index on selecao.oferta_curso (id_modo_ingresso);
--create index on selecao.oferta_curso (id_edital);
create index on selecao.oferta_curso (id_unidade);
create index on selecao.oferta_curso (id_modalidade);
create index on selecao.oferta_curso (id_curso);
create index on selecao.oferta_curso (id_turno);
create index on selecao.oferta_curso (fg_ativo);


-- Todos os cursos precisar ter um registro aqui
create table selecao.oferta_curso_fase
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	-----------------------------------------------------------------------------------
	nr_resultado bigint,
	dh_processamento timestamp with time zone,
	id_sessao_prc bigint,
	primary key (id, id_processo, id_modo_ingresso, id_fase), -- Nao precisa ser chave composta pois esse id herdado já é unico
	foreign key (id, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_fase) references selecao.fase (id),
	foreign key (id_sessao_prc) references comum.sessao (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.oferta_curso_fase (dh_alteracao);
create index on selecao.oferta_curso_fase (id_sessao_alt);

create index on selecao.oferta_curso_fase (id_processo);
create index on selecao.oferta_curso_fase (id_modo_ingresso);
create index on selecao.oferta_curso_fase (id_fase);
create index on selecao.oferta_curso_fase (nr_resultado);
create index on selecao.oferta_curso_fase (id_sessao_prc);

/*
create table selecao.oferta_curso_processamento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_oferta_curso bigint not null,
	id_fase bigint not null,
	dh_processamento timestamp with time zone,
	id_sessao_prc bigint,
	primary key (id), -- Nao precisa ser chave composta pois esse id herdado já é unico
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id, id_processo, id_modo_ingresso, id_fase),
	foreign key (id_sessao_prc) references comum.sessao (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_oferta_curso, id_processo, id_modo_ingresso, id_fase)
);

create index on selecao.oferta_curso_processamento (dh_alteracao);
create index on selecao.oferta_curso_processamento (id_sessao_alt);

create index on selecao.oferta_curso_processamento (id_processo);
create index on selecao.oferta_curso_processamento (id_oferta_curso);
create index on selecao.oferta_curso_processamento (id_modo_ingresso);
create index on selecao.oferta_curso_processamento (id_fase);

create index on selecao.oferta_curso_processamento (dh_processamento);
create index on selecao.oferta_curso_processamento (id_sessao_prc);
*/

create table selecao.sorteio
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_oferta_curso bigint not null,
	id_fase bigint not null,
	dh_agendamento timestamp with time zone,
	nr_semente double precision,
	primary key (id), -- Nao precisa ser chave composta pois esse id herdado já é unico
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id, id_processo, id_modo_ingresso, id_fase),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (id_modo_ingresso = 3),
	unique (id_oferta_curso, id_processo, id_modo_ingresso, id_fase)
);

create index on selecao.sorteio (dh_alteracao);
create index on selecao.sorteio (id_sessao_alt);

create index on selecao.sorteio (id_processo);
create index on selecao.sorteio (id_modo_ingresso);
create index on selecao.sorteio (id_oferta_curso);
create index on selecao.sorteio (id_fase);
create index on selecao.sorteio (dh_agendamento);


create table selecao.sorteio_realizado 
(
    dh_alteracao timestamp with time zone not null,
    id bigint not null,
    nr_semente double precision not null,
    nm_sistema_operacional text not null,
    nm_banco_dados text not null,
    primary key (id),
	foreign key (id) references selecao.sorteio (id)
);

/*
create table selecao.blockchain
(
	dh_alteracao timestamp with time zone not null,
    id bigserial not null,
	--------------------------------
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_oferta_curso bigint not null,
	id_fase bigint not null,
	--------------------------------
	js_resultado jsonb not null,
	vr_transaction_hash varchar(66) not null, -- hash da transação na blockchain polygon
	vr_pacote_sha256_hash varchar(64) not null, -- hash sha-256 do json do sorteio
	lk_explorador varchar(255) not null, -- url do explorador da blockchain
    primary key (id),
	foreign key (id_processo, id_modo_ingresso, id_oferta_curso, id_fase) references selecao.oferta_curso_fase (id_processo, id_modo_ingresso, id, id_fase),
	unique (vr_pacote_sha256_hash)
);

-- Adiciona comentários como objetos de banco para cada coluna
COMMENT ON COLUMN selecao.blockchain.vr_transaction_hash IS 'Hash da transação na blockchain Polygon (formato: 0x + 64 caracteres hexadecimais). Usado para recuperar o pacote Base64 do JSON via PolygonScan ou web3. NOT NULL, pois cada sorteio deve ter uma transação válida.';
COMMENT ON COLUMN selecao.blockchain.vr_pacote_sha256_hash IS 'Hash SHA-256 do JSON do sorteio (64 caracteres hexadecimais). Usado para validar a integridade do JSON recuperado da blockchain. UNIQUE para evitar duplicatas de conteúdo. NOT NULL, pois é essencial para verificação.';
COMMENT ON COLUMN selecao.blockchain.lk_explorador IS 'URL do explorador da blockchain (ex.: https://mumbai.polygonscan.com/tx/<txHash>). Permite acesso público à transação para auditoria e recuperação do JSON. VARCHAR(255) suporta URLs longas. NOT NULL para transparência.';
*/

create table selecao.sorteio_operador
(
	dh_alteracao timestamp with time zone not null,
	id bigserial not null,
	id_sorteio bigint not null,
	nr_cpf utl.dm_cpf not null,
	primary key (id),
	foreign key (id_sorteio) references selecao.sorteio (id),
	unique (id_sorteio, nr_cpf)
);

create index on selecao.sorteio_operador (dh_alteracao);
create index on selecao.sorteio_operador (id_sorteio);
create index on selecao.sorteio_operador (nr_cpf);

/*
create table selecao.sorteio_operador
(
	dh_alteracao timestamp with time zone not null,
	id bigserial not null,
	id_sorteio bigint not null,
	nr_cpf character varying(11) not null,
	primary key (id),
	foreign key (id_sorteio) references selecao.sorteio (id),
	unique (id_sorteio, nr_cpf)
);

create index on selecao.sorteio_operador (dh_alteracao);
create index on selecao.sorteio_operador (id_sorteio);
create index on selecao.sorteio_operador (nr_cpf);
*/

create table selecao.materia
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_materia character varying not null,
	cd_materia character varying not null,
	ds_materia character varying,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_materia),
	unique (cd_materia),
	check (cd_materia ~ '^[A-Z]{2}[A-Z0-9]{1,2}$')
);

create index on selecao.materia (dh_alteracao);
create index on selecao.materia (id_sessao_alt);

create table selecao.atividade
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_atividade character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_atividade)
);

create index on selecao.atividade (dh_alteracao);
create index on selecao.atividade (id_sessao_alt);

create table selecao.processo_cronograma
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_atividade bigint not null,
	dh_inicio timestamp with time zone,
	dh_fim timestamp with time zone,
	primary key (id, id_processo),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_atividade) references selecao.atividade (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check
	(
		not (dh_inicio is null and dh_fim is null) and 
		coalesce(dh_inicio, dh_fim - '1 day'::interval) < coalesce(dh_fim, dh_inicio + '1 day'::interval)
	)
);

create index on selecao.processo_cronograma (dh_alteracao);
create index on selecao.processo_cronograma (id_sessao_alt);

create index on selecao.processo_cronograma (id_processo);
create index on selecao.processo_cronograma (id_atividade);

create table selecao.chamada
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_chamada character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_chamada)
);

create index on selecao.chamada (dh_alteracao);
create index on selecao.chamada (id_sessao_alt);

create table selecao.processo_cronograma_chamada
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	id_chamada bigint not null,
	primary key (id, id_processo),
	foreign key (id, id_processo) references selecao.processo_cronograma (id, id_processo),
	foreign key (id_chamada) references selecao.chamada (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_chamada)
);

create index on selecao.processo_cronograma_chamada (dh_alteracao);
create index on selecao.processo_cronograma_chamada (id_sessao_alt);
create index on selecao.processo_cronograma_chamada (id_processo);
create index on selecao.processo_cronograma_chamada (id_chamada);

create table selecao.oferta_curso_sistema_cotas
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	id_processo bigint not null,
	id_modo_ingresso bigint not null,
	id_sistema_cotas bigint not null,
	primary key (id, id_sistema_cotas),
	foreign key (id, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_sistema_cotas) references selecao.sistema_cotas (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id)
);

create index on selecao.oferta_curso_sistema_cotas (dh_alteracao);
create index on selecao.oferta_curso_sistema_cotas (id_sessao_alt);
create index on selecao.oferta_curso_sistema_cotas (id_sistema_cotas);

create table selecao.oferta_curso_cota
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	nr_lote bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_sistema_cotas bigint not null,
	id_cota bigint not null,
	nr_vagas bigint not null,
	primary key (id),
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_sistema_cotas, id_cota) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_oferta_curso, id_sistema_cotas) references selecao.oferta_curso_sistema_cotas (id, id_sistema_cotas),  --impede que grave um sistema de cotas errado
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nr_lote, id_oferta_curso, id_cota),
	check (nr_vagas >= 0),
	check (nr_lote >= 1)
);

create index on selecao.oferta_curso_cota (dh_alteracao);
create index on selecao.oferta_curso_cota (id_sessao_alt);

create index on selecao.oferta_curso_cota (id_processo);
create index on selecao.oferta_curso_cota (nr_lote);
create index on selecao.oferta_curso_cota (id_oferta_curso);
create index on selecao.oferta_curso_cota (id_modo_ingresso);
create index on selecao.oferta_curso_cota (id_sistema_cotas);
create index on selecao.oferta_curso_cota (id_cota);

create table selecao.migracao_vagas
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	dh_migracao timestamp with time zone not null,
	id_oferta_curso_ori bigint not null,
	id_modo_ingresso_ori bigint not null,
	id_oferta_curso_des bigint not null,
	id_modo_ingresso_des bigint not null,	
	primary key (id),
	foreign key (id_oferta_curso_ori, id_processo, id_modo_ingresso_ori) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_oferta_curso_des, id_processo, id_modo_ingresso_des) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (id_oferta_curso_ori <> id_oferta_curso_des)
);

create index on selecao.migracao_vagas (dh_alteracao);
create index on selecao.migracao_vagas (id_sessao_alt);

create index on selecao.migracao_vagas (id_processo);
create index on selecao.migracao_vagas (dh_migracao);
create index on selecao.migracao_vagas (id_oferta_curso_ori);
create index on selecao.migracao_vagas (id_modo_ingresso_ori);
create index on selecao.migracao_vagas (id_oferta_curso_des);
create index on selecao.migracao_vagas (id_modo_ingresso_des);

create table selecao.migracao_vagas_cota
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_migracao_vagas bigint not null,
	id_sistema_cotas bigint not null,
	id_cota bigint not null,
	nr_vagas bigint not null,
	primary key (id),
	foreign key (id_migracao_vagas) references selecao.migracao_vagas (id),
	foreign key (id_sistema_cotas, id_cota) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_migracao_vagas, id_cota, nr_vagas), -- Nao precisa incluir todas as colunas da chave primaria
	check (nr_vagas >= 0)
);

create index on selecao.migracao_vagas_cota (dh_alteracao);
create index on selecao.migracao_vagas_cota (id_sessao_alt);

create index on selecao.migracao_vagas_cota (id_migracao_vagas);
create index on selecao.migracao_vagas_cota (id_sistema_cotas);
create index on selecao.migracao_vagas_cota (id_cota);

create table selecao.oferta_curso_peso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_materia bigint not null,
	vr_peso numeric not null,
	primary key (id),
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_materia) references selecao.materia (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_oferta_curso, id_materia), -- Nao precisa incluir todas as colunas da chave primaria,
	check (vr_peso > 0)
);

create index on selecao.oferta_curso_peso (id_processo, id_oferta_curso, id_modo_ingresso, id_materia);
create index on selecao.oferta_curso_peso (dh_alteracao);
create index on selecao.oferta_curso_peso (id_sessao_alt);

create index on selecao.oferta_curso_peso (id_processo);
create index on selecao.oferta_curso_peso (id_oferta_curso);
create index on selecao.oferta_curso_peso (id_modo_ingresso);
create index on selecao.oferta_curso_peso (id_materia);

create table selecao.oferta_curso_opcao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_opcao_ingresso bigint not null,
	vr_cobranca numeric not null,
	primary key (id),
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_modo_ingresso, id_opcao_ingresso) references selecao.modo_ingresso_opcao (id_modo_ingresso, id_opcao_ingresso),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_oferta_curso, id_opcao_ingresso),	-- Nao precisa incluir todas as colunas da chave primaria
	check (vr_cobranca >= 0)
);

create index on selecao.oferta_curso_opcao (dh_alteracao);
create index on selecao.oferta_curso_opcao (id_sessao_alt);

create index on selecao.oferta_curso_opcao (id_processo);
create index on selecao.oferta_curso_opcao (id_oferta_curso);
create index on selecao.oferta_curso_opcao (id_modo_ingresso);
create index on selecao.oferta_curso_opcao (id_opcao_ingresso);

-- delete from selecao.inscricao_cancelamento;
-- delete from selecao.inscricao_boleto;
-- delete from selecao.inscricao_curso;
-- delete from selecao.inscricao_enem;
-- delete from selecao.inscricao_prova;
-- delete from selecao.inscricao

create table selecao.prova
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_prova character varying not null,
	id_modo_gravacao_notas bigint not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);


create index on selecao.prova (dh_alteracao);
create index on selecao.prova (id_sessao_alt);

create index on selecao.prova (id_modo_gravacao_notas);


create table selecao.inscricao_status
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_inscricao_status character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_inscricao_status)
);

create index on selecao.inscricao_status (dh_alteracao);
create index on selecao.inscricao_status (id_sessao_alt);

create index on selecao.inscricao_status (nm_inscricao_status);


create table selecao.inscricao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_candidato bigint not null,
	dh_inscricao timestamp with time zone not null,
	nr_inscricao bigint not null,
	fg_ativo boolean not null,
	fg_isento boolean not null,
	fg_pago boolean not null,
	id_inscricao_status bigint generated always as 
	(
		case
		when not fg_ativo then 0 -- Cancelado
		when (fg_ativo and not fg_isento and not fg_pago) then 1 -- Não Homologado
		when fg_ativo and (fg_isento or fg_pago) then 2 -- Homologado
		end
	) stored,
	id_opcao_ingresso bigint not null, -- Para auxiliar na conferencia
	id_prova_le bigint,
	primary key (id, id_processo),
	foreign key (id_processo) references selecao.processo (id),
	--Aqui precisa de integracao
	--foreign key (id_candidato) references selecao.candidato (id),
	foreign key (id_inscricao_status) references selecao.inscricao_status (id),
	foreign key (id_opcao_ingresso) references selecao.opcao_ingresso (id),
	foreign key (id_prova_le) references selecao.prova (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, nr_inscricao)
);
--partition by list (id, id_processo);

create index on selecao.inscricao (dh_alteracao);
create index on selecao.inscricao (id_sessao_alt);

create index on selecao.inscricao (id_processo);
create index on selecao.inscricao (id_candidato);
create index on selecao.inscricao (dh_inscricao);
create index on selecao.inscricao (nr_inscricao);
create index on selecao.inscricao (id_opcao_ingresso);
create index on selecao.inscricao (fg_ativo);
create index on selecao.inscricao (fg_isento);
create index on selecao.inscricao (fg_pago);
create index on selecao.inscricao (id_inscricao_status);
create index on selecao.inscricao (id_prova_le);
create index on selecao.inscricao (id_opcao_ingresso);
create index on selecao.inscricao (id_prova_le);


create table selecao.sorteio_item
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_sorteio bigint not null,
	id_inscricao bigint not null,
	nm_candidato character varying not null,
	id_sistema_cotas bigint not null,
	id_cota_inscricao bigint not null,
	id_cota_processamento bigint not null,
	fg_ativo boolean not null,
	sq_aleatoria double precision,
	primary key (id),
	foreign key (id_sorteio) references selecao.sorteio (id),
	foreign key (id_sistema_cotas, id_cota_inscricao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_processamento) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_sorteio, id_inscricao)
);

create index on selecao.sorteio_item (dh_alteracao);
create index on selecao.sorteio_item (id_sessao_alt);

create index on selecao.sorteio_item (id_sorteio);
create index on selecao.sorteio_item (id_inscricao);
create index on selecao.sorteio_item (nm_candidato);
create index on selecao.sorteio_item (id_sistema_cotas);
create index on selecao.sorteio_item (id_cota_inscricao);
create index on selecao.sorteio_item (id_cota_processamento);
create index on selecao.sorteio_item (fg_ativo);
create index on selecao.sorteio_item (sq_aleatoria);

create table selecao.lancamento_bancario_comando
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
	id_banco bigint not null,
    nm_comando text not null,
    ar_comando character varying[] not null,
    primary key (id),
	foreign key (id_banco) references selecao.banco (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_comando)
);

create index on selecao.lancamento_bancario_comando (dh_alteracao);
create index on selecao.lancamento_bancario_comando (id_sessao_alt);
create index on selecao.lancamento_bancario_comando (id_banco);

create table selecao.lancamento_bancario
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
    id bigserial not null,
    dt_referencia date not null,
	id_banco bigint not null,
    nr_sequencial_registro bigint not null,
    nr_controle bigint not null,
    cd_nosso_numero text not null,
    cd_natureza_recebimento text not null,
    nr_comando text not null,
    dt_liquidacao date not null,
    vr_titulo numeric not null,
    cd_banco_recebedor text not null,
    dt_credito date,
    vr_tarifa numeric not null,
    vr_recebido numeric not null,
    vr_lancamento numeric not null,
    primary key (id),
	foreign key (id_banco) references selecao.banco (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
    unique (dt_referencia, nr_sequencial_registro)
);
--partition by range (dt_referencia, nr_sequencial_registro, id);

create index on selecao.lancamento_bancario (dh_alteracao);
create index on selecao.lancamento_bancario (id_sessao_alt);

create index on selecao.lancamento_bancario (id_banco);
create index on selecao.lancamento_bancario (dt_referencia);
create index on selecao.lancamento_bancario (nr_sequencial_registro);
create index on selecao.lancamento_bancario (nr_controle);
create index on selecao.lancamento_bancario (cd_nosso_numero);
create index on selecao.lancamento_bancario (cd_natureza_recebimento);
create index on selecao.lancamento_bancario (nr_comando);
create index on selecao.lancamento_bancario (dt_liquidacao);
create index on selecao.lancamento_bancario (cd_banco_recebedor);
create index on selecao.lancamento_bancario (dt_credito);


create table selecao.inscricao_boleto
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	dh_geracao timestamp with time zone,
	id_lancamento_bancario_reg bigint,
	id_lancamento_bancario_pag bigint,
	primary key (id), -- heranca
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo),
	foreign key (id_sessao_alt) references comum.sessao (id),
	foreign key (id_lancamento_bancario_reg) references selecao.lancamento_bancario (id),
	foreign key (id_lancamento_bancario_pag) references selecao.lancamento_bancario (id)
);

create index on selecao.inscricao_boleto (dh_alteracao);
create index on selecao.inscricao_boleto (id_sessao_alt);

create index on selecao.inscricao_boleto (id_processo);
create index on selecao.inscricao_boleto (dh_geracao);
create index on selecao.inscricao_boleto (id_lancamento_bancario_reg);
create index on selecao.inscricao_boleto (id_lancamento_bancario_pag);
--create index on selecao.inscricao_boleto (id_lancamento_bancario_bai);

create table selecao.inscricao_enem
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	nr_ano bigint not null,
	nr_inscricao character varying,
	nm_candidato character varying,
	primary key (id),
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.inscricao_enem (dh_alteracao);
create index on selecao.inscricao_enem (id_sessao_alt);

create index on selecao.inscricao_enem (id_processo);
create index on selecao.inscricao_enem (nr_ano);
create index on selecao.inscricao_enem (nr_inscricao);
create index on selecao.inscricao_enem (nm_candidato);

create table selecao.inscricao_cancelamento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	dh_cancelamento timestamp with time zone not null,
	primary key (id),
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.inscricao_cancelamento (dh_alteracao);
create index on selecao.inscricao_cancelamento (id_sessao_alt);

create index on selecao.inscricao_cancelamento (id_processo);
create index on selecao.inscricao_cancelamento (dh_cancelamento);


create table selecao.isencao_status
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_isencao_status character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_isencao_status)
);

create index on selecao.isencao_status (dh_alteracao);
create index on selecao.isencao_status (id_sessao_alt);

create index on selecao.isencao_status (nm_isencao_status);

create table selecao.processo_isencao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	nr_cpf_candidato utl.dm_cpf not null,
	nm_candidato character varying not null,
	--ed_email utl.dm_email,
	--nr_ddd_celular utl.dm_fone_ddd,
	--nr_fone_celular utl.dm_fone_celular,
	dh_pedido timestamp with time zone not null,
	nr_protocolo character varying not null,
	dh_avaliacao timestamp with time zone not null,
	id_isencao_status bigint not null,
	primary key (id),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_isencao_status) references selecao.isencao_status (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, nr_cpf_candidato),
	unique (id_processo, nr_protocolo)
);

create index on selecao.processo_isencao (dh_alteracao);
create index on selecao.processo_isencao (id_sessao_alt);

create index on selecao.processo_isencao (id_processo);
create index on selecao.processo_isencao (nm_candidato);
create index on selecao.processo_isencao (dh_pedido);
create index on selecao.processo_isencao (dh_avaliacao);
create index on selecao.processo_isencao (id_isencao_status);


create table selecao.banca_hetident_status
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_banca_hetident_status character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_banca_hetident_status)
);

create index on selecao.banca_hetident_status (dh_alteracao);
create index on selecao.banca_hetident_status (id_sessao_alt);

create index on selecao.banca_hetident_status (nm_banca_hetident_status);

/*
create table selecao.inscricao_banca_hetident
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null, --@@@@@@@ heranca
	id_processo bigint not null,
	id_banca_hetident_status bigint not null,
	primary key (id),
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo),
	foreign key (id_banca_hetident_status) references selecao.banca_hetident_status (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.inscricao_banca_hetident (dh_alteracao);
create index on selecao.inscricao_banca_hetident (id_sessao_alt);

create index on selecao.inscricao_banca_hetident (id_processo);
create index on selecao.inscricao_banca_hetident (id_banca_hetident_status);
*/

create table selecao.banca_hetident
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	nr_cpf utl.dm_cpf not null,
	id_banca_hetident_status bigint not null,
	primary key (id),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_banca_hetident_status) references selecao.banca_hetident_status (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, nr_cpf)
);

create index on selecao.banca_hetident (dh_alteracao);
create index on selecao.banca_hetident (id_sessao_alt);

create index on selecao.banca_hetident (id_processo);
create index on selecao.banca_hetident (nr_cpf);
create index on selecao.banca_hetident (id_banca_hetident_status);

create table selecao.inscricao_curso
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_inscricao bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_sistema_cotas bigint not null,
	id_cota_inscricao bigint not null,
	primary key (id_processo, id_inscricao, id_oferta_curso, id_modo_ingresso),
	foreign key (id_inscricao, id_processo) references selecao.inscricao (id, id_processo),
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso) references selecao.oferta_curso (id, id_processo, id_modo_ingresso),
	foreign key (id_oferta_curso, id_sistema_cotas) references selecao.oferta_curso_sistema_cotas (id, id_sistema_cotas),
	foreign key (id_sistema_cotas, id_cota_inscricao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_oferta_curso, id_inscricao, id_sistema_cotas, id_cota_inscricao)
);
--partition by list (id_processo);

create index on selecao.inscricao_curso (dh_alteracao);
create index on selecao.inscricao_curso (id_sessao_alt);

create index on selecao.inscricao_curso (id); --@@@@@
create index on selecao.inscricao_curso (id_processo);
create index on selecao.inscricao_curso (id_inscricao);
create index on selecao.inscricao_curso (id_oferta_curso);
create index on selecao.inscricao_curso (id_modo_ingresso);
create index on selecao.inscricao_curso (id_sistema_cotas);
create index on selecao.inscricao_curso (id_cota_inscricao);

/*
create table selecao.local_prova
(
	id bigserial not null,
	--dh_inclusao timestamp with time zone not null default current_timestamp,
	--dh_alteracao timestamp with time zone not null default current_timestamp,
	nm_local_prova character varying not null,
	vr_capacidade bigint not null,
	vr_coord_geo point,
	id_pessoa_juridica bigint,
	primary key (id),
	foreign key (id_pessoa_juridica) references cup.pessoa_juridica (id)
);

create table selecao.local_prova_sala
(
	id bigserial not null,
	--dh_inclusao timestamp with time zone not null default current_timestamp,
	--dh_alteracao timestamp with time zone not null default current_timestamp,
	id_local_prova bigint not null,
	nm_sala character varying not null,
	vr_capacidade bigint not null,
	vr_desenho_geo polygon,
	primary key (id),
	foreign key (id_local_prova) references selecao.local_prova (id)
);
*/


create table selecao.fonte_informacao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
    nm_fonte_informacao character varying not null,
    primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_fonte_informacao)
);

create index on selecao.fonte_informacao (dh_alteracao);
create index on selecao.fonte_informacao (id_sessao_alt);

create table selecao.modo_gravacao_notas
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	modo_gravacao_notas character varying not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (modo_gravacao_notas)
);

create index on selecao.modo_gravacao_notas (dh_alteracao);
create index on selecao.modo_gravacao_notas (id_sessao_alt);

create table selecao.prova_item
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_prova bigint not null,
	id_materia bigint not null,
	id_materia_pai bigint null,
	od_apresentacao bigint not null, -- Algumas provas nao tem posicao como o ENEM, por isso eh necessario a ordem
	vr_inicial bigint,
	nr_questoes bigint,
	vr_final bigint generated always as (vr_inicial + nr_questoes - 1) stored,
	primary key (id_prova, id_materia),
	foreign key (id_prova) references selecao.prova (id),
	foreign key (id_materia) references selecao.materia (id),
	foreign key (id_prova, id_materia_pai) references selecao.prova_item (id_prova, id_materia),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (od_apresentacao > 0),
	check (vr_inicial > 0),
	check (nr_questoes > 0),
	check (id <> coalesce(id_materia_pai, 0)), -- @impede que o filho seja pai dele mesmo
	check 
	(
		(vr_inicial is not null and nr_questoes is not null) or 
		(vr_inicial is null and nr_questoes is null)
	),
	unique (id_prova, od_apresentacao)
);

create index on selecao.prova_item (dh_alteracao);
create index on selecao.prova_item (id_sessao_alt);

create index on selecao.prova_item (id); --@@@@@
create index on selecao.prova_item (id_prova);
create index on selecao.prova_item (id_materia);
create index on selecao.prova_item (id_materia_pai);
create index on selecao.prova_item (od_apresentacao);
create unique index on selecao.prova_item (id_prova, id_materia, coalesce(id_materia_pai, 0));

create table selecao.modelo_avaliacao_item
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_modelo_avaliacao bigint not null,
	nr_prova bigint not null,
	id_prova bigint not null,
	primary key (id_modelo_avaliacao, nr_prova, id_prova),
	foreign key (id_modelo_avaliacao) references selecao.modelo_avaliacao (id),
	foreign key (id_prova) references selecao.prova (id),
	foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.modelo_avaliacao_item (dh_alteracao);
create index on selecao.modelo_avaliacao_item (id_sessao_alt);

create index on selecao.modelo_avaliacao_item (id); --@@@@@
create index on selecao.modelo_avaliacao_item (id_modelo_avaliacao);
create index on selecao.modelo_avaliacao_item (nr_prova);
create index on selecao.modelo_avaliacao_item (id_prova);

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

create table selecao.oferta_curso_modelo_avaliacao
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	id_modelo_avaliacao bigint not null,
	primary key (id),
	--primary key (id_processo, id_oferta_curso, id_modo_ingresso, id_modelo_avaliacao, id_fase),
	foreign key (id_oferta_curso, id_processo, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id, id_processo, id_modo_ingresso, id_fase),
	foreign key (id_modelo_avaliacao) references selecao.modelo_avaliacao (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (id_modo_ingresso not in (0)), -- Precisa liberar o modo de ingresso 3 pois alguns cursos exigem prova prática
	unique (id_oferta_curso, id_modelo_avaliacao, id_fase),
	unique(id)
);

create index on selecao.oferta_curso_modelo_avaliacao (dh_alteracao);
create index on selecao.oferta_curso_modelo_avaliacao (id_sessao_alt);

create index on selecao.oferta_curso_modelo_avaliacao (id_processo);
create index on selecao.oferta_curso_modelo_avaliacao (id_oferta_curso);
create index on selecao.oferta_curso_modelo_avaliacao (id_modo_ingresso);
create index on selecao.oferta_curso_modelo_avaliacao (id_fase);
create index on selecao.oferta_curso_modelo_avaliacao (id_modelo_avaliacao);

create table selecao.processo_gabarito
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_fase bigint not null,
	id_modalidade bigint not null, -- Precisa incluir a modalidade para diferenciar o gabarito do Integrado e Subsequente
	id_prova bigint not null,
	------------------------------------------
	vr_gabarito character varying,
	primary key (id),
	foreign key (id_processo) references selecao.processo (id),
	foreign key (id_fase) references selecao.fase (id),
	foreign key (id_modalidade) references selecao.modalidade (id),
	foreign key (id_prova) references selecao.prova (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_processo, id_fase, id_modalidade, id_prova),
	check (vr_gabarito ~ '^([ABCDEX ]+)$')
);

create index on selecao.processo_gabarito (dh_alteracao);
create index on selecao.processo_gabarito (id_sessao_alt);

create index on selecao.processo_gabarito (id_processo);
create index on selecao.processo_gabarito (id_fase);
create index on selecao.processo_gabarito (id_modalidade);
create index on selecao.processo_gabarito (id_prova);

/*
Armazena todas as provas que os candidatos precisam realizar considerando inclusive opcoes provas com escolha personalizada (inscricao_resposta)
Fundamental que toda inscricao tenha inscricao_prova
*/
create table selecao.inscricao_prova
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_inscricao bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	id_prova bigint not null,
	------------------------------------------
	primary key (id),
	foreign key (id_processo, id_inscricao, id_oferta_curso, id_modo_ingresso) references selecao.inscricao_curso (id_processo, id_inscricao, id_oferta_curso, id_modo_ingresso),
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id_processo, id, id_modo_ingresso, id_fase),
	foreign key (id_prova) references selecao.prova (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_inscricao, id_oferta_curso, id_fase, id_prova),
	check (id_modo_ingresso not in (0)) -- Precisa liberar o modo de ingresso 3 pois alguns cursos exigem prova prática
);
--partition by list (id_processo);

create index on selecao.inscricao_prova (dh_alteracao);
create index on selecao.inscricao_prova (id_sessao_alt);

create index on selecao.inscricao_prova (id_processo);
create index on selecao.inscricao_prova (id_inscricao);
create index on selecao.inscricao_prova (id_oferta_curso);
create index on selecao.inscricao_prova (id_modo_ingresso);
create index on selecao.inscricao_prova (id_fase);
create index on selecao.inscricao_prova (id_prova);

create table selecao.inscricao_prova_respostas
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	fg_presenca boolean not null,
	vr_respostas character varying,
	primary key (id),
	foreign key (id) references selecao.inscricao_prova (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (fg_presenca or (not fg_presenca and vr_respostas is null)),
	check (vr_respostas ~ '^([ABCDEM ]+)$') --Fica muito lento
);

create index on selecao.inscricao_prova_respostas (dh_alteracao);
create index on selecao.inscricao_prova_respostas (id_sessao_alt);

create index on selecao.inscricao_prova_respostas (fg_presenca);
create index on selecao.inscricao_prova_respostas (vr_respostas);

/*
Não quis vincular a inscricao prova para não ficar dependente
Esta tabela reflete os registros da memória de cálculo. Não é obrigatório.
Processos antigos não possui registro.
*/

create table selecao.inscricao_nota
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	------------------------------------------
	id_processo bigint not null,
	id_inscricao bigint not null,
	------------------------------------------
	id_fase bigint not null,
	id_prova bigint not null,
	id_materia bigint not null,
	------------------------------------------
	vr_nota numeric not null,
	vr_peso numeric not null,
	vr_nota_final numeric not null,
	vr_respostas character varying,
	primary key (id),
	foreign key (id_processo, id_inscricao) references selecao.inscricao (id_processo, id),
	foreign key (id_fase) references selecao.fase (id),
	foreign key (id_prova, id_materia) references selecao.prova_item (id_prova, id_materia),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (id_inscricao, id_fase, id_prova, id_materia),
	check (vr_nota >= 0),
	check (vr_peso > 0),
	check (vr_nota_final >= 0),
	check (vr_respostas ~ '^([ABCDEM ]+)$'),
	unique (id)
);
--partition by list (id_processo);

create index on selecao.inscricao_nota (dh_alteracao);
create index on selecao.inscricao_nota (id_sessao_alt);

create index on selecao.inscricao_nota (id_processo);
create index on selecao.inscricao_nota (id_inscricao);
create index on selecao.inscricao_nota (id_fase);
create index on selecao.inscricao_nota (id_prova);
create index on selecao.inscricao_nota (id_materia);

create index on selecao.inscricao_prova_respostas (vr_respostas) where vr_respostas ~ '^([ABCDEM ]+)$';



/*
drop table selecao.inscricao_detalhamento cascade;
create table selecao.inscricao_detalhamento
(
	id bigint not null,
	id_processo bigint not null,
	---------------------------------------------------------
	rc_pessoa cup.pessoa,
	rc_pessoa_social cup.pessoa_social,
	rc_pessoa_fisica cup.pessoa_fisica,
	rc_pessoa_filiacao cup.pessoa_filiacao,
	rc_pessoa_rg cup.pessoa_rg,
	rc_pessoa_rne cup.pessoa_rne,
	---------------------------------------------------------
	rc_pessoa_fone_celular_1 cup.pessoa_fone_celular,
	rc_pessoa_fone_fixo_1 cup.pessoa_fone_fixo,
	rc_pessoa_email_1 cup.pessoa_email,
	rc_pessoa_endereco_1 cup.pessoa_endereco,
	rc_pessoa_socioeconomico cup.pessoa_socioeconomico,
	---------------------------------------------------------
	ar_pessoa_condicao_especial cup.pessoa_condicao_especial[],
	ar_pessoa_atendimento_especial cup.pessoa_atendimento_especial[],
	---------------------------------------------------------	
	nm_oficial bigint generated always as (coalesce(rc_pessoa_social.nm_socia, rc_pessoa.nm_pessoa)) stored,
	nr_idade bigint generated always as (age(current_date, rc_pessoa_fisica.dt_nascimento)) stored,
	primary key (id),
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo)
);

create index on selecao.inscricao_detalhamento (id_processo);
*/


/* 
Uma tabela que armazena os principais dados que possa ser usados no metabase
Foco nos atributos que podem sofrer alterações ao longo do tempo
*/

--drop table if exists selecao.inscricao_detalhamento cascade;
create table selecao.inscricao_detalhamento
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	id_processo bigint not null,
	dh_atualizacao timestamp with time zone not null,
	---------------------------------------------------------
	nm_civil character varying not null,
	nm_social character varying,
	nm_candidato character varying generated always as (coalesce(nm_social, nm_civil)) stored,
	dt_nascimento date not null,
	---------------------------------------------------------
	nr_cpf utl.dm_cpf not null,
	nr_rg character varying not null,
	---------------------------------------------------------
	ed_email utl.dm_email,
	nr_ddd_celular utl.dm_fone_ddd,
	nr_fone_celular utl.dm_fone_celular,
	---------------------------------------------------------
	id_raca bigint,
	id_genero bigint,
	id_estado_civil bigint,
	id_nacionalidade bigint,
	id_naturalidade bigint,
	id_lateralidade bigint,
	---------------------------------------------------------
	nr_cep utl.dm_cep,
	ds_logradouro character varying,
	nr_residencia character varying,
	ds_complemento character varying,
	nm_bairro character varying,
	id_cidade bigint,
	vr_coord_endereco point,
	---------------------------------------------------------
	vr_renda_familiar numeric,
	qt_membros_familia bigint,
	---------------------------------------------------------
	ar_condicao_especial bigint[], --cup.pessoa_condicao_especial[],
	---------------------------------------------------------
	ar_atendimento_especial bigint[], --cup.pessoa_atendimento_especial[],
	---------------------------------------------------------
	primary key (id),
	foreign key (id, id_processo) references selecao.inscricao (id, id_processo)
	
	--Aqui precisa de integracao
	--foreign key (id_raca) references cup.raca (id),
	--foreign key (id_genero) references cup.genero (id),
	--foreign key (id_estado_civil) references cup.estado_civil (id),
	--foreign key (id_nacionalidade) references cup.pais (id),
	--foreign key (id_naturalidade) references cup.cidade (id),
	--foreign key (id_lateralidade) references cup.lateralidade (id),
	--foreign key (id_cidade) references cup.cidade (id),
	--foreign key (id_sessao_alt) references comum.sessao (id)
);

create index on selecao.inscricao_detalhamento (dh_alteracao);
create index on selecao.inscricao_detalhamento (id_sessao_alt);

create index on selecao.inscricao_detalhamento (id_processo);
create index on selecao.inscricao_detalhamento (dh_atualizacao);
create index on selecao.inscricao_detalhamento (nm_civil);
create index on selecao.inscricao_detalhamento (nm_social);
create index on selecao.inscricao_detalhamento (nm_candidato);
create index on selecao.inscricao_detalhamento (dt_nascimento);

create index on selecao.inscricao_detalhamento (nr_cpf);
create index on selecao.inscricao_detalhamento (nr_rg);

create index on selecao.inscricao_detalhamento (ed_email);
create index on selecao.inscricao_detalhamento (nr_ddd_celular);
create index on selecao.inscricao_detalhamento (nr_fone_celular);

create index on selecao.inscricao_detalhamento (id_raca);
create index on selecao.inscricao_detalhamento (id_genero);
create index on selecao.inscricao_detalhamento (id_estado_civil);
create index on selecao.inscricao_detalhamento (id_nacionalidade);
create index on selecao.inscricao_detalhamento (id_naturalidade);
create index on selecao.inscricao_detalhamento (id_lateralidade);

create index on selecao.inscricao_detalhamento (nr_cep);
create index on selecao.inscricao_detalhamento (id_cidade);

create index on selecao.inscricao_detalhamento (vr_renda_familiar);
create index on selecao.inscricao_detalhamento (qt_membros_familia);


create table selecao.resultado_categoria
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_resultado_categoria character varying not null,
	od_apresentacao bigint not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	unique (nm_resultado_categoria)
);

create index on selecao.resultado_categoria (dh_alteracao);
create index on selecao.resultado_categoria (id_sessao_alt);


create table selecao.resultado_status
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_resultado_status character varying not null,
	id_resultado_categoria bigint not null,
	od_apresentacao bigint not null,
	primary key (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	foreign key (id_resultado_categoria) references selecao.resultado_categoria (id),
	unique (nm_resultado_status)
);

create index on selecao.resultado_status (dh_alteracao);
create index on selecao.resultado_status (id_sessao_alt);
create index on selecao.resultado_status (id_resultado_categoria);

/*
Foi montado esse modelo de resultado considerando a necessidade de incluir corretamente a oferta de curso fase
e a opcionalidade de incluir a inscricao se vier do formulario do processo seletivo
se vier de um arquivo de importacao json do sorteio, não precisa conter esse dado
*/

--drop table selecao.resultado_mc cascade;
--drop table selecao.resultado cascade;

--drop table selecao.resultado cascade;
--drop table selecao.resultado_mc cascade;

create table selecao.mc
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	id_inscricao bigint not null,
	ar_nota selecao.tp_nota[] not null,
	vr_nota_final numeric not null,
	-----------------------------------------------------------------------------------
	primary key (id, id_oferta_curso, id_inscricao, id_fase), -- Nao precisa de unique
	foreign key (id_sessao_alt) references comum.sessao (id),
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id_processo, id, id_modo_ingresso, id_fase), -- nao pode ser vinculado com modelo de avaliacao pois sorteio nao tem avaliacao
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao) references selecao.inscricao_curso (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao),
	check (id_modo_ingresso <> 3) -- Impede que se grave memoria de calculo de sorteio
);

create index on selecao.mc (id_processo);
create index on selecao.mc (id_modo_ingresso);
create index on selecao.mc (id_fase);

/*

Precisei abortar essa abordagem pois como vou armazenar as sequencias aleatorias de sorteios avulsos
se a memoria de calculo exige id_inscricao?

create table selecao.mc
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_processo bigint not null,
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	id_inscricao bigint not null,
	-----------------------------------------------------------------------------------
	primary key (id, id_oferta_curso, id_inscricao), -- Nao precisa de unique
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id_processo, id, id_modo_ingresso, id_fase), -- nao pode ser vinculado com modelo de avaliacao pois sorteio nao tem avaliacao
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao) references selecao.inscricao_curso (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao)
);

create index on selecao.mc (dh_alteracao);
create index on selecao.mc (id_sessao_alt);
create index on selecao.mc (id_processo);
create index on selecao.mc (id_oferta_curso);
create index on selecao.mc (id_modo_ingresso);
create index on selecao.mc (id_fase);
create index on selecao.mc (id_inscricao);

create table selecao.mc_nota
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	id_oferta_curso bigint not null,
	id_inscricao bigint not null,
	ar_nota selecao.tp_nota[] not null,
	vr_nota_final numeric not null,
	primary key (id),
	foreign key (id, id_oferta_curso, id_inscricao) references selecao.mc (id, id_oferta_curso, id_inscricao)
);

create index on selecao.mc_nota (dh_alteracao);
create index on selecao.mc_nota (id_sessao_alt);
create index on selecao.mc_nota (id_oferta_curso);
create index on selecao.mc_nota (vr_nota_final);

create table selecao.mc_sorteio
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	id_oferta_curso bigint not null,
	id_inscricao bigint not null,
	sq_aleatoria double precision not null,
	primary key (id),
	foreign key (id, id_oferta_curso, id_inscricao) references selecao.mc (id, id_oferta_curso, id_inscricao)
);

create index on selecao.mc_sorteio (dh_alteracao);
create index on selecao.mc_sorteio (id_sessao_alt);
create index on selecao.mc_sorteio (id_oferta_curso);
create index on selecao.mc_sorteio (sq_aleatoria);
*/

create table selecao.resultado
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	id_chamada bigint not null,
	--nr_resultado bigint,
	-----------------------------------------------------------------------------------
	id_processo bigint not null,	
	id_oferta_curso bigint not null,
	id_modo_ingresso bigint not null,
	id_fase bigint not null,
	-----------------------------------------------------------------------------------
	id_inscricao bigint not null,
	-----------------------------------------------------------------------------------
	id_sistema_cotas bigint not null,
	id_cota_inscricao bigint not null,
	id_cota_processamento bigint not null,
	od_cota_processamento bigint,
	od_cota_universal bigint not null,
	fg_classificado boolean not null,
	-----------------------------------------------------------------------------------
	id_cota_aprovacao bigint,
	id_cota_origem bigint,
	id_resultado_status bigint,
	id_mc bigint,
	-----------------------------------------------------------------------------------
	primary key (id, id_chamada),	
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_fase) references selecao.oferta_curso_fase (id_processo, id, id_modo_ingresso, id_fase), -- nao pode ser vinculado com modelo de avaliacao pois sorteio nao tem avaliacao
	foreign key (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao) references selecao.inscricao_curso (id_processo, id_oferta_curso, id_modo_ingresso, id_inscricao),
	--foreign key (id_processo, id_inscricao) references selecao.inscricao (id_processo, id), --nao precisa mais incluir se considerarmos que nao sera mais armazenado o resultado avulso aqui
	foreign key (id_chamada) references selecao.chamada (id),
	-----------------------------------------------------------------------------------------------------------------------
	foreign key (id_sistema_cotas, id_cota_inscricao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_processamento) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_aprovacao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_origem) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	-----------------------------------------------------------------------------------------------------------------------	
	foreign key (id_resultado_status) references selecao.resultado_status (id),
	foreign key (id_oferta_curso, id_inscricao, id_sistema_cotas, id_cota_inscricao) references selecao.inscricao_curso (id_oferta_curso, id_inscricao, id_sistema_cotas, id_cota_inscricao),
	foreign key (id_mc, id_oferta_curso, id_inscricao, id_fase) references selecao.mc (id, id_oferta_curso, id_inscricao, id_fase), -- Esse hack impede que seja enviado qualquer id_mc no registro
	foreign key (id_sessao_alt) references comum.sessao (id),
	-----------------------------------------------------------------------------------------------------------------------
	unique (id_chamada, id_oferta_curso, id_fase, id_inscricao),
	check
	(
		(fg_classificado and id_resultado_status <> 12) or  -- Nenhum classificado pode ser reprovado
		(not fg_classificado and id_resultado_status = 12)  -- Todo não classificado dever ser reprovado
	),
	check 
	(
		(id_cota_aprovacao is null and id_cota_origem is null) or -- Cota de aprovacao e origem deve ser preenchido
		(id_cota_aprovacao is not null and id_cota_origem is not null) -- Cota de aprovacao e origem não deve ser preenchido
	),
	/*
	ERROR:  new row for relation "resultado" violates check constraint "resultado_check2"
	DETAIL:  Failing row contains (2025-01-29 17:04:22.428024-03, 1, 1, 1, 749, 42, 2641, 1, 1, 271691, 1, 1, 1, 178, 178, t, null, null, 7).
	SQL state: 23514
	*/
	check 
	(
		case 
		when id_chamada = 1 then -- Primeira Chamada
		
			case					
			when id_resultado_status = 6 -- Aprovado em Vaga Universal
			then (id_cota_aprovacao = 1 and id_cota_origem is not null)
			
			when id_resultado_status = 7 -- Aprovado em Vaga Universal (Cotista)
			then (id_cota_processamento <> 1 and id_cota_aprovacao = 1 and id_cota_origem is not null)
			
			when id_resultado_status = 8 -- Aprovado em Reserva de Vagas (Cotista)
			then (id_cota_processamento <> 1 and id_cota_aprovacao <> 1 and id_cota_origem is not null)
			
			when id_resultado_status in (9, 10, 11, 12) -- Suplente, Reclassificado, Desclassificado ou Reprovado
			then true
			
			else false
			end
		
		else  -- Chamada Pública
			
			case						
			when id_resultado_status = 6 -- Aprovado em Vaga Universal
			then (id_cota_aprovacao = 1 and id_cota_origem is not null)
			
			when id_resultado_status = 7 -- Aprovado em Vaga Universal (Cotista)
			then (id_cota_processamento <> 1 and id_cota_aprovacao = 1 and id_cota_origem is not null)
			
			when id_resultado_status = 8 -- Aprovado em Reserva de Vagas (Cotista)
			then (id_cota_processamento <> 1 and id_cota_aprovacao <> 1 and id_cota_origem is not null)
			
			when id_resultado_status in (1, 2, 3, 4, 5, 9, 10, 11, 12) -- Demais Status
			then true
			
			else false
			end
		end
	),
	unique (id)
);


create index on selecao.resultado (dh_alteracao);
create index on selecao.resultado (id_sessao_alt);
create index on selecao.resultado (id_chamada);
--create index on selecao.resultado (nr_resultado);
create index on selecao.resultado (id_processo);
create index on selecao.resultado (id_oferta_curso);
create index on selecao.resultado (id_modo_ingresso);
create index on selecao.resultado (id_fase);
create index on selecao.resultado (id_inscricao);
create index on selecao.resultado (id_sistema_cotas);
create index on selecao.resultado (id_cota_inscricao);
create index on selecao.resultado (id_cota_processamento);
create index on selecao.resultado (od_cota_processamento);
create index on selecao.resultado (od_cota_universal);
create index on selecao.resultado (id_cota_aprovacao);
create index on selecao.resultado (id_cota_origem);
create index on selecao.resultado (id_resultado_status);
create index on selecao.resultado (id_mc);

create table selecao.sorteio_resultado
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	-----------------------------------------------------------------------------------
	--id_processo bigint not null,	
	--id_oferta_curso bigint not null,
	--id_modo_ingresso bigint not null,
	-----------------------------------------------------------------------------------
	id_sorteio bigint not null, 
	id_inscricao bigint not null,
	-----------------------------------------------------------------------------------
	id_sistema_cotas bigint not null,
	id_cota_inscricao bigint not null,
	id_cota_processamento bigint not null,
	od_cota_processamento bigint,
	od_cota_universal bigint not null,
	fg_classificado boolean not null,
	-----------------------------------------------------------------------------------
	id_cota_aprovacao bigint,
	id_cota_origem bigint,
	id_resultado_status bigint,
	-----------------------------------------------------------------------------------
	primary key (id),	
	--foreign key (id_processo, id_oferta_curso, id_modo_ingresso) references selecao.oferta_curso (id_processo, id, id_modo_ingresso), -- nao pode ser vinculado com modelo de avaliacao pois sorteio nao tem avaliacao
	-----------------------------------------------------------------------------------------------------------------------
	foreign key (id_sistema_cotas, id_cota_inscricao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_processamento) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_aprovacao) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sistema_cotas, id_cota_origem) references selecao.sistema_cotas_item (id_sistema_cotas, id_cota),
	foreign key (id_sorteio, id_inscricao) references selecao.sorteio_item (id_sorteio, id_inscricao),
	-----------------------------------------------------------------------------------------------------------------------	
	foreign key (id_resultado_status) references selecao.resultado_status (id),
	foreign key (id_sessao_alt) references comum.sessao (id),
	-----------------------------------------------------------------------------------------------------------------------
	unique (id_sorteio, id_inscricao),
	check 
	(
		(fg_classificado and id_resultado_status <> 12) or  -- Nenhum classificado pode ser reprovado
		(not fg_classificado and id_resultado_status = 12)  -- Todo não classificado dever ser reprovado
	),
	check 
	(
		(id_cota_aprovacao is null and id_cota_origem is null) or -- Cota de aprovacao e origem deve ser preenchido
		(id_cota_aprovacao is not null and id_cota_origem is not null) -- Cota de aprovacao e origem não deve ser preenchido
	),
	check
	(
		case					
		when id_resultado_status = 6 -- Aprovado em Vaga Universal
		then (id_cota_aprovacao = 1 and id_cota_origem is not null)
		
		when id_resultado_status = 7 -- Aprovado em Vaga Universal (Cotista)
		then (id_cota_processamento <> 1 and id_cota_aprovacao = 1 and id_cota_origem is not null)
		
		when id_resultado_status = 8 -- Aprovado em Reserva de Vagas (Cotista)
		then (id_cota_processamento <> 1 and id_cota_aprovacao <> 1 and id_cota_origem is not null)
		
		when id_resultado_status in (9, 10, 11, 12) -- Suplente, Reclassificado, Desclassificado ou Reprovado
		then true
		
		else false
		end
	)
);


create index on selecao.sorteio_resultado (dh_alteracao);
create index on selecao.sorteio_resultado (id_sessao_alt);
--create index on selecao.sorteio_resultado (id_processo);
--create index on selecao.sorteio_resultado (id_oferta_curso);
--create index on selecao.sorteio_resultado (id_modo_ingresso);
--create index on selecao.sorteio_resultado (id_inscricao);
--create index on selecao.sorteio_resultado (nm_candidato);
create index on selecao.sorteio_resultado (id_sorteio);
create index on selecao.sorteio_resultado (id_inscricao);
create index on selecao.sorteio_resultado (id_sistema_cotas);
create index on selecao.sorteio_resultado (id_cota_inscricao);
create index on selecao.sorteio_resultado (id_cota_processamento);
create index on selecao.sorteio_resultado (od_cota_processamento);
create index on selecao.sorteio_resultado (od_cota_universal);
create index on selecao.sorteio_resultado (id_cota_aprovacao);
create index on selecao.sorteio_resultado (id_cota_origem);
create index on selecao.sorteio_resultado (id_resultado_status);



/* É uma tabela que serve de log das notas. Cada fase pode ter um conjunto de notas diferentes */
/*
create table selecao.resultado_mc
(
	-----------------------------------------------------------------------------------
	dh_alteracao timestamp with time zone not null,
	id_sessao_alt bigint not null,
	-----------------------------------------------------------------------------------
	id bigint not null,
	id_chamada bigint not null,
	--dt_nascimento date not null,
	--nr_cpf utl.dm_cpf not null,
	--vr_renda_familiar numeric, -- registros antigos nao tinham renda familiar
	ar_nota selecao.tp_nota[],
	vr_nota_final numeric not null,	
	primary key (id),
	foreign key (id, id_chamada) references selecao.resultado (id, id_chamada),
	foreign key (id_sessao_alt) references comum.sessao (id),
	check (id_chamada = 1)
);

create index on selecao.resultado_mc (dh_alteracao);
create index on selecao.resultado_mc (id_sessao_alt);

create index on selecao.resultado_mc (id);
create index on selecao.resultado_mc (id_chamada);
--create index on selecao.resultado_mc (nr_cpf);
*/


