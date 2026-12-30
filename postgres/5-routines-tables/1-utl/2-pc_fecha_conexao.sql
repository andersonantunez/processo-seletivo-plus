drop procedure if exists utl.pc_fecha_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type
);

create or replace procedure utl.pc_fecha_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type
)
as
$$
begin

	if exists 
	(
		select 1
		from _dbk.dblink_get_connections() as q1 (ar_conexao)
		where 
		p_nm_conexao = any(ar_conexao)
	)
	then
		perform _dbk.dblink_disconnect(p_nm_conexao);
	end if;	

end;
$$
language plpgsql;

comment on procedure utl.pc_fecha_conexao_banco
(
	p_nm_conexao comum.conexao_banco.nm_conexao%type
)
is 'Esta funcao tem por objetivo obter a string de conexao de acordo com o host informado.';


/*
call utl.pc_fecha_conexao_banco('sis-producao');
*/
