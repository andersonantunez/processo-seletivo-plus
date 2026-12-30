-- cd C:\Program Files\PostgreSQL\14\bin
-- ALTER USER postgres PASSWORD 'inicial';
--------------------------------------------------------------------------------------------------------------
-- [TRABALHO]
-- set PGPASSWORD=inicial&& psql -U postgres -h localhost -p 5432 -d db_processo_seletivo_plus -f "C:\Meus Projetos\processo-seletivo_plus\install.sql" -L "C:\Users\Admin\Desktop\log" >  "C:\Users\Admin\Desktop\teste.log"

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% VARIAVEIS DE CONTROLE

set client_encoding = 'UTF8';
set client_min_messages to warning;

-- Exclui todos os esquemas
\set fg_exclui_esquemas true

-- Verifica as conexoes de dblink locais
\set fg_maquina_local true

-- Insere registros
\set fg_insere_registros false

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% CRIACAO DAS BIBLIOTECAS

create schema if not exists _cry;
create extension if not exists pgcrypto schema _cry;

create schema if not exists _dbk;
create extension if not exists dblink schema _dbk;

create schema if not exists _una;
create extension if not exists unaccent schema _una;

create schema if not exists _trg;
create extension if not exists pg_trgm schema _trg;

create schema if not exists _gis;
create extension if not exists postgis schema _gis;
	
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% EXCLUSAO DOS ESQUEMAS

--drop schema if exists tmp cascade; -- Temporario (nao pode ter nenhuma dependencia de outros objetos de outros esquemas sob o risco de perder os dados)


drop schema if exists selecao cascade;  -- Tabelas de auditoria
drop schema if exists auditoria cascade;  -- Tabelas de auditoria
drop schema if exists integracao cascade;  -- Objetos criados para enviarem para outros bancos
drop schema if exists importacao cascade;  -- Objetos criados para importar os dados
drop schema if exists utlinterno cascade;  -- Funções internas
drop schema if exists utl cascade;  -- Funções uteis
drop schema if exists comum cascade;  -- Cadastro Unico

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% CRIACAO DOS ESQUEMAS

create schema if not exists comum;
create schema if not exists utl;
create schema if not exists utlinterno;
create schema if not exists importacao;
create schema if not exists integracao;
create schema if not exists auditoria;
create schema if not exists selecao;

-- Esquema usado para armazenar tabelas temporarias e persistir sem qualquer uso de funcoes ou procedures no objeto
--create schema if not exists tmp; 

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% CHAMADAS DOS ARQUIVOS DE INSTALACAO


\if :fg_exclui_esquemas
	-----------------------------------------------------------------------------------------------------------------------
	\ir 1-types/1-types_utl.sql
	\ir 1-types/2-types_utlinterno.sql
	\ir 1-types/3-types_selecao.sql
	-----------------------------------------------------------------------------------------------------------------------
	\ir 2-routines/1-utl/1-fc_valida_cpf.sql
	\ir 2-routines/1-utl/2-fc_valida_cnpj.sql
	\ir 2-routines/1-utl/3-fc_valida_email.sql
	\ir 2-routines/1-utl/4-fc_mantem_somente_numeros.sql
	\ir 2-routines/1-utl/5-fc_retira_acentos.sql
	\ir 2-routines/1-utl/6-fc_retira_espacos.sql
	\ir 2-routines/1-utl/7-fc_retira_preposicoes.sql
	\ir 2-routines/1-utl/8-fc_obtem_ultimo_dia_do_mes.sql
	\ir 2-routines/1-utl/9-fc_valida_prazo.sql
	\ir 2-routines/1-utl/10-fc_eval.sql
	\ir 2-routines/1-utl/11-fc_obtem_qtde_max_registros.sql
	-----------------------------------------------------------------------------------------------------------------------
	\ir 3-domains/1-domains_utl.sql
	-----------------------------------------------------------------------------------------------------------------------
	\ir 4-tables/1-tables_comum.sql
	\ir 4-tables/2-tables_selecao.sql	
	-----------------------------------------------------------------------------------------------------------------------
	\ir 5-routines-tables/1-utl/1-pc_abre_conexao.sql
	\ir 5-routines-tables/1-utl/2-pc_fecha_conexao.sql
	\ir 5-routines-tables/1-utl/3-fc_obtem_conexao.sql
	-----------------------------------------------------------------------------------------------------------------------
\endif


--
--\ir 2-install_routines.sql
--
--\if :fg_insere_registros
--	\ir 3-install_records [parte-1].sql
--	\ir 3-install_records [parte-2].sql
--\endif

--\ir 4-install_views.sql
--\ir 5-install_views_materialized.sql
--\ir 6-install_roles_bi.sql

