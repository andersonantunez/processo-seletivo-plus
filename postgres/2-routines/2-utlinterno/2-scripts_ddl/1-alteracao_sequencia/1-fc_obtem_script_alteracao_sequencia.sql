drop function if exists utlinterno.fc_obtem_script_alteracao_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
);

create function utlinterno.fc_obtem_script_alteracao_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$

	select 
	nm_esquema,
	nm_tabela,
	format
	(
		'alter sequence %I restart with %s;',
		nm_sequencia,
		p_vr_sequencia
	) as in_ddl
	from 
	utlinterno.fc_obtem_sequencia(p_ar_esquema, p_ar_tabela)
	where 
	nm_sequencia is not null;

$$ language sql;


comment on function utlinterno.fc_obtem_script_alteracao_sequencia
(
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_script_alteracao_sequencia
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['psi.inscricao'],
	10
) q1 (c1);
*/
