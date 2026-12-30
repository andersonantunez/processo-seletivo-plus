drop function if exists utl.fc_retira_acentos
(
	in p_texto text
);

create or replace function utl.fc_retira_acentos
(
	in p_texto text
)
returns text
as
$$
	select 
	translate
	(
		p_texto, 
		'áàâãäåâÁÂÃÄÅÀÂéèëêEEEÉEEÊìíîïìÌÍÎÏÌóôõöòôÒÓÔÕÖÔùúûüÙÚÛÜçÇñÑýÝ',  
		'aaaaaaaAAAAAAAeeeeEEEEEEEiiiiiIIIIIooooooOOOOOOuuuuUUUUcCnNyY'
	);
$$
language sql;

comment on function utl.fc_retira_acentos
(
	in p_texto text
)
is 'Esta função tem por objetivo retirar todos os acentos de um texto informado.';