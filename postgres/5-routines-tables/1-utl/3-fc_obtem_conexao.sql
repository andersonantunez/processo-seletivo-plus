drop function if exists utl.fc_obtem_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
);

create or replace function utl.fc_obtem_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
)
returns text as
$$
	select 
    format
	(
        'host=%s port=%s user=%s password=%s dbname=%s', 
        _cry.pgp_sym_decrypt(nm_servidor::bytea, 	encode(_cry.digest(id::text, 'sha256'), 'hex')),
        _cry.pgp_sym_decrypt(nr_porta::bytea, 		encode(_cry.digest(id::text, 'sha256'), 'hex')),
        _cry.pgp_sym_decrypt(nm_usuario::bytea, 	encode(_cry.digest(id::text, 'sha256'), 'hex')),
        _cry.pgp_sym_decrypt(vr_senha::bytea, 		encode(_cry.digest(id::text, 'sha256'), 'hex')),
        p_nm_banco
    )
	from 
    comum.conexao_banco
	where
    nm_conexao = p_nm_conexao;
	
$$
language sql;

comment on function utl.fc_obtem_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
)
is 'Esta funcao tem por objetivo obter a string de conexao de acordo com o host informado.';


/*
select
dbk.dblink_connect('sis-producao', utl.fc_obtem_conexao_banco('sis-producao', 'dbsistemas')),
dbk.dblink_connect('sig-producao', utl.fc_obtem_conexao_banco('sig-producao', 'sigaa')),
dbk.dblink_connect('sia-producao', utl.fc_obtem_conexao_banco('sia-producao', 'dbsiaprod'))


select 
q1.*
from
dbk.dblink
(
	'sis-producao', 
	format
	(
		$a$
		select cpf, nome 
		from ps.ep_inscricao
		$a$
	)
) as q1
(
	cpf character varying,
	nome character varying
);

--select dblink_disconnect('devel');

select
dbk.dblink_disconnect('sis-producao'),
dbk.dblink_disconnect('sig-producao'),
dbk.dblink_disconnect('sia-producao')
*/
