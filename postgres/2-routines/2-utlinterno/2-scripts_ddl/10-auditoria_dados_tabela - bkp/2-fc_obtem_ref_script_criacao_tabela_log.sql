drop function if exists utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create function utlinterno.fc_obtem_ref_script_criacao_tabela_log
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
		utlinterno.fc_gera_script_criacao_tabela_log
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

comment on function utlinterno.fc_obtem_ref_script_criacao_tabela_log
(
	in p_rf_cursor refcursor,
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter o cursor da função fc_gera_script_criacao_tabela_';

/*
select *
from
utlinterno.fc_obtem_ref_script_criacao_tabela_log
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
		utlinterno.fc_obtem_ref_script_criacao_tabela_log
		(
			'c1',
			null,
			array
			[
				'adm.usuario',
				'adm.pessoa',
				'adm.pessoa_juridica',
				'sso.edital', 
				'sso.edital_aprovado',
				'sso.edital_usuario',
				'sso.edital_unidade', 
				'sso.edital_vaga',
				'sso.edital_vaga_mi',
				'sso.sorteio_realizado',
				'sso.edital_candidato'
			]
		) q1 (c1)
	)
);
*/