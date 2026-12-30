drop function if exists utlinterno.fc_gera_script_criacao_gatilho_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_gera_script_criacao_gatilho_log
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
		'create or replace trigger tg_dispara_gatilho_%1$s_%2$s_aft '||
		'after insert or update or delete on %1$s.%2$s '||
		'for each row execute procedure sff.tf_loga_dados_%1$s_%2$s();',
		q1.nm_esquema,
		q1.nm_tabela
	) as in_ddl
	from
	utlinterno.fc_obtem_tabela
	(
		p_ar_esquema,
		p_ar_tabela
	) q1;

$$ language sql;

comment on function utlinterno.fc_gera_script_criacao_gatilho_log
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo gerar o script de criação de gatilho de log de uma ou mais tabelas.';

/*

select * 
from 
utlinterno.fc_gera_script_criacao_gatilho_log
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['pessoa', 'raca']	
)
order by
id_tabela;

*/