drop function if exists utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
);

create function utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select * 
		from
		utlinterno.fc_obtem_script_criacao_tabela_log
		(
			p_ar_esquema,
			p_ar_tabela,
			p_nm_esquema_grv,
			p_nm_esqtab_ref,
			p_id_coluna_pk_ref,
			p_id_coluna_fk_ref
		)		
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name,
	in p_id_coluna_pk_ref name,
	in p_id_coluna_fk_ref name
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_criacao_tabela_';

/*
select * 
from
utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	'c1',
	array['cup', 'psi', 'gpa'],
	null,
	'adt',
	'alteracao',
	'id',
	'id_alteracao'
) q1 (c1);
fetch all in "c1";
--close "c1";
*/