drop function if exists utlinterno.fc_obtem_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_ar_esquema name[]
);

create function utlinterno.fc_obtem_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_ar_esquema name[]
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$

	select 
	nm_esquema,
	nm_tabela,
	format
	(
		'create index idx_%I_%I on %I.%I (%I);',
		nm_tabela,
		nm_coluna,
		nm_esquema,
		nm_tabela,
		nm_coluna
	) as in_ddl
	from 
	utlinterno.fc_obtem_coluna_nao_pk_e_nao_fk(p_ar_esquema)

$$ language sql;

comment on function utlinterno.fc_obtem_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_ar_esquema name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi']
) q1 (c1);
*/
