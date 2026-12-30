drop function if exists utlinterno.fc_obtem_ordem_coluna
(
	p_nm_tabela name,
	p_nm_coluna name
);

create or replace function utlinterno.fc_obtem_ordem_coluna
(
	p_nm_tabela name,
	p_nm_coluna name
) 
returns integer 
as
$$
	select att.attnum
	from pg_attribute att
	where att.attrelid = p_nm_tabela::regclass
	and att.attname = p_nm_coluna
	and not att.attisdropped;

$$ language sql;

/*
select * 
from
utlinterno.fc_obtem_ordem_coluna
(
	'pessoa',
	'nm_pessoa'
);
*/