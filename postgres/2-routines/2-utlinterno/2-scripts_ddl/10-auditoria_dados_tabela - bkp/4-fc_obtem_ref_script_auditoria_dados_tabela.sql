drop function if exists utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns refcursor as 
$$
begin    
	
	open p_rf_cursor
	for 
	(
		select
		nm_esquema,
		nm_tabela as nm_objeto,
		in_ddl
		from
		utlinterno.fc_gera_script_auditoria_dados_tabela
		(
			p_ar_esquema, 
			p_ar_tabela
		)
		order by
		id_tabela
	);
    
	return p_rf_cursor;
	
end;
$$ language plpgsql;

comment on function utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_auditoria_dados_tabela.';

/*
select *
from
utlinterno.fc_obtem_ref_script_auditoria_dados_tabela
(
	'c1',
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']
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

