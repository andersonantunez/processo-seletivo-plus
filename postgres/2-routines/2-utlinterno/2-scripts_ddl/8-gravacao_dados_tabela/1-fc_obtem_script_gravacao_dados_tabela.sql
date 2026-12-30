drop function if exists utlinterno.fc_obtem_script_gravacao_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_script_gravacao_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
	with q1 as
	(
		select
		tab.*,
		'id',
		(
			select string_agg(col.nm_coluna, ', ' order by col.id_coluna)
			from utlinterno.fc_obtem_coluna(p_ar_esquema, p_ar_tabela) col
			where col.id_tabela = tab.id_tabela
		) as nm_colunas,
		(
			select
			format
			(
				'p_rc_%2$s.id = nextval(pg_get_serial_sequence(''%1$s.%2$s'', ''%3$s''));%s',
				tab.nm_esquema,
				tab.nm_tabela,
				'id',
				chr(10)||repeat(chr(9), 3)
			)
			where
			not exists
			( 	-- Nao pode ser left join pq a tabela "log_dml_ultimo" tem 3 fks para o mesmo id
				select *
				from utlinterno.fc_obtem_restricao2(p_ar_esquema, p_ar_tabela) fk
				where
				fk.tp_restricao = 'FOREIGN KEY' and
				fk.nm_coluna = 'id' and
				fk.id_tabela = tab.id_tabela
			)
		) as in_ddl
		from
		utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela) tab
	)
	select
	q1.nm_esquema,
	q1.nm_tabela,
	format
	(
		'drop function if exists sff.fc_grava_dados_%1$s_%2$s;'||chr(10)||chr(10)||
		'create or replace function sff.fc_grava_dados_%1$s_%2$s'||chr(10)||
		'('||chr(10)||
		'	inout p_rc_%2$s %1$s.%2$s,'||chr(10)||
		'	in p_fg_insere boolean'||chr(10)||
		')'||chr(10)||
		'as'||chr(10)||
		'$x$'||chr(10)||
		'begin'||chr(10)||
		'	if p_fg_insere then'||chr(10)||
		'		begin'||chr(10)||
		'			%3$sinsert into %1$s.%2$s select p_rc_%2$s.*;'||chr(10)||
		'		exception'||chr(10)||
		'			when others then'||chr(10)||
		'				raise exception ''Erro ao inserir dados na tabela "%1$s.%2$s". %%'', sqlerrm;'||chr(10)||
		'		end;'||chr(10)||
		'	else'||chr(10)||
		'		begin'||chr(10)||
		'			if p_rc_%1$s.%2$s.id is null then'||chr(10)||
		'				raise exception ''Erro ao atualizar dados na tabela "%1$s.%2$s". Chave não foi preenchida.'';'||chr(10)||
		'			end if;'||chr(10)||
		'			update %1$s.%2$s'||chr(10)||
		'				set (%4$s) = row(p_rc_%2$s.*)'||chr(10)||
		'					where id = p_rc_%2$s.id;'||chr(10)||
		'		exception'||chr(10)||
		'			when others then'||chr(10)||
		'				raise exception ''Erro ao atualizar dados na tabela "%1$s.%2$s". %%'', sqlerrm;'||chr(10)||
		'		end;'||chr(10)||
		'	end if;'||chr(10)||
		'end;'||chr(10)||
		'$x$ language plpgsql;',
		q1.nm_esquema,
		q1.nm_tabela,
		q1.in_ddl,
		q1.nm_colunas
	) as df_codigo
	from q1;

$$ language sql;

comment on function utlinterno.fc_obtem_script_gravacao_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo gerar o script de gravação de dados de uma ou mais tabelas.';

/*
select * 
from 
utlinterno.fc_obtem_script_gravacao_dados_tabela
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']	
);


select *
from 
utlinterno.fc_executa_script_via_cursor
(
	(
		select *
		from
		utlinterno.fc_obtem_ref_script_gravacao_dados_tabela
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