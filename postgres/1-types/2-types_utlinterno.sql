
--drop type utlinterno.tp_execucao_via_cursor cascade;
create type utlinterno.tp_execucao_via_cursor as
(
	nm_esquema name,
	nm_objeto name,
	df_codigo text
);