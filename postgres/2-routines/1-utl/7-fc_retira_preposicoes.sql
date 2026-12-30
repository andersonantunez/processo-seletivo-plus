drop function if exists utl.fc_retira_preposicoes
(
	in p_tx_entrada text
);

create or replace function utl.fc_retira_preposicoes
(
	in p_tx_entrada text
)
returns text as 
$$
	select
	regexp_replace(
	p_tx_entrada,
	'(( de(s)? )|( da(s)? )|( do(s)? )|( na(s)? )|( no(s) )|( em )|( a(s)? )|( o(s)? )|( e )|( para ))',
	' ',
	'g'
	);
	
$$ language sql;

comment on function utl.fc_retira_preposicoes
(
	in p_texto text
)
is 'Esta função tem por objetivo retirar todas as proposições de um texto informado.';