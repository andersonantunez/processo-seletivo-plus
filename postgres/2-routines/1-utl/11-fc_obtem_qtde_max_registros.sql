drop function if exists utl.fc_obtem_qtde_max_registros
(
	in p_nm_esquema character varying,
	in p_nm_tabela character varying
);

create or replace function utl.fc_obtem_qtde_max_registros
(
	in p_nm_esquema character varying,
	in p_nm_tabela character varying
)
returns table
(
	qt_registros bigint,
	id_maximo bigint
)
as
$$
	select
	q1.*
	from utl.fc_eval
	(
		format('select count(*)::bigint, coalesce(max(id), 0)::bigint from %s.%s', p_nm_esquema, p_nm_tabela) --@interssante
	)
	as q1 (c1 bigint, c2 bigint); -- Foi mapeado duas colunas

$$ language sql;

comment on function utl.fc_obtem_qtde_max_registros
(
	in p_nm_esquema character varying,
	in p_nm_tabela character varying
)
is 'Esta função tem por objetivo obter a quantidade de registros e o maior id de registro de uma ou mais tabelas.';

/*
select * 
from utl.fc_obtem_qtde_max_registros('sso', 'edital')
*/