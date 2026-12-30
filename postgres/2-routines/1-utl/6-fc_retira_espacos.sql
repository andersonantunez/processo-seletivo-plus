drop function if exists utl.fc_retira_espacos
(
	in p_tx_conteudo text,
	in p_tx_substituto text
);

create or replace function utl.fc_retira_espacos
(
	in p_tx_conteudo text,
	in p_tx_substituto text default ''
)
returns text as
$$
	select regexp_replace(p_tx_conteudo, '\s+', p_tx_substituto, 'g');

$$ language sql;

comment on function utl.fc_retira_espacos
(
	in p_tx_conteudo text,
	in p_tx_substituto text
)
is 'Esta função tem por objetivo retirar todos os espaços de um texto informado.';