drop function if exists utlinterno.fc_executa_script_via_cursor
(
	in p_rf_cursor	refcursor
);

create or replace function utlinterno.fc_executa_script_via_cursor
(
	in p_rf_cursor	refcursor
)
returns table 
(
	rt_funcao_executada utl.tp_funcao_executada,
	rt_gravacao_tabela utl.tp_gravacao_tabela
)
as
$$
declare

	v_rc_generico_n1 record;
	v_fg_erro boolean;
	v_nr_linha integer default 0;
	v_nr_linhas_afetadas integer default 0;
	--v_nm_funcao text;

begin
	
	get diagnostics v_nr_linhas_afetadas = row_count;
	
	fetch p_rf_cursor into v_rc_generico_n1;
	
	if not found then
		rt_funcao_executada := (v_nr_linha, false, '00000', 1, 'Nenhuma linha retornada', null);
		return next;
		return;
	end if;
	
	move first from p_rf_cursor;
		
	loop
			
		begin
			
			execute format('%s', v_rc_generico_n1.df_codigo);
			v_nr_linha := v_nr_linha + 1;
			rt_funcao_executada := (v_nr_linha, false, '00000', 1, 'Script executado com sucesso');			
			rt_gravacao_tabela := (v_rc_generico_n1.nm_objeto, 0, v_nr_linhas_afetadas, null);
			return next;
			
		exception
			when others then
				v_nr_linha := v_nr_linha + 1;
				rt_funcao_executada := (v_nr_linha, true, sqlstate, 1, sqlerrm, null);
				return next;
		end;
		
		fetch p_rf_cursor into v_rc_generico_n1;
		exit when not found;
		
	end loop;
		
	close p_rf_cursor;	
	
	if v_fg_erro then
		raise exception transaction_rollback;
	--else
	--	v_nr_linha := v_nr_linha + 1;
	--	rt_funcao_executada := (v_nr_linha, false, '00000', 1, 'Script executado com sucesso', null);
	--	return next;
	end if;
	
exception
	when others then
		v_nr_linha := v_nr_linha + 1;
		rt_funcao_executada := (v_nr_linha, true, sqlstate, 1, sqlerrm, null);
		return next;
end;
$$ language plpgsql;

comment on function utlinterno.fc_executa_script_via_cursor
(
	in p_rf_cursor	refcursor
)
is 'Esta função tem por objetivo percorrer e executar um cursor de script.';


/*
select * 
from
utlinterno.fc_executa_script_via_cursor
(
	(
		select c1
		from
		utlinterno.fc_obtem_ref_script_exclusao_rotina('c1', array['cup', 'imp', 'gpa', 'psi'], null) q1 (c1)
	)
);
*/

/*
select *		
from 
utlinterno.fc_executa_script_via_cursor
(
	(
		select *
		from
		utlinterno.fc_obtem_ref_script_gravar_dados_tabela
		(
			'c1',
			null,
			array['adm.usuario',
				  'adm.pessoa',
				  'adm.pessoa_juridica',
				  'sso.edital', 
				  'sso.edital_aprovado',
				  'sso.edital_usuario',
				  'sso.edital_unidade', 
				  'sso.edital_vaga',
				  'sso.edital_vaga_mi',
				  'sso.sorteio_realizado',
				  'sso.edital_candidato']
		) q1 (c1)
	)
);
*/