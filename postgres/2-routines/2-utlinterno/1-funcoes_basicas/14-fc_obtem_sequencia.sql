drop function if exists utlinterno.fc_obtem_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_usuario oid,
	nm_usuario varchar,
	id_esquema oid,
	nm_esquema varchar,
	id_tabela oid,
	nm_tabela varchar,
	id_coluna int,
	nm_coluna varchar,
	expressao_default text,
	nm_sequencia text
)
as
$$
	select
	nsp.nspowner as id_usuario,
	usu.usename as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname as nm_esquema,
	tbl.oid as id_tabela,
	tbl.relname as nm_tabela,
	att.attnum as id_coluna,
	att.attname as nm_coluna,
	pg_get_expr(def.adbin, def.adrelid) as expressao_default,
	-- Extraindo o nome da sequência da expressão nextval('sequencia'::regclass)
	regexp_replace(pg_get_expr(def.adbin, def.adrelid), '^nextval\(''(.*)''::regclass\)$', '\1') as nm_sequencia
	from
	pg_class tbl
	join pg_namespace nsp on nsp.oid = tbl.relnamespace
	join pg_user usu on usu.usesysid = nsp.nspowner
	join pg_attribute att on att.attrelid = tbl.oid and att.attnum > 0 and not att.attisdropped
	join pg_attrdef def on def.adrelid = tbl.oid and def.adnum = att.attnum
	where
	pg_get_expr(def.adbin, def.adrelid) like 'nextval(%'
	and (p_ar_esquema is null or nsp.nspname in (select * from unnest(p_ar_esquema)))
	and (p_ar_tabela is null or nsp.nspname||'.'||tbl.relname in (select * from unnest(p_ar_tabela)))
	order by
	nsp.nspname, tbl.relname, att.attnum;
	
$$ language sql;

comment on function utlinterno.fc_obtem_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_sequencia
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['psi.inscricao']
) q1 (c1);
*/
