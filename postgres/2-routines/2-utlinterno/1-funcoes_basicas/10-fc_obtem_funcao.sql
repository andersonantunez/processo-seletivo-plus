drop function if exists utlinterno.fc_obtem_funcao
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
);

create or replace function utlinterno.fc_obtem_funcao
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying,
	id_funcao oid,
	nm_funcao character varying,
	df_parametros_ent text,
	df_parametros_sai text,
	df_codigo text,
	ds_comentario text
)
as
$$
	
	select
	prc.proowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname::varchar as nm_esquema,
	prc.oid as id_funcao,
	prc.proname::varchar as nm_funcao,
	pg_get_function_identity_arguments(prc.oid) as df_parametros_ent,
	pg_get_function_result(prc.oid) as df_parametros_sai,
	(
		case
		when lan.lanname = 'internal'
		then prc.prosrc
		else pg_get_functiondef(prc.oid)||';'
		end 
	) as df_codigo,
	des.description as ds_comentario
	from
	pg_catapg_proc prc
	inner join pg_catapg_namespace nsp on prc.pronamespace = nsp.oid
	inner join pg_user usu on usu.usesysid = prc.proowner
	left join pg_language lan on lan.oid = prc.prolang
	left join pg_catapg_description des on des.objoid = prc.oid
	where
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_funcao is null or nsp.nspname||'.'||prc.proname in (select q1.c1 from unnest(p_ar_funcao) as q1 (c1)));

$$ language sql;

comment on function utlinterno.fc_obtem_funcao
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
)
is 'Esta função tem por objetivo obter dados de uma ou mais funções.';

/*
select *
from
utlinterno.fc_obtem_funcao
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['psi.fc_compara_respostas']
);
*/