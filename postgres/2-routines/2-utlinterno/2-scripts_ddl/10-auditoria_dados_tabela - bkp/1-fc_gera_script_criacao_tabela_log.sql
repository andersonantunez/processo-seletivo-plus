drop function if exists utlinterno.fc_gera_script_criacao_tabela_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_gera_script_criacao_tabela_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_esquema oid,
	nm_esquema character varying,
	id_tabela oid,
	nm_tabela character varying,
	in_ddl text
)
as
$$
	select
	q1.id_esquema,
	q1.nm_esquema,
	q1.id_tabela,
	q1.nm_tabela,
	format
	(
		'create table if not exists sff.%1$s_%2$s'||chr(10)|| -- prefixo log_
		'('||chr(10)||
		'	id serial not null,' ||chr(10)||
		'	id_log_dml bigint not null, '||chr(10)||
		'	rc_objeto %1$s.%2$s,' 	||chr(10)||
		--'	rc_antigo %1$s.%2$s,' 	||chr(10)||
		--'	rc_novo %1$s.%2$s,' 	||chr(10)||
		'	primary key (id_log_dml),'		||chr(10)||
		'	foreign key (id_log_dml) references adm.log_dml (id)'||chr(10)||
		');',
		q1.nm_esquema,
		q1.nm_tabela
	) as in_ddl
	from
	utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela) as q1;
	
$$
language sql;

comment on function utlinterno.fc_gera_script_criacao_tabela_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo gerar o script de criação de tabela de log de uma ou mais tabelas.';

/*
select * 
from
utlinterno.fc_gera_script_criacao_tabela_log
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']
);
*/
