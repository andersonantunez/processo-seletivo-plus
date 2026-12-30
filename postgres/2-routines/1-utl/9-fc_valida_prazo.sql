drop function if exists utl.fc_valida_prazo
(
	in p_dt_referencia timestamp with time zone,
	in p_dh_inicio timestamp with time zone,
	in p_dh_fim timestamp with time zone
);

create or replace function utl.fc_valida_prazo
(
	in p_dt_referencia timestamp with time zone,
	in p_dh_inicio timestamp with time zone,
	in p_dh_fim timestamp with time zone
)
returns boolean
as
$$
	select
	p_dt_referencia between coalesce(p_dh_inicio, p_dt_referencia) and
							coalesce(p_dh_fim,    p_dt_referencia + interval '1 day');
$$
language sql;

comment on function utl.fc_valida_prazo
(
	in p_dt_referencia timestamp with time zone,
	in p_dh_inicio timestamp with time zone,
	in p_dh_fim timestamp with time zone
)
is 'Esta função tem por objetivo verificar se a data de início e fim estão dentro da data de referência.';