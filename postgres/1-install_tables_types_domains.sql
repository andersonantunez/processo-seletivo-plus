-----------------------------------------------------------------------------------------------------------------------
\ir 3-tables/1-tables_utl.sql
\ir 2-types/1-types_utl.sql
\ir 2-types/2-types_utlinterno.sql
\ir 2-types/3-types_psi.sql
-----------------------------------------------------------------------------------------------------------------------
\ir 4-routines/1-utl/1-fc_valida_cpf.sql
\ir 4-routines/1-utl/2-fc_valida_cnpj.sql
\ir 4-routines/1-utl/3-fc_valida_email.sql
\ir 4-routines/1-utl/4-fc_mantem_somente_numeros.sql
\ir 4-routines/1-utl/5-fc_retira_acentos.sql
\ir 4-routines/1-utl/6-fc_retira_espacos.sql
\ir 4-routines/1-utl/7-fc_retira_preposicoes.sql
\ir 4-routines/1-utl/8-fc_obtem_ultimo_dia_do_mes.sql
\ir 4-routines/1-utl/9-fc_valida_prazo.sql
\ir 4-routines/1-utl/10-fc_eval.sql
\ir 4-routines/1-utl/11-fc_obtem_qtde_max_registros.sql
\ir 4-routines/1-utl/12-fc_obtem_conexao.sql
\ir 4-routines/1-utl/13-pc_abre_conexao.sql
\ir 4-routines/1-utl/14-pc_fecha_conexao.sql

-----------------------------------------------------------------------------------------------------------------------
\ir 1-domains/1-domains_utl.sql
-----------------------------------------------------------------------------------------------------------------------
\ir 3-tables/2-tables_sql
\ir 3-tables/3-tables_sql
\ir 3-tables/5-tables_psi.sql
\ir 3-tables/6-tables_gdo.sql
\ir 3-tables/7-tables_adm.sql
-----------------------------------------------------------------------------------------------------------------------

alter table sessao add foreign key (id_usuario) references acesso.usuario (id);