drop function if exists utl.fc_obtem_ultimo_dia_do_mes
(
	in p_dt_referencia date
);

create or replace function utl.fc_obtem_ultimo_dia_do_mes
(
	in p_dt_referencia date
)
returns date 
as
$$
	select (date_trunc('month', p_dt_referencia) + interval '1 month' - interval '1 day')::date;
$$ 
language sql immutable strict;

comment on function utl.fc_obtem_ultimo_dia_do_mes
(
	in p_dt_referencia date
)
is 'Esta função tem por objetivo obter o último dia do mês';