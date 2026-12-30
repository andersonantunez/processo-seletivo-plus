drop function if exists utlinterno.fc_obtem_coluna
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_coluna
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying,
	id_tabela oid,
	nm_tabela character varying,
	id_coluna smallint,
	nm_coluna character varying,
	id_tipo_dados oid,
	md_tipo_dados integer,
	--th_tipo_dados smallint,
	fg_obrigatorio boolean,
	nm_tipo_dados text,
	vr_padrao text
)
as
$$
	--https://www.postgresql.org/docs/current/catalog-pg-attribute.html
	--https://github.com/postgres/postgres/blob/master/src/backend/catalog/information_schema.sql
	--https://www.postgresql.org/docs/current/infoschema-routines.html
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname::varchar as nm_esquema,
	cls.oid as id_tabela,
	cls.relname::varchar as nm_tabela,
	att.attnum as id_coluna,
	att.attname::varchar as nm_coluna,
	att.atttypid as id_tipo_dados,
	substring(pg_cataformat_type(att.atttypid, att.atttypmod) from '([0-9]+)')::integer as md_tipo_dados,
	--att.atttypmod - 4 as md_tipo_dados, -- Conforme visto no chatGPT
	--col.character_maximum_length as md_tipo_dados,
	--att.attlen as th_tipo_dados,
	att.attnotnull as fg_obrigatorio,
	pg_cataformat_type(att.atttypid, att.atttypmod) as nm_tipo_dados,
	case
	when att.atthasdef = 't' 
	then pg_get_expr(atr.adbin, atr.adrelid) 
	end as vr_padrao
	from
	pg_attribute att
	inner join pg_class cls on cls.oid = att.attrelid and cls.relkind = 'r'
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	--inner join information_schema.columns col on col.table_schema = (nsp.nspname)::varchar and (ficou muito lento)
	--											 col.table_name = (cls.relname)::varchar and
	--											 col.ordinal_position = att.attnum
	left join pg_attrdef atr on atr.adrelid = cls.oid and
								atr.adnum = att.attnum
	where
	att.attnum > 0 and
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_tabela is null or nsp.nspname||'.'||cls.relname in (select q1.c1 from unnest(p_ar_tabela) as q1 (c1)));
	--'pg_catalog'::regnamespace::oid, 'information_schema'::regnamespace::oid

$$ language sql;

comment on function utlinterno.fc_obtem_coluna
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter os dados de uma ou mais colunas.';


/*
select * 
from 
utlinterno.fc_obtem_coluna
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'], -- IDs dos schemas
	array['autenticador', 'inscricao']
);
*/