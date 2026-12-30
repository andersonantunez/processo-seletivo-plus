drop function if exists utlinterno.fc_obtem_script_exclusao_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create function utlinterno.fc_obtem_script_exclusao_tabela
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
		'drop table if exists %I.%I cascade;',
		nm_esquema,
		nm_tabela
	) as in_ddl
	from 
	utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela);
	
$$ language sql;

comment on function utlinterno.fc_obtem_script_exclusao_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função gera o script de exclusão (DROP TABLE) de todas as tabelas dos esquemas informados, conforme retorno da função utlinterno.fc_obtem_tabela.';

/*
select *
from
utlinterno.fc_obtem_script_exclusao_tabela
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	null
) q1 (c1);
*/
