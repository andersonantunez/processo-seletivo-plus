drop function if exists utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
);

create function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select *
		from
		utlinterno.fc_obtem_script_auditoria_dados_tabela
		(
			p_nm_esquema,
			p_nm_tabela,
			p_ar_coluna,
			p_nm_esquema_grv,
			p_nm_esqtab_ref
		)
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_auditoria_dados_tabela.';

/*
select *
from
utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	'c1',
	array['cup'],
	null,	
	array['nr_cpf_cnpj', 'nm_pessoa'],
	'adt',
	'alteracao'
) q1 (c1);
fetch all in "c1";
--close "c1";


select *
from 
utlinterno.fc_executa_script_via_cursor
(
	(
		select *
		from
		utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
		(
			'c1',
			null,
			array
			[
				'adm.usuario',
				'adm.log_dml',
				'adm.pessoa',
				'adm.pessoa_juridica',
				'sso.edital', 
				'sso.edital_aprovado',
				'sso.edital_usuario',
				'sso.edital_unidade', 
				'sso.edital_vaga',
				'sso.edital_vaga_mi',
				'sso.sorteio_realizado',
				'sso.edital_candidato',
				---------------------------
				'sff.adm_usuario',
				'sff.adm_pessoa',
				'sff.adm_pessoa_juridica',
				'sff.sso_edital',
				'sff.sso_edital_aprovado',
				'sff.sso_edital_usuario',
				'sff.sso_edital_unidade', 
				'sff.sso_edital_vaga',
				'sff.sso_edital_vaga_mi',
				'sff.sso_sorteio_realizado',
				'sff.sso_edital_candidato'		
			]
		) q1 (c1)
	)
);
*/


drop function if exists utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esquema_ref name,
	in p_nm_tabela_ref name
);

create function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esquema_ref name,
	in p_nm_tabela_ref name
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select *
		from
		utlinterno.fc_obtem_script_auditoria_dados_tabela
		(
			p_nm_esquema,
			p_nm_tabela,
			p_ar_coluna,
			p_nm_esquema_grv,
			p_nm_esquema_ref,
			p_nm_tabela_ref
		)
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esquema_ref name,
	in p_nm_tabela_ref name
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_auditoria_dados_tabela.';


/*
select *
from
utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	'c1',
	array['cup'],
	null,	
	array['nr_cpf_cnpj', 'nm_pessoa'],
	'adt',
	'log',
	'alteracao'
) q1 (c1);
fetch all in "c1";
--close "c1";
*/