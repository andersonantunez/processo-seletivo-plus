
create table comum.conexao_banco
(
	-----------------------------------------------------------------------------------
    dh_alteracao timestamp with time zone not null,
	-----------------------------------------------------------------------------------
	id bigserial not null,
	nm_conexao character varying not null,
	nm_servidor character varying not null,
	nr_porta character varying not null,
	nm_usuario character varying not null,
	vr_senha character varying not null,
	primary key (id)
);

create index on comum.conexao_banco (dh_alteracao);


create table comum.autenticador
(
	id bigserial not null,
	nm_autenticador character varying not null,
	primary key (id),
	unique (nm_autenticador)
);

create table comum.sessao
(
	id bigserial not null,
	dh_login timestamp with time zone,
	dh_logout timestamp with time zone,
	id_usuario bigint not null, -- É possivel identificar o CPF e o Login do Banco
	ip_banco cidr,
	nm_cliente character varying, -- dispositivo que foi utilizado
	id_autenticador bigint, -- opcional visto que pode não estar logado
	primary key (id),
	foreign key (id_autenticador) references comum.autenticador (id)
	--foreign key (id_usuario) references gpa.usuario (id) -- Esta no final da chamada do script install_tables !!!!!!!!!!!!!!!!!!!!!!!!!!!!!
);

create index on comum.sessao (dh_login);
create index on comum.sessao (dh_logout);
create index on comum.sessao (id_usuario);
create index on comum.sessao (ip_banco);
create index on comum.sessao (nm_cliente);
create index on comum.sessao (id_autenticador);

create table comum.evento
(
	id bigserial not null,
	nm_evento character varying not null,
	primary key (id),
	unique (nm_evento)
);

create table comum.alteracao
(
	id bigserial not null,
	dh_evento timestamp without time zone not null,
	id_evento bigint not null,
	id_tabela oid not null, -- regclass? Não porque a tabela pode ser renomeada
	vr_chave bigint not null,
	ip_maquina cidr not null,
	nr_porta bigint not null,
	primary key (id), --@pk
	foreign key (id_evento) references comum.evento (id)
);

create index on comum.alteracao (id_tabela);
create index on comum.alteracao (dh_evento);
create index on comum.alteracao (id_evento);
create index on comum.alteracao (vr_chave);
create index on comum.alteracao (ip_maquina);
create index on comum.alteracao (nr_porta);


insert into comum.evento values (default, 'INSERT');
insert into comum.evento values (default, 'UPDATE');
insert into comum.evento values (default, 'DELETE');
