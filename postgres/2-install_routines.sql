-- cd C:\Program Files\PostgreSQL\14\bin
-- ALTER USER postgres PASSWORD 'inicial';
--------------------------------------------------------------------------------------------------------------
-- [TRABALHO]
-- set PGPASSWORD=inicial&& psql -U postgres -h localhost -p 5432 -d db_cadastro_unico -f "C:\Meus Projetos\processo-seletivo\install\2-install_routines.sql" -L "C:\Users\aaoliveira\Desktop\log" >  "C:\Users\aaoliveira\Desktop\teste.log"
-- set PGPASSWORD=inicial&& psql -U postgres -h localhost -p 5432 -d db_cadastro_unico -f "C:\Meus Projetos\processo-seletivo\install\2-install_routines.sql" -L "C:\Users\aaoliveira\Desktop\log" >  "C:\Users\aaoliveira\Desktop\teste.log"

-- [CASA]
-- set PGPASSWORD=inicial&& psql -U postgres -h localhost -p 5432 -d db_cadastro_unico -f "C:\Meus Projetos\processo-seletivo\install\2-install_routines.sql" -L "C:\Users\Default\Desktop\log" >  "C:\Users\Default\Desktop\teste.log"
-- set PGPASSWORD=inicial&& psql -U postgres -h localhost -p 5432 -d db_cadastro_unico -f "C:\Meus Projetos\processo-seletivo\install\2-install_routines.sql" -L "C:\Users\Default\Desktop\log" >  "C:\Users\Default\Desktop\teste.log"

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% VARIAVEIS DE CONTROLE

set client_encoding = 'UTF8';
set client_min_messages to warning;

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

-- Foi necessario manter esse codigo em bloco anonimo devido ao dilema do ovo-galinha
-- Se iniciar do zero, nao havera as funcoes e logo dará erro na execucao
-- Só funciona quando não inicia do zero, daí existem as funcoes e funciona a execucao
-- Por isso optou-se por executar em bloco anonimo sem qualquer dependencia
do
$$
declare

	p_ar_esquema name[] := array['cup', 'imp', 'gpa']; -- ajuste ou deixe null
	p_ar_funcao name[] := null; -- ou: array['nome_funcao_1', 'nome_funcao_2']
	
	v_rec record;
	v_sql text;
	
begin
	-- Loop para percorrer todas as funções e procedures dos esquemas informados
	for v_rec in
	(
		select 
		nsp.nspname as schema_name, 
		prc.proname as function_name, 
		pg_get_function_identity_arguments(prc.oid) as arguments,
		prc.prokind as type
		from 
		pg_proc prc
		inner join pg_namespace nsp on prc.pronamespace = nsp.oid
		where
		(p_ar_esquema is null or nsp.nspname = any(p_ar_esquema)) and
		(p_ar_funcao is null or prc.proname = any(p_ar_funcao))
	)
	loop
	
		-- Define o tipo correto (function ou procedure)
		v_sql := format(
			'drop %s if exists %I.%I(%s) cascade;',
			case when v_rec.type = 'p' then 'procedure' else 'function' end,
			v_rec.schema_name, 
			v_rec.function_name, 
			v_rec.arguments
		);

		-- Executa o comando
		execute v_sql;

		-- Log opcional
		raise notice 'Executando: %', v_sql;
	
	end loop;
end
$$ language plpgsql;

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

\ir 4-routines/1-install_routines_utl.sql
\ir 4-routines/2-install_routines_utlinterno.sql
\ir 4-routines/3-install_routines_imp.sql
\ir 4-routines/4-install_routines_sql
\ir 4-routines/5-install_routines_acesso.sql
\ir 4-routines/6-install_routines_psi.sql


