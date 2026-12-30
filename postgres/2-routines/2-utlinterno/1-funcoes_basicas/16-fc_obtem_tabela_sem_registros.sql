drop function if exists utlinterno.fc_obtem_tabela_qt_registros
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_tabela_qt_registros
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
	qt_registros bigint
)
as
$$
	with q1 as
	(
		select 
		q1.*,
		(utl.fc_obtem_qtde_max_registros(q1.nm_esquema, q1.nm_tabela)).qt_registros
		from
		utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela) q1
	)
	select *
	from q1
	order by
	nm_tabela;
	
$$ language sql;

comment on function utlinterno.fc_obtem_tabela_qt_registros
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_tabela_qt_registros
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['inscricao']
) q1 (c1);
*/


/*
do $$
declare
    
	r record;
    v_sql text;
    v_count bigint;
	
begin
    
	for r in
	(
		select 
		n.nspname as nm_esquema,
		c.relname as nm_tabela
		from 
		pg_class c
		join pg_namespace n on n.oid = c.relnamespace
		where 
		c.relkind = 'r'
		and n.nspname = 'sso'
    )
	loop
        v_sql := format('SELECT count(*) FROM %I.%I', r.nm_esquema, r.nm_tabela);
        execute v_sql into v_count;
        raise notice '%.% => % registros', r.nm_esquema, r.nm_tabela, v_count;
    end loop;
	
end $$;
*/