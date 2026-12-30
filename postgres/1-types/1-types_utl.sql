--drop type utl.tp_parametro cascade;
create type utl.tp_parametro as
(
	nm_coluna character varying,
	vr_coluna text,
	tp_coluna character varying
);

/*
-- Nao funciona!
create type utl.tp_parametro as
(
	nm_coluna character varying,
	vr_coluna anyelement,
	tp_coluna character varying
);
*/

--drop type utl.tp_funcao_executada cascade;
create type utl.tp_funcao_executada as
(
	nr_linha integer,
	fg_erro boolean,
	cd_retorno text,
	nr_nivel integer,
	ds_mensagem text
);

--drop type utl.tp_gravacao_tabela cascade;
create type utl.tp_gravacao_tabela as
(
	nm_tabela character varying,
	id_evento integer,
	nr_linhas_afetadas integer,
	ds_mensagem text
);



--Nao funcionou visto que nao aceita integridade referencial com um atributo
--drop type utl.tp_cpf_cnpj;
--create type utl.tp_cpf_cnpj as
--(
--	id_pessoa_tipo integer,
--	nr_cpf_cnpj utl.dm_cpf_cnpj
--);

