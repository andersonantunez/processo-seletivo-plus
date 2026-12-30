drop function if exists utlinterno.fc_obtem_restricao
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_restricao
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
	id_restricao oid,
	nm_restricao character varying,
	tp_restricao character varying,
	fg_adiavel boolean,
	fg_adiavel_por_padrao boolean,
	fg_validado boolean,
	ao_atualizar character varying,
	ao_excluir character varying,
	tp_chave_estrangeira character varying,
	id_tabela oid,
	ar_id_coluna smallint[],
	id_tabela_ref oid,
	ar_id_coluna_ref smallint[]
)
as
$$
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	con.connamespace as id_esquema,
	nsp.nspname::varchar as nm_esquema,
	con.oid as id_restricao,
	con.conname::varchar as nm_restricao,
	----------------------------------
	case con.contype
	when 'c' then 'CHECK'
	when 'f' then 'FOREIGN KEY'
	when 'p' then 'PRIMARY KEY'
	when 'u' then 'UNIQUE'
	when 't' then 'TRIGGER'
	when 'x' then 'EXCLUSION'
	else null
	end	as tp_restricao,
	----------------------------------
	con.condeferrable as fg_adiavel, -- Is the constraint deferrable?
	con.condeferred as fg_adiavel_por_padrao, -- Is the constraint deferred by default?
	con.convalidated as fg_validado, -- Has the constraint been validated? Currently, can only be false for foreign keys and CHECK constraints
	----------------------------------
	case con.confupdtype -- Foreign key update action code: a = no action, r = restrict, c = cascade, n = set null, d = set default
	when 'a' then 'NO ACTION'
	when 'r' then 'RESTRICT'
	when 'c' then 'CASCADE'
	when 'n' then 'SET NULL'
	when 'd' then 'SET DEFAULT'
	else null
	end as ao_atualizar,
	----------------------------------
	case con.confdeltype
	when 'a' then 'NO ACTION'
	when 'r' then 'RESTRICT'
	when 'c' then 'CASCADE'
	when 'n' then 'SET NULL'
	when 'd' then 'SET DEFAULT'
	else null
	end as ao_excluir,
	----------------------------------
	case con.confmatchtype
	when 'f' then 'FULL'
	when 'p' then 'PARTIAL'
	when 's' then 'SIMPLE'
	else null
	end as tp_chave_estrangeira, -- Foreign key match type: f = full, p = partial, s = simple
	----------------------------------
	con.conrelid as id_tabela,
	con.conkey as ar_coluna,
	con.confrelid as id_tabela_ref,
	con.confkey as ar_coluna_ref
	from
	pg_constraint con
	inner join pg_class cls on cls.oid = con.conrelid
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	nsp.nspname !~ '(information_schema)|(public)|(pg_)|(_)' and
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_tabela is null or nsp.nspname||'.'||cls.relname in (select q1.c1 from unnest(p_ar_tabela) as q1 (c1)));

$$ language sql;

comment on function utlinterno.fc_obtem_restricao
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter dados de restrições de uma ou mais tabelas. As colunas de associação da integridade permanecem num array.';

/*
select * 
from
utlinterno.fc_obtem_restricao
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['autenticador', 'psi.inscricao']
);
*/