drop function if exists utlinterno.fc_obtem_ref_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[]
);

create function utlinterno.fc_obtem_ref_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[]
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select *
		from
		utlinterno.fc_obtem_script_criacao_indice_coluna_nao_pk_e_nao_fk
		(
			p_ar_esquema
		)
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[]
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_gravar_dados_tabela.';

/*
select *
from
utlinterno.fc_obtem_ref_script_criacao_indice_coluna_nao_pk_e_nao_fk
(
	'c1',
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi']
) q1 (c1);
fetch all in "c1";
--close "c1";
*/

