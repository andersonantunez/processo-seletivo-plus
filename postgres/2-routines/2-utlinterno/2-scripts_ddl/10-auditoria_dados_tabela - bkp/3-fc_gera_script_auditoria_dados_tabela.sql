drop function if exists utlinterno.fc_gera_script_auditoria_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_gera_script_auditoria_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_esquema oid,
	nm_esquema character varying,
	id_tabela oid,
	nm_tabela character varying,
	in_ddl text
)
as
$$
	select
	q1.id_esquema,
	q1.nm_esquema,
	q1.id_tabela,
	q1.nm_tabela,
	format
	(
		--'drop function if exists sff.tf_loga_dados_%1$s_%2$s() cascade;'||chr(10)||chr(10)||
		'create or replace function sff.tf_loga_dados_%1$s_%2$s()'||chr(10)||
		'returns trigger'||chr(10)||
		'as'||chr(10)||
		'$x$'||chr(10)||
		'declare'||chr(10)||chr(10)||
		'	v_rc_log adm.log_dml;'||chr(10)||
		'	v_rc_log_tabela sff.%1$s_%2$s;'||chr(10)||chr(10)|| -- prefixo log_
		'begin'||chr(10)||chr(10)||
		'	v_rc_id_objeto := tg_relid;'||chr(10)||
		'	v_rc_dh_evento := current_timestamp;'||chr(10)||
		'	v_rc_ip_maquina := inet_client_addr();'||chr(10)||
		'	v_rc_nr_porta := inet_client_port();'||chr(10)||
		'	v_rc_nm_usuario_db := current_user;'||chr(10)||chr(10)||
		'	case tg_op'||chr(10)||
		'	-----------------------------------------------------'||chr(10)||
		'	when ''INSERT'' then'||chr(10)||
		'	-----------------------------------------------------'||chr(10)||chr(10)||
		'		v_rc_id_evento := 1;'||chr(10)||
		'		v_rc_vr_chave := new.id;'||chr(10)||chr(10)||
		'		select *'||chr(10)||
		'		into v_rc_log '||chr(10)||
		'		from sff.fc_grava_dados_adm_log_dml(v_rc_log, true);'||chr(10)||chr(10)||
		'		v_rc_log_tabela.id_log_dml := v_rc_id;'||chr(10)||
		'		v_rc_log_tabela.rc_objeto := new;'||chr(10)||
		'		perform sff.fc_grava_dados_sff_%1$s_%2$s(v_rc_log_tabela, true);'||chr(10)||chr(10)|| -- prefixo log_
		'		return new;'||chr(10)||chr(10)||
		'	-----------------------------------------------------'||chr(10)||
		'	when ''UPDATE'' then'||chr(10)||
		'	-----------------------------------------------------'||chr(10)||chr(10)||
		'		if row(new.*) is distinct from row(old.*) then'||chr(10)||chr(10)||
		'			v_rc_id_evento := 2;'||chr(10)||
		'			v_rc_vr_chave := new.id;'||chr(10)||chr(10)||
		'			select *'||chr(10)||
		'			into v_rc_log'||chr(10)||
		'			from sff.fc_grava_dados_adm_log_dml(v_rc_log, true);'||chr(10)||chr(10)||
		'			v_rc_log_tabela.id_log_dml := v_rc_id;'||chr(10)||
		'			v_rc_log_tabela.rc_objeto := old;'||chr(10)||
		'			perform sff.fc_grava_dados_sff_%1$s_%2$s(v_rc_log_tabela, true);'||chr(10)||chr(10)|| -- prefixo log_
		'		end if;'||chr(10)||chr(10)||
		'		return new;'||chr(10)||chr(10)||
		'	-----------------------------------------------------'||chr(10)||
		'	when ''DELETE'' then'||chr(10)||
		'	-----------------------------------------------------'||chr(10)||chr(10)||
		'		v_rc_id_evento := 3;'||chr(10)||
		'		v_rc_vr_chave := old.id;'||chr(10)||chr(10)||
		'		select *'||chr(10)||
		'		into v_rc_log'||chr(10)||
		'		from sff.fc_grava_dados_adm_log_dml(v_rc_log, true);'||chr(10)||chr(10)||
		'		v_rc_log_tabela.id_log_dml := v_rc_id;'||chr(10)||
		'		v_rc_log_tabela.rc_objeto := old;'||chr(10)||
		'		perform sff.fc_grava_dados_sff_%1$s_%2$s(v_rc_log_tabela, true);'||chr(10)||chr(10)|| -- prefixo log_
		'		return old;'||chr(10)||chr(10)||
		'	end case;'||chr(10)||chr(10)||
		'end'||chr(10)||
		'$x$'||chr(10)||
		'language plpgsql security definer;',
		q1.nm_esquema,
		q1.nm_tabela
	) as in_ddl
	from
	utlinterno.fc_obtem_tabela(p_ar_esquema, p_ar_tabela) as q1;
	
$$
language sql;

comment on function utlinterno.fc_gera_script_auditoria_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo gerar o script de criação de tabela de log de uma ou mais tabelas.';

/*
select * 
from
utlinterno.fc_gera_script_auditoria_dados_tabela
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']
);
*/
