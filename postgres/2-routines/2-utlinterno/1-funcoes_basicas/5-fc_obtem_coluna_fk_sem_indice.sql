drop function if exists utlinterno.fc_obtem_coluna_fk_sem_indice
(
	in p_ar_esquema name[]
);

create function utlinterno.fc_obtem_coluna_fk_sem_indice
(
	in p_ar_esquema name[]
)
returns table
(
	id_usuario oid,
	nm_usuario character varying,
	id_esquema oid,
	nm_esquema character varying,
	id_tabela oid,
	nm_tabela character varying,
	id_coluna smallint,
	nm_coluna character varying,
	id_tipo_dados oid,
	md_tipo_dados integer,
	--th_tipo_dados smallint,
	fg_obrigatorio boolean,
	nm_tipo_dados text,
	vr_padrao text,
	-------------------------------
	id_restricao oid,
	nm_restricao name,
	tp_restricao character varying
)
as 
$$

	select 
	q1.*,
	con.oid as id_restricao,
	con.conname as nm_restricao,
	case con.contype
	when 'c' then 'CHECK'
	when 'f' then 'FOREIGN KEY'
	when 'p' then 'PRIMARY KEY'
	when 'u' then 'UNIQUE'
	when 't' then 'TRIGGER'
	when 'x' then 'EXCLUSION'
	else null
	end	as tp_restricao
	from
	utlinterno.fc_obtem_coluna
	(
		p_ar_esquema,
		null
	) as q1
	inner join pg_constraint con on con.conrelid = q1.id_tabela
	where
	q1.id_coluna = any(con.conkey) and
	con.contype = 'f' 
	and	not exists -- Verifica se a coluna possui algum indice
	(
		select 1
		from
		pg_index idx
		where
		idx.indrelid = q1.id_tabela and 
		q1.id_coluna = any(idx.indkey)
	)
	order by
	q1.id_coluna;
    
$$ language sql;


comment on function utlinterno.fc_obtem_coluna_fk_sem_indice
(
	in p_ar_esquema name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que SÃO chaves estrangeiras mas NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_coluna_fk_sem_indice
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi']
) q1 (c1);
*/

