drop function if exists utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name,
	in p_nm_tabela name,
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
);

create or replace function utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name,
	in p_nm_tabela name,
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
declare
	
	v_inicio text;
	v_meio text := '';
	v_fim text;
	v_script text;
	r record;

begin

	--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 1
	-- Cabeçalho da função
	v_inicio := format(
$inicio$

drop function if exists %4$I.fc_audita_%1$I_%2$I() cascade;

create or replace function %4$I.fc_audita_%1$I_%2$I()
returns trigger
as
$a$
declare
	
	v_nm_coluna name;
	v_od_coluna integer;
	v_rt_alteracao %3$s;
	v_rt_log_tabela %4$I.%1$I_%2$I;
	
begin
	case TG_OP
		when 'INSERT' then
			return new;
		when 'UPDATE' then
			v_rt_alteracao.id_evento := 2;
			v_rt_alteracao.vr_chave := OLD.id;
		when 'DELETE' then
			v_rt_alteracao.id_evento := 3;
			v_rt_alteracao.vr_chave := OLD.id;
		else
			raise exception 'Operação não suportada: %%', TG_OP;
	end case;

	v_rt_alteracao.id := nextval(pg_get_serial_sequence('%3$s', 'id'));
	v_rt_alteracao.dh_evento := current_timestamp;
	v_rt_alteracao.id_tabela := (TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME)::regclass::oid;
	v_rt_alteracao.ip_maquina := inet_client_addr();
	v_rt_alteracao.nr_porta := inet_client_port();

	insert into %3$s
	select v_rt_alteracao.*
	returning id into v_rt_alteracao.id;
$inicio$, p_nm_esquema, p_nm_tabela, p_nm_esqtab_ref, p_nm_esquema_grv);

	--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 2
	-- Geração dos trechos por coluna (filtrando por p_ar_coluna[])
	for r in 
	(
		select column_name
		from information_schema.columns
		where 
		table_schema = p_nm_esquema and 
		table_name = p_nm_tabela and 
		column_name not in (select * from unnest(p_ar_coluna))
		order by 
		ordinal_position
	)
	loop
		v_meio := v_meio || format(
$meio$
	-- Coluna: %1$I
	if NEW.%1$I is distinct from OLD.%1$I then
		v_nm_coluna := '%1$I';
		select id into v_od_coluna
		from utlinterno.fc_obtem_ordem_coluna(TG_TABLE_SCHEMA || '.' || TG_TABLE_NAME, v_nm_coluna) as c1(id);

		v_rt_log_tabela.id := nextval(pg_get_serial_sequence('%4$I.%2$I_%3$I', 'id'));
		v_rt_log_tabela.id_alteracao := v_rt_alteracao.id;
		v_rt_log_tabela.od_coluna := v_od_coluna;
		v_rt_log_tabela.nm_coluna := v_nm_coluna;
		v_rt_log_tabela.vr_coluna := case
			when v_rt_alteracao.id_evento = 1 then NEW.%1$I::text
			else OLD.%1$I::text
		end;
		insert into %4$I.%2$I_%3$I select v_rt_log_tabela.*;
	end if;
$meio$, r.column_name, p_nm_esquema, p_nm_tabela, p_nm_esquema_grv);

	end loop;
	--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% 3
	-- Rodapé da função
	v_fim := format(
$fim$
	return new;
	
end;
$a$ language plpgsql;

create or replace trigger tg_audita_%2$I_aft
after insert or update or delete on %1$I.%2$I
for each row execute procedure %3$I.fc_audita_%1$I_%2$I();
$fim$, p_nm_esquema, p_nm_tabela, p_nm_esquema_grv);

	-- Concatena tudo
	v_script := v_inicio || v_meio || v_fim;

	-- Retorna a DDL completa
	return query select p_nm_esquema, p_nm_tabela, v_script;
end;
$$ language plpgsql;


comment on function utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name,
	in p_nm_tabela name,
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
is 'Esta função tem por objetivo gerar o script de auditoria dos dados de uma tabela.';


/*
select * 
from 
utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	'cup',
	'pessoa',	
	array['dh_alteracao', 'id'],
	'adt',
	'alteracao'
);
*/

drop function if exists utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
);

create or replace function utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
returns setof utlinterno.tp_execucao_via_cursor
as
$$
	select q2.*
	from
	utlinterno.fc_obtem_tabela(p_nm_esquema, p_nm_tabela) q1,	
	utlinterno.fc_obtem_script_auditoria_dados_tabela
	(
		q1.nm_esquema,
		q1.nm_tabela,
		p_ar_coluna,
		p_nm_esquema_grv,
		p_nm_esqtab_ref
	) q2;

$$ language sql;


comment on function utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	in p_nm_esquema name[],
	in p_nm_tabela name[],
	in p_ar_coluna name[],
	in p_nm_esquema_grv name,
	in p_nm_esqtab_ref name
)
is 'Esta função tem por objetivo gerar o script de auditoria dos dados de uma tabela.';

/*
select * 
from utlinterno.fc_obtem_script_auditoria_dados_tabela
(
	array['cup', 'psi', 'gpa'],
	null,	
	array['dh_alteracao', 'id'],
	'adt',
	'alteracao'
);
*/

