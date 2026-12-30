drop function if exists utlinterno.fc_obtem_restricao2
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
);

create or replace function utlinterno.fc_obtem_restricao2
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying,
	id_restricao oid,
	nm_restricao character varying,
	tp_restricao character varying,
	fg_adiavel boolean,
	fg_adiavel_por_padrao boolean,
	fg_validado boolean,
	ao_atualizar character varying,
	ao_excluir character varying,
	tp_chave_estrangeira character varying,
	------------------------------------------
	id_tabela oid,	
	nm_tabela character varying,
	id_coluna smallint,
	nm_coluna character varying,
	nm_td_coluna text,
	id_td_coluna oid,
	md_td_coluna integer,
	th_td_coluna smallint,
	fg_obrig_coluna boolean,
	------------------------------------------
	id_tabela_ref oid,	
	nm_tabela_ref character varying,
	id_coluna_ref smallint,
	nm_coluna_ref character varying,
	nm_td_coluna_ref text,
	id_td_coluna_ref oid,
	md_td_coluna_ref integer,
	th_td_coluna_ref smallint,
	fg_obrig_coluna_ref boolean
)
as
$$	
	with q1 as
	(
		-- Precisa fazer via union ao inves de left join
		-- pois nem sempre a coluna ar_id_coluna_ref estara preenchida quando for 
		-- restricao do tipo "chave primaria"
		select q2.*, q3 as id_coluna, null as id_coluna_ref
		from
		utlinterno.fc_obtem_restricao
		(
			p_ar_esquema,
			p_ar_tabela
		) q2,
		unnest(q2.ar_id_coluna) q3
		where
		q2.ar_id_coluna_ref is null
		union
		select q2.*, q3 as id_coluna, q4 as id_coluna_ref
		from
		utlinterno.fc_obtem_restricao
		(
			p_ar_esquema,
			p_ar_tabela
		) q2,
		unnest(q2.ar_id_coluna) q3,
		unnest(q2.ar_id_coluna_ref) as q4	
	)
	select
	q1.id_usuario,
	q1.nm_usuario ::varchar,
	q1.id_esquema,
	q1.nm_esquema ::varchar,
	q1.id_restricao,
	q1.nm_restricao ::varchar,
	q1.tp_restricao::varchar as tp_restricao,
	q1.fg_adiavel,
	q1.fg_adiavel_por_padrao,
	q1.fg_validado,
	q1.ao_atualizar,
	q1.ao_excluir,
	q1.tp_chave_estrangeira,
	----------------------------------
	q1.id_tabela,
	tb1.relname::varchar as nm_tabela,
	q1.id_coluna,
	at1.attname::varchar as nm_coluna,
	pg_cataformat_type(at1.atttypid, at1.atttypmod) as nm_tp_coluna,
	at1.atttypid as id_tp_coluna,
	at1.atttypmod as md_td_coluna,
	at1.attlen as th_td_coluna,
	at1.attnotnull as fg_obrig_coluna,
	----------------------------------
	q1.id_tabela_ref,
	tb2.relname::varchar as nm_tabela_ref,
	q1.id_coluna_ref,
	at2.attname::varchar as nm_coluna_ref,
	pg_cataformat_type(at2.atttypid, at2.atttypmod) as nm_tp_coluna_ref,
	at2.atttypid as id_tp_coluna_ref,
	at2.atttypmod as md_td_coluna_ref,
	at2.attlen as th_td_coluna_ref,
	at2.attnotnull as fg_obrig_coluna_ref
	from q1
	----------------------------------------------------------
	inner join pg_attribute at1 on at1.attrelid = q1.id_tabela and --left para recuperar o PRIMARY KEY
								   at1.attnum = q1.id_coluna
	inner join pg_class tb1 on tb1.oid = at1.attrelid and
							   tb1.relkind = 'r'
	---------------------------------------------------------------------
	left join pg_attribute at2 on at2.attrelid = q1.id_tabela_ref and
								  at2.attnum = q1.id_coluna_ref
	left join pg_class tb2 on tb2.oid = at2.attrelid and
							  tb2.relkind = 'r'
	----------------------------------------------------------
	order by
	q1.id_restricao,
	q1.id_coluna;

$$ language sql;

comment on function utlinterno.fc_obtem_restricao2
(
	in p_ar_esquema name[],
	in p_ar_tabela name[]
)
is 'Esta função tem por objetivo obter dados de restrições de uma ou mais tabelas. As colunas de associação da integridade do array são quebradas numa linha.';

/*
select * 
from
utlinterno.fc_obtem_restricao2
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi'],
	array['autenticador', 'psi.inscricao']
);
*/