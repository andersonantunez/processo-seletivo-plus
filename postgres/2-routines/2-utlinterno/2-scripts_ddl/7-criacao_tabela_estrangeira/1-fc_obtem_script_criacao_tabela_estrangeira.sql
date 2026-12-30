drop function if exists utlinterno.fc_obtem_script_criacao_tabela_estrangeira
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create function utlinterno.fc_obtem_script_criacao_tabela_estrangeira
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
	select 
	nm_esquema,
	nm_tabela,
	format
	(
		'create foreign table psi.ft_%s ' || chr(10) ||
		'(' || chr(10) ||
		'%s' || chr(10) ||
		') ' || chr(10) ||
		'server db_processo_seletivo options (schema_name ''%s'', table_name ''%s'');',
		nm_tabela, 
		(
			select array_to_string(array_agg(chr(9)||q1.nm_coluna||' '||q1.nm_tipo_dados), ', '||chr(10))
			from
			utlinterno.fc_obtem_coluna(p_ar_esquema, p_ar_tabela) as q1
		),
		nm_esquema, 
		nm_tabela
	) as in_ddl
	from 
	utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela);

$$ language sql;


comment on function utlinterno.fc_obtem_script_criacao_tabela_estrangeira
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_script_criacao_tabela_estrangeira
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	null
) q1 (c1);
*/
