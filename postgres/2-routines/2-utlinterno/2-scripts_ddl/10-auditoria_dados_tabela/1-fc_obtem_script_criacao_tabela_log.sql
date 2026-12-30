drop function if exists utlinterno.fc_obtem_script_criacao_tabela_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
);

create or replace function utlinterno.fc_obtem_script_criacao_tabela_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
	select
	q1.nm_esquema,
	q1.nm_tabela,
	format
	(
		'create table if not exists %3$I.%1$I_%2$I'||chr(10)|| -- prefixo log_
		'('||chr(10)||
		'	id bigserial not null,' ||chr(10)||
		'	%6$I bigint not null, '||chr(10)||
		'	od_coluna integer not null,	'||chr(10)||
		'	nm_coluna name not null, '||chr(10)||
		'	vr_coluna text not null, '||chr(10)||		
		'	primary key (id),'||chr(10)||
		'	foreign key (%6$I) references %4$s (%5$I)'||chr(10)||
		');',
		q1.nm_esquema,
		q1.nm_tabela,
		p_nm_esquema_grv,
		p_nm_esqtab_ref,
		p_id_coluna_pk_ref,
		p_id_coluna_fk_ref
	) as in_ddl
	from
	utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela) as q1;
	
$$
language sql;

comment on function utlinterno.fc_obtem_script_criacao_tabela_log
(
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
)
is 'Esta função tem por objetivo gerar o script de criação de tabela de log de uma ou mais tabelas.';

/*
select * 
from
utlinterno.fc_obtem_script_criacao_tabela_log
(
	array['cup', 'psi'],
	array['pessoa'],
	'adt',
	'alteracao',
	'id',
	'id_alteracao'
);
*/
