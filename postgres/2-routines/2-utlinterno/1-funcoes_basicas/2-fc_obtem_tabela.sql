drop function if exists utlinterno.fc_obtem_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_tabela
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
	nm_tabela character varying
)
as
$$
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema, -- coluna oculta
	nsp.nspname::varchar as nm_esquema,
	cls.oid as id_tabela,
	cls.relname::varchar as nm_tabela
	from
	pg_class cls
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	cls.relkind = 'r' and
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_tabela is null or (nsp.nspname||'.'||cls.relname) in (select q1.c1 from unnest(p_ar_tabela) as q1 (c1)));

$$ language sql;

comment on function utlinterno.fc_obtem_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter os dados de uma ou mais tabelas.';

/*
select * 
from 
utlinterno.fc_obtem_tabela
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['autenticador', 'psi.inscricao']
);
*/