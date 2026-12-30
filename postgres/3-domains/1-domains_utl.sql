
create domain utl.dm_evento_gatilho as character varying check (value in ('INS', 'UPD', 'DEL')); -- 3 caracteres alfa
create domain utl.dm_email as character varying check (value ~ '^[a-zA-Z0-9.!#$%&''*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$');

create domain utl.dm_cpf as character varying check (utl.fc_valida_cpf(value, true));
create domain utl.dm_cnpj as character varying check (utl.fc_valida_cnpj(value, true));
create domain utl.dm_cpf_cnpj as character varying check (utl.fc_valida_cpf(value, true) or utl.fc_valida_cnpj(value, true));

create domain utl.dm_fone_ddd as character varying check (value ~ '^\d{2}$');

--https://consultanumero.abrtelecom.com.br/consultanumero/consulta/consultaSituacaoAtualCtg
--Um telefone fixo comercial pode virar celular
create domain utl.dm_fone_celular as character varying check (value ~ '^9?[0-9]{8}$');
create domain utl.dm_fone_fixo as character varying check (value ~ '^0800\d{7}$' or  value ~ '^[2-5]\d{7}$');

create domain utl.dm_inteiro_positivo as integer check (value >= 0); -- inteiro positivo
create domain utl.dm_codigo_prefixo as character varying check (value ~ '^\D{2}$'); -- 2 caracteres alfa
create domain utl.dm_ibge_pais as character varying (4) check (value ~ '^\d{4}$');
create domain utl.dm_ibge_estado as character varying (2) check (value ~ '^\d{2}$');
create domain utl.dm_ibge_cidade as character varying (7) check (value ~ '^\d{7}$');
create domain utl.dm_fator_rh as character varying (1) check (value in ('+', '-')); -- 1 caracter alfa
create domain utl.dm_cep as character varying (8) check (value ~ '^\d{8}$');

--create domain utl.dm_fone as character varying check (value ~ '\d{2}\-[6-9][0-9]{8}$');
--create domain utl.dm_ddi as character varying check (value ~ '^\d+$');
--create domain utl.dm_cep as character varying check (value ~ '^\d{8}$');
--create domain utl.dm_ibge_pais as character varying check (value ~ '^\d{4}$');
--create domain utl.dm_ibge_estado as character varying check (value ~ '^\d{2}$');
--create domain utl.dm_ibge_cidade as character varying check (value ~ '^\d{7}$');
--create domain utl.dm_codigo_estado as character varying check (value ~ '^\D{2}$'); -- 2 caracteres alfa
--create domain utl.dm_gabarito as character varying check (value is null or value ~ '^[ABCDEX]+$');
--create domain utl.dm_cartao_resposta as character varying check (value is null or value ~ '^[ABCDE M]+$');
--create domain utl.dm_nit_pis as character varying check (value ~ '^\d{11}$'); -- 11 caracteres numericos
--create domain utl.dm_fator_rh as character varying check (value in ('+', '-')); -- 1 caracter alfa
--create domain utl.dm_nivel_profissional as character varying check (value in ('A', 'B', 'C', 'D', 'E')); -- 1 caractere alfa
--create domain utl.dm_codigo_categoria as character varying check (value in ('B', 'C', 'D')); -- 3 caracteres alfa
--create domain utl.dm_codigo_sistema as character varying check (value ~ '^[A-Z]+(_[A-Z])?$'); -- palavra que pode conter uma ou mais palavras com underline + palavra
--create domain utl.dm_codigo_avaliacao as character varying check (value ~ '^\D{3}(\d{1,2})?$'); -- 2 ou 3 caracteres alfa + 1 ou 2 caracteres numericos
--create domain utl.dm_codigo_cid as character varying check (value ~ '^\D\d{2}$'); -- 1 caractere alfa + 2 caracteres numericos
--create domain utl.dm_codigo_banco as character varying check (value ~ '^\d{3}$'); -- 3 caracteres numericos
--create domain utl.dm_codigo_operacao as character varying check (value ~ '^\d{3}$'); -- 3 caracteres numericos
--create domain utl.dm_codigo_unidade as character varying check (value ~ '^\w{3,5}$'); -- 3 ou 5 caracteres alfanumericos
--create domain utl.dm_codigo_iso_pais as character varying check (value ~ '^\D{3}$'); -- 3 caracteres alfa
--create domain utl.dm_codigo_enem as character varying check (value ~ '^\d{12}$'); -- 12 caracteres numericos
--create domain utl.dm_nota as numeric (6, 2) check (value >= 0); -- 12 caracteres numericos
--create domain utl.dm_convenio_cobranca_bb as character varying check (value ~ '\d{7}$'); -- 7 caracteres numericos
--create domain utl.dm_convenio_ecommerce_bb as character varying check (value ~ '\d{6}$'); -- 6 caracteres numericos
--create domain utl.dm_contrato_bb as character varying check (value ~ '\d{8}$'); -- 8 caracteres numericos
