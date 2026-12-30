drop function if exists utlinterno.fc_obtem_script_exclusao_rotina
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
);

create function utlinterno.fc_obtem_script_exclusao_rotina
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
	select 
	nm_esquema,
	nm_funcao,
	format
	(
		'drop function if exists %I.%I(%s) cascade;',
		nm_esquema,
		nm_funcao,
		coalesce(df_parametros_ent, '')
	)
	from 
	utlinterno.fc_obtem_funcao(p_ar_esquema, p_ar_funcao);
	
$$ language sql;

comment on function utlinterno.fc_obtem_script_exclusao_rotina
(
	in p_ar_esquema name[],
	in p_ar_funcao name[]
)
is 'Esta função gera o script de exclusão (DROP FUNCTION) de todas as funções dos esquemas informados, conforme retorno da função utlinterno.fc_obtem_funcao.';

/*
select *
from
utlinterno.fc_obtem_script_exclusao_rotina
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	null
) q1 (c1);
*/
