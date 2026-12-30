drop function if exists utlinterno.fc_obtem_ref_script_alteracao_sequencia
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
);

create function utlinterno.fc_obtem_ref_script_alteracao_sequencia
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select *		
		from
		utlinterno.fc_obtem_script_alteracao_sequencia
		(
			p_ar_esquema, 
			p_ar_tabela,
			p_vr_sequencia
		)
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_alteracao_sequencia
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_vr_sequencia bigint
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_gravar_dados_tabela.';

/*
select *
from
utlinterno.fc_obtem_ref_script_alteracao_sequencia
(
	'c1',
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca'],
	10
) q1 (c1);
fetch all in "c1";
--close "c1";
*/

