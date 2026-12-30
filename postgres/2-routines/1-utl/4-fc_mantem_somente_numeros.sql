drop function if exists utl.fc_mantem_somente_numeros
(
	in p_tx_conteudo text
);

create or replace function utl.fc_mantem_somente_numeros
(
	in p_tx_conteudo text
)
returns text as
$$
	select regexp_replace(p_tx_conteudo, '[^0-9]', '', 'g');

$$ language sql;

comment on function utl.fc_mantem_somente_numeros
(
	in p_tx_conteudo text
)
is 'Esta função tem por objetivo retirar todos os caracteres não-numéricos';