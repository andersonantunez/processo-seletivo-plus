drop function if exists utlinterno.fc_obtem_coluna_nao_pk_e_nao_fk
(
	in p_ar_esquema name[]
);

create function utlinterno.fc_obtem_coluna_nao_pk_e_nao_fk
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
	vr_padrao text
)
as
$$
	select q1.*
	from
	utlinterno.fc_obtem_coluna
	(
		p_ar_esquema,
		null
	) as q1
	where
	not exists -- Verifica se a coluna realmente nao é chave primaria
	(
		select 1
		from
		pg_constraint con
		left join pg_class as tag on con.confrelid = tag.oid
		where
		con.conrelid = q1.id_tabela and 
		q1.id_coluna = any(con.conkey) and
		con.contype in ('p', 'f')
	)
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

comment on function utlinterno.fc_obtem_coluna_nao_pk_e_nao_fk
(
	in p_ar_esquema name[]
)
is 'Esta função tem por objetivo obter o cursor que cria script de criação de índice de colunas que NÃO SÃO chaves primárias e estrangeiras e NÃO possuem índice.';

/*
select *
from
utlinterno.fc_obtem_coluna_nao_pk_e_nao_fk
(
	array['adm', 'cup', 'gbi', 'gdo', 'gpa', 'log', 'psi']
) q1 (c1);
*/
