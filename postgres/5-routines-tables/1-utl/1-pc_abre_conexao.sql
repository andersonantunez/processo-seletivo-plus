drop procedure if exists utl.pc_abre_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
);

create or replace procedure utl.pc_abre_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
)
as
$$
begin

	if not exists 
	(
		select 1
		from _dbk.dblink_get_connections() as q1 (ar_conexao)
		where 
		p_nm_conexao = any(ar_conexao)
	) 
	then
		perform _dbk.dblink_connect(p_nm_conexao, utl.fc_obtem_conexao_banco(p_nm_conexao, p_nm_banco));
	end if;	

end;
$$
language plpgsql;

comment on procedure utl.pc_abre_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type,
	p_nm_banco character varying
)
is 'Esta funcao tem por objetivo obter a string de conexao de acordo com o host informado.';


/*
call utl.pc_abre_conexao_banco('sis-producao', 'dbsistemas');
*/
