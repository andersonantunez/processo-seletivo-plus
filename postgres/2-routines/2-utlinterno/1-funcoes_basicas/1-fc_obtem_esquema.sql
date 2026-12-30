drop function if exists utlinterno.fc_obtem_esquema
(
	in p_ar_esquema name[]
);

create or replace function utlinterno.fc_obtem_esquema
(
	in p_ar_esquema name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying
)
as
$$
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname::varchar as nm_esquema
	from
	pg_catapg_namespace nsp
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	nsp.nspname !~ '(information_schema)|(public)|(pg_)|(_)' and
	nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))
	order by
	nsp.nspname;

$$ language sql;

comment on function utlinterno.fc_obtem_esquema
(
	in p_ar_usuario name[]
)
is 'Esta função tem por objetivo obter os dados de um ou mais esquemas.';

/*
select * 
from 
utlinterno.fc_obtem_esquema
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi']
);
*/


