drop function if exists utlinterno.fc_obtem_indice
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_indice
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_usuario pg_namespace.nspowner%type,
	nm_usuario pg_user.usename%type,
	id_esquema pg_class.relnamespace%type,
	nm_esquema pg_namespace.nspname%type,
	id_tabela pg_index.indrelid%type,
	nm_tabela pg_class.relname%type,
	id_indice pg_index.indexrelid%type,
	nm_indice pg_class.relname%type,
	fg_chave_unica pg_index.indisunique%type,
	fg_chave_primaria pg_index.indisprimary%type,
	ar_coluna pg_index.indkey%type,
	qt_colunas pg_index.indnatts%type
)
as
$$	
	select
	nsp.nspowner as id_usuario,
	usu.usename as nm_usuario,
	cls2.relnamespace as id_esquema,
	nsp.nspname as nm_esquema,
	idx.indrelid as id_tabela,
	cls.relname as nm_tabela,
	idx.indexrelid as id_indice,
	cls2.relname as nm_indice,
	idx.indisunique as fg_chave_unica,
	idx.indisprimary as fg_chave_primaria,
	idx.indkey as ar_coluna,
	idx.indnatts as qt_colunas
	from 
	pg_index idx
	inner join pg_class cls on cls.oid = idx.indrelid -- tabela
	inner join pg_class cls2 on cls2.oid = idx.indexrelid -- indice
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_tabela is null or nsp.nspname||'.'||cls.relname in (select q1.c1 from unnest(p_ar_tabela) as q1 (c1)));
	
$$ language sql;

comment on function utlinterno.fc_obtem_indice
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter dados de índices de uma ou mais tabelas.';

/*
select *
from
utlinterno.fc_obtem_indice
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['psi.inscricao']
);
*/