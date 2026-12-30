drop function if exists utlinterno.fc_obtem_visao
(
	in p_ar_esquema name[],
	in p_ar_visao name[]
);

create or replace function utlinterno.fc_obtem_visao
(
	in p_ar_esquema name[],
	in p_ar_visao name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying,
	id_visao oid,
	nm_visao character varying,
	df_codigo text
)
as
$$
	
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname::varchar as nm_esquema,
	cls.oid as id_tabela,
	cls.relname::varchar as nm_tabela,
	format('create or replace view %s.%s as %s', nsp.nspname,
												 cls.relname,
												 pg_get_viewdef(nsp.nspname||'.'||cls.relname)) as cd_fonte
	from
	pg_class cls
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	cls.relkind = 'v' and
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_visao is null or nsp.nspname||'.'||cls.relname in (select q1.c1 from unnest(p_ar_visao) as q1 (c1)));

$$ language sql;

comment on function utlinterno.fc_obtem_visao
(
	in p_ar_esquema name[],
	in p_ar_visao name[]
)
is 'Esta função tem por objetivo obter dados de uma ou mais tabelas.';

/*
select *
from
utlinterno.fc_obtem_visao
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['psi.vw_inscricao', 'psi.vw_inscricao_pagamento']
);
*/