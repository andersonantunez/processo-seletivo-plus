drop function if exists utlinterno.fc_obtem_tabela_estrangeira
(
    in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_tabela_estrangeira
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
    id_view oid,
    nm_view character varying
)
as
$$
	select
	nsp.nspowner as id_usuario,
	usu.usename::varchar as nm_usuario,
	nsp.oid as id_esquema,
	nsp.nspname::varchar as nm_esquema,
	cls.oid as id_view,
	cls.relname::varchar as nm_view
	from
	pg_class cls
	inner join pg_namespace nsp on nsp.oid = cls.relnamespace
	inner join pg_user usu on usu.usesysid = nsp.nspowner
	where
	cls.relkind = 'm' and -- 'm' indica materialized view
	(p_ar_esquema is null or nsp.nspname in (select q1.c1 from unnest(p_ar_esquema) as q1 (c1))) and
	(p_ar_tabela is null or (nsp.nspname||'.'||cls.relname) in (select q1.c1 from unnest(p_ar_tabela) as q1 (c1)));
	
$$ language sql;

comment on function utlinterno.fc_obtem_tabela_estrangeira
(
    in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter os dados de uma ou mais views materializadas.';

/*
-- Exemplo de uso da função:
select *
from utlinterno.fc_obtem_tabela_estrangeira
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['gbi.vm_anomalias', 'gbi.vm_inscricao_nota']	
);
*/