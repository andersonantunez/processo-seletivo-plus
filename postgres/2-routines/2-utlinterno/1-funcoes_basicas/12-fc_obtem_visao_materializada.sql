drop function if exists utlinterno.fc_obtem_visao_materializada
(
	in p_ar_esquema name[],
	in p_ar_visao name[]
);

create or replace function utlinterno.fc_obtem_visao_materializada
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
	id_visao_mat oid,
	nm_visao_mat character varying,
	ar_colunas text[]
)
as
$$

	select 
	nsp.nspowner as id_usuario,
	usu.usename as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname as nm_esquema,
	c.oid as id_visao_mat,
	c.relname as nm_visao_mat,
	array_agg(a.attname || ' ' || pg_cataformat_type(a.atttypid, a.atttypmod) order by a.attnum) as ar_colunas
	from 
	pg_matviews mat
	join pg_namespace nsp on nsp.nspname = mat.schemaname
	join pg_user usu on usu.usesysid = nsp.nspowner
	join pg_class c on c.relname = mat.matviewname and c.relnamespace = nsp.oid
	join pg_attribute a on a.attrelid = c.oid
	where 
	(p_ar_esquema is null or mat.schemaname::name = any(p_ar_esquema)) and
	(p_ar_visao is null or mat.schemaname::name||'.'||mat.matviewname::name = any(p_ar_visao)) and
	c.relkind = 'm' and
	a.attnum > 0 and
	not a.attisdropped
	group by 
	nsp.nspowner, usu.usename, nsp.oid, nsp.nspname, c.oid, c.relname
	order by 
	nsp.nspname, c.relname;
		
$$ language sql;


comment on function utlinterno.fc_obtem_visao_materializada
(
	in p_ar_esquema name[],
	in p_ar_visao name[]
)
is 'Esta função tem por objetivo obter os dados de uma ou mais tabelas.';

/*
select * 
from 
utlinterno.fc_obtem_visao_materializada
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['gbi.vm_inscricao', 'gbi.vm_anomalias']
);
*/