drop function if exists utlinterno.fc_obtem_script_validacao_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_script_validacao_dados_tabela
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
		q1.id_esquema,
		q1.nm_esquema,
		q1.id_tabela,
		q1.nm_tabela,
		q1.nm_coluna,
		q1.nm_tipo_dados,
		q1.fg_obrigatorio,
		format
		(
			------------------------------------------------------------------------------------------------
			'	v_rc_parametro.nm_coluna := ''%2$s'';'||chr(10)||
			'	v_rc_parametro.vr_coluna := %1$s;'||chr(10)||
			'	v_rc_parametro.tp_coluna := pg_typeof(%1$s);'||chr(10)|| --''%3$s''
			(			
				case 
				when q1.fg_obrigatorio and q1.nm_coluna != 'id'
				then
					chr(10)||
					'	if v_rc_parametro.vr_coluna is null then'||chr(10)||
					'		v_fg_erro := true;'||chr(10)||
					'		v_nr_linha := v_nr_linha + 1;'||chr(10)||
					'		rt_funcao_executada := (v_nr_linha, true, ''P0001'', 1, ''Campo %2$s não foi preenchido.'', array[v_rc_parametro]);'||chr(10)||
					'		return next;'||chr(10)||
					'	else'||
					'%4$s'||
					'%5$s'||
					'	end if;'||chr(10)
				else
					'%4$s'||
					'%5$s'
				end
			),
			------------------------------------------------------------------------------------------------
			(
				case
				when q1.id_tipo_dados in (1043, 25) then 'nullif(trim(p_'||q1.nm_coluna||'), '''')'
				else 'p_'||q1.nm_coluna
				end
			),
			q1.nm_coluna,
			q1.nm_tipo_dados,
			(
				format
				(
					----------------------------------------------------------------------------
					chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'	begin'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'		v_rc_%1$s.%2$s := v_rc_parametro.vr_coluna::%3$s;'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'	exception'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'		when others then'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'			v_fg_erro := true;'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'			v_nr_linha := v_nr_linha + 1;'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'			rt_funcao_executada := (v_nr_linha, true, ''P0001'', 1, ''Campo %2$s precisa receber um valor compatível com o tipo %3$s.'', array[v_rc_parametro]);'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'			return next;'||chr(10)||
					repeat(chr(9), (q1.fg_obrigatorio and q1.nm_coluna != 'id')::integer)||'	end;'||chr(10),
					----------------------------------------------------------------------------
					q1.nm_tabela,
					q1.nm_coluna,
					q1.nm_tipo_dados
				)
			),
			(
				case 
				--when q1.id_tipo_dados = 1043 --character varying
				when q1.md_tipo_dados is not null
				then
					format
					(
						----------------------------------------------------------------------------
						chr(10)||
						'		if length(v_rc_parametro.vr_coluna) > %2$s then'||chr(10)||
						'			v_fg_erro := true;'||chr(10)||
						'			v_nr_linha := v_nr_linha + 1;'||chr(10)||
						'			rt_funcao_executada := (v_nr_linha, true, ''P0001'', 1, ''Campo %1$s precisa receber um valor menor ou igual a %2$s caracteres.'', array[v_rc_parametro]);'||chr(10)||
						'			return next;'||chr(10)||
						'		end if;'||chr(10),
						----------------------------------------------------------------------------
						q1.nm_coluna,
						(
							case 
							when q1.md_tipo_dados = -1 then 255 
							else q1.md_tipo_dados
							end
						)
					)
				else null
				end
			)
		) as in_ddl
		from
		utlinterno.fc_obtem_coluna(p_ar_esquema, p_ar_tabela) as q1
		order by
		id_coluna
	)
	select
	q1.nm_esquema,
	q1.nm_tabela,
	format
	(
		'drop function if exists sff.fc_valida_dados_%1$s_%2$s'||chr(10)||
		'('||chr(10)||
		'%3$s'||chr(10)||
		');'||chr(10)||chr(10)||		
		'create or replace function sff.fc_valida_dados_%1$s_%2$s'||chr(10)||
		'('||chr(10)||
		'%3$s'||chr(10)||
		')'||chr(10)||
		'returns table'||chr(10)||
		'('||chr(10)||
		'	rt_funcao_executada utlinterno.tp_funcao_executada'||chr(10)||
		')'||chr(10)||
		'as'||chr(10)||
		'$x$'||chr(10)||
		'declare'||chr(10)||chr(10)||
		'	v_fg_erro boolean default false;'||chr(10)||
		'	v_nr_linha integer default 0;'||chr(10)||
		'	v_rc_parametro utlinterno.tp_parametro;'||chr(10)||
		'	v_rc_%2$s %1$s.%2$s;'||chr(10)||
		chr(10)||
		'begin'||chr(10)||chr(10)||	
		'%4$s'||chr(10)||
		'%5$s'||chr(10)||
		'end;'||chr(10)||
		'$x$'||chr(10)||
		'language plpgsql;'||chr(10)||chr(10)||
		'/*'||chr(10)||
		'select * '||chr(10)||
		'from '||chr(10)||
		'sff.fc_valida_dados_%1$s.%2$s'||chr(10)||
		'('||chr(10)||
		'%6$s'||chr(10)||
		');'||chr(10)||
		'*/',
		q1.nm_esquema,
		q1.nm_tabela,
		(
			select array_to_string(array_agg('	in p_'||q2.nm_coluna||' text' order by q2.id_coluna), ', '||chr(10))
			from
			utlinterno.fc_obtem_coluna(null, array[q1.nm_tabela]) as q2
			--utlinterno.fc_obtem_coluna(null, array[(q1.nm_esquema||'.'||q1.nm_tabela)::oid]) as q2
		),
		array_to_string(array_agg(q1.in_ddl) filter (where in_ddl is not null), chr(10)),
		format
		(
			'	if not v_fg_erro then'||chr(10)||
			'		v_rc_parametro.nm_coluna := ''rc_%2$s'';'||chr(10)||
			'		v_rc_parametro.vr_coluna := v_rc_%2$s;'||chr(10)||
			'		v_rc_parametro.tp_coluna := ''%1$s.%2$s'';'||chr(10)||
			'		v_nr_linha := v_nr_linha + 1;'||chr(10)||
			'		rt_funcao_executada := (v_nr_linha, false, ''00000'', 1, ''Validação realizada com sucesso.'', array[v_rc_parametro]);'||chr(10)||
			'		return next;'||chr(10)||
			'	end if;'||chr(10),
			q1.nm_esquema,
			q1.nm_tabela
		),
		(
			select array_to_string(array_agg(chr(9)||'null'), ','||chr(10))
			from
			utlinterno.fc_obtem_coluna(null, array[q1.nm_tabela]) as q2
			--utlinterno.fc_obtem_coluna(null, array[(q1.nm_esquema||'.'||q1.nm_tabela)::oid]) as q2
		)
	)
	from
	q1
	group by
	q1.id_esquema,
	q1.nm_esquema,
	q1.id_tabela,
	q1.nm_tabela;

$$
language sql;

comment on function utlinterno.fc_obtem_script_validacao_dados_tabela
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo gerar o script de validação de dados de uma ou mais tabelas.';

/*
select * 
from
utlinterno.fc_obtem_script_validacao_dados_tabela
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']
);


select
--((ar_parametro[1]).vr_coluna)::sso.edital
sum((fg_erro::integer)) as qt_erro,
array_agg(q1)
from 
sff.fc_valida_dados_sso_edital
(
	'1',
	'2023-05-19',
	'1',
	'1',
	'00599268050',
	'Anderson',
	'Edital XXX',
	'2020',
	'1',
	'kkkkkkkkkkkkkkkkkkk',
	'2023-04-21',
	'suporte@gmail.com',
	'10',
	'10',
	'1000',
	'1',
	'1',
	'1',
	'1',
	'true'
) as q1;
*/
