
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% CONEXOES

insert into comum.conexao_banco (select * from imp.fc_obtem_conexao_banco(false));

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% BASICO PESSOA

insert into pessoa_tipo (select * from imp.fc_obtem_pessoa_tipo());

insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) ---------------------------@@@@@@@@@@@@@@@
	(select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa from imp.fc_obtem_pessoa_anderson());
	
insert into acesso.usuario (select * from imp.fc_obtem_usuario());
insert into sessao (select * from imp.fc_obtem_sessao_anderson());


insert into parentesco (select * from imp.fc_obtem_parentesco());
insert into raca (select * from imp.fc_obtem_raca());
insert into genero (select * from imp.fc_obtem_genero());
insert into estado_civil (select * from imp.fc_obtem_estado_civil());
insert into lateralidade (select * from imp.fc_obtem_lateralidade());
insert into tipo_sanguineo (select * from imp.fc_obtem_tipo_sanguineo());
insert into endereco_tipo (select * from imp.fc_obtem_endereco_tipo());
insert into endereco_zona (select * from imp.fc_obtem_endereco_zona());
insert into formacao_educacional (select * from imp.fc_obtem_formacao_educacional());
insert into escola_tipo (select * from imp.fc_obtem_escola_tipo());
insert into modalidade_ensino (select * from imp.fc_obtem_modalidade_ensino());
insert into programa_social (select * from imp.fc_obtem_programa_social());
insert into condicao_especial (select * from imp.fc_obtem_condicao_especial());
insert into atendimento_especial (select * from imp.fc_obtem_atendimento_especial());
insert into pais (select * from imp.fc_obtem_pais());
insert into estado (select * from imp.fc_obtem_estado());
insert into cidade (select * from imp.fc_obtem_cidade());
insert into fone_tipo (select * from imp.fc_obtem_fone_tipo());
insert into email_tipo (select * from imp.fc_obtem_email_tipo());

--select setval(pg_get_serial_sequence('pessoa', 'id'), (select max(id) from pessoa), true);
insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) ---------------------------@@@@@@@@@@@@@@@
	(select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa from imp.fc_obtem_pessoa_ifrs());

insert into pessoa_juridica (select * from imp.fc_obtem_pessoa_juridica_ifrs());
insert into acesso.cliente (select * from imp.fc_obtem_cliente_ifrs());

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PESSOA LOGIN UNICO

insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) ---------------------------@@@@@@@@@@@@@@@
(
	select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa 
	from imp.fc_obtem_pessoa_login_unico()
);


insert into pessoa_fisica 
(
	select * 
	from imp.fc_obtem_pessoa_fisica_login_unico()
)
on conflict (id)
do update 
set 
dt_nascimento = coalesce(pessoa_fisica.dt_nascimento, excluded.dt_nascimento)
where 
pessoa_fisica.id = excluded.id;


insert into pessoa_email (dh_alteracao, id_sessao_alt, id_pessoa, id_email_tipo, ed_email) 
(
	select dh_alteracao, id_sessao_alt, id_pessoa, id_email_tipo, ed_email 
	from imp.fc_obtem_pessoa_email_pessoal_login_unico()
)
on conflict (id_pessoa, id_email_tipo)
do update 
set
ed_email = coalesce(pessoa_email.ed_email, excluded.ed_email)
where 
pessoa_email.id_pessoa = excluded.id_pessoa and
pessoa_email.id_email_tipo = excluded.id_email_tipo;


insert into pessoa_fone_celular (dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular) 
(
	select dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular 
	from imp.fc_obtem_pessoa_fone_celular_login_unico()
)
on conflict (id_pessoa, id_fone_tipo)
do update
set
nr_ddd_celular = coalesce(pessoa_fone_celular.nr_ddd_celular, excluded.nr_ddd_celular),
nr_fone_celular = coalesce(pessoa_fone_celular.nr_fone_celular, excluded.nr_fone_celular)
where 
pessoa_fone_celular.id_pessoa = excluded.id_pessoa and
pessoa_fone_celular.id_fone_tipo = excluded.id_fone_tipo;

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PESSOA SISTEMAS

insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) ---------------------------@@@@@@@@@@@@@@@
(
	select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa 
	from imp.fc_obtem_pessoa_sistemas()
);


insert into pessoa_fisica 
(
	select * 
	from imp.fc_obtem_pessoa_fisica_sistemas()
)
on conflict (id)
do update 
set 
dt_nascimento = coalesce(pessoa_fisica.dt_nascimento, excluded.dt_nascimento)
where 
pessoa_fisica.id = excluded.id;


insert into pessoa_email (dh_alteracao, id_sessao_alt, id_pessoa, id_email_tipo, ed_email) 
(
	select dh_alteracao, id_sessao_alt, id_pessoa, id_email_tipo, ed_email 
	from imp.fc_obtem_pessoa_email_pessoal_sistemas()
)
on conflict (id_pessoa, id_email_tipo)
do update 
set
ed_email = coalesce(pessoa_email.ed_email, excluded.ed_email)
where 
pessoa_email.id_pessoa = excluded.id_pessoa and
pessoa_email.id_email_tipo = excluded.id_email_tipo;


insert into pessoa_fone_celular (dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular) 
(
	select dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular 
	from imp.fc_obtem_pessoa_fone_celular_sistemas()
)
on conflict (id_pessoa, id_fone_tipo)
do update
set
nr_ddd_celular = coalesce(pessoa_fone_celular.nr_ddd_celular, excluded.nr_ddd_celular),
nr_fone_celular = coalesce(pessoa_fone_celular.nr_fone_celular, excluded.nr_fone_celular)
where 
pessoa_fone_celular.id_pessoa = excluded.id_pessoa and
pessoa_fone_celular.id_fone_tipo = excluded.id_fone_tipo;


insert into pessoa_fone_fixo (dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_fixo, nr_fone_fixo) 
(
	select dh_alteracao, id_sessao_alt, id_pessoa, id_fone_tipo, nr_ddd_fixo, nr_fone_fixo 
	from imp.fc_obtem_pessoa_fone_fixo_sistemas()
)
on conflict (id_pessoa, id_fone_tipo)
do update
set
nr_ddd_fixo = coalesce(pessoa_fone_fixo.nr_ddd_fixo, excluded.nr_ddd_fixo),
nr_fone_fixo = coalesce(pessoa_fone_fixo.nr_fone_fixo, excluded.nr_fone_fixo)
where 
pessoa_fone_fixo.id_pessoa = excluded.id_pessoa and
pessoa_fone_fixo.id_fone_tipo = excluded.id_fone_tipo;


insert into pessoa_social (dh_alteracao, id_sessao_alt, id, nm_social) 
(
	select dh_alteracao, id_sessao_alt, id, nm_social 
	from imp.fc_obtem_pessoa_social_sistemas()
)
on conflict (id)
do update
set
nm_social = coalesce(pessoa_social.nm_social, excluded.nm_social)
where
pessoa_social.id = excluded.id;


insert into pessoa_filiacao (dh_alteracao, id_sessao_alt, id, nm_pai, nm_mae) 
(
	select dh_alteracao, id_sessao_alt, id, nm_pai, nm_mae 
	from imp.fc_obtem_pessoa_filiacao_sistemas()
)
on conflict (id)
do update
set
nm_pai = coalesce(pessoa_filiacao.nm_pai, excluded.nm_pai),
nm_mae = coalesce(pessoa_filiacao.nm_pai, excluded.nm_mae)
where
pessoa_filiacao.id = excluded.id;

/*
--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PESSOA SIA
insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) (select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa from imp.fc_obtem_pessoa_sia());
insert into pessoa_fisica (select * from imp.fc_obtem_pessoa_fisica_sia());
insert into pessoa_email (id_pessoa, id_email_tipo, ed_email) (select id_pessoa, id_email_tipo, ed_email from imp.fc_obtem_pessoa_email_pessoal_sia());
insert into pessoa_fone_celular (id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular) (select id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular from imp.fc_obtem_pessoa_fone_celular_sia());

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PESSOA SIG
insert into pessoa (dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa) (select dh_alteracao, id_pessoa_tipo, nr_cpf_cnpj, nm_pessoa from imp.fc_obtem_pessoa_sig());
insert into pessoa_fisica (select * from imp.fc_obtem_pessoa_fisica_sig());
insert into pessoa_email (id_pessoa, id_email_tipo, ed_email) (select id_pessoa, id_email_tipo, ed_email from imp.fc_obtem_pessoa_email_pessoal_sig());
insert into pessoa_fone_celular (id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular) (select id_pessoa, id_fone_tipo, nr_ddd_celular, nr_fone_celular from imp.fc_obtem_pessoa_fone_celular_sig());
*/

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% BASICO PROCESSO

insert into psi.processo_status (select * from imp.fc_obtem_processo_status());
insert into psi.processo_tipo (select * from imp.fc_obtem_processo_tipo());
insert into psi.sistema_cotas (select * from imp.fc_obtem_sistema_cotas());
insert into psi.sistema_cotas_item (select * from imp.fc_obtem_sistema_cotas_item());
insert into psi.banco (select * from imp.fc_obtem_banco());
insert into psi.banco_conta (select * from imp.fc_obtem_banco_conta());
insert into psi.banco_convenio_bb (select * from imp.fc_obtem_banco_convenio_bb());
insert into acesso.unidade (select * from imp.fc_obtem_unidade());
insert into psi.curso (select * from imp.fc_obtem_curso());
--select * from imp.fc_atualiza_codigo_curso();

insert into psi.turno (select * from imp.fc_obtem_turno());
insert into psi.modo_ingresso (select * from imp.fc_obtem_modo_ingresso());
insert into psi.opcao_ingresso (select * from imp.fc_obtem_opcao_ingresso());
insert into psi.modo_ingresso_opcao (select * from imp.fc_obtem_modo_ingresso_opcao());
insert into psi.modalidade (select * from imp.fc_obtem_modalidade());
insert into psi.atividade (select * from imp.fc_obtem_atividade());
insert into psi.resultado_categoria (select * from imp.fc_obtem_resultado_categoria());
insert into psi.resultado_status (select * from imp.fc_obtem_resultado_status());
insert into psi.fonte_informacao (select * from imp.fc_obtem_fonte_informacao());
insert into psi.fase (select * from imp.fc_obtem_fase());
insert into psi.prova (select * from imp.fc_obtem_prova());
insert into psi.materia (select * from imp.fc_obtem_materia());

insert into psi.prova_item (dh_alteracao, id_sessao_alt, id, id_prova, id_materia, id_materia_pai, od_apresentacao, vr_inicial, nr_questoes) -- coluna virtual
	(select dh_alteracao, id_sessao_alt, id, id_prova, id_materia, id_materia_pai, od_apresentacao, vr_inicial, nr_questoes from imp.fc_obtem_prova_item());
insert into psi.modelo_avaliacao (select * from imp.fc_obtem_modelo_avaliacao());
insert into psi.modelo_avaliacao_item (select * from imp.fc_obtem_modelo_avaliacao_item());
insert into psi.modo_gravacao_notas (select * from imp.fc_obtem_modo_gravacao_notas());
insert into psi.inscricao_status (select * from imp.fc_obtem_inscricao_status());
insert into psi.isencao_status (select * from imp.fc_obtem_isencao_status());
insert into psi.banca_hetident_status (select * from imp.fc_obtem_banca_hetident_status());

--%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%% PROCESSO SELETIVO

insert into psi.processo (select * from imp.fc_obtem_processo());
insert into psi.processo_complemento (select * from imp.fc_obtem_processo_complemento());
insert into psi.processo_conta (select * from imp.fc_obtem_processo_conta());
insert into psi.processo_edital (select * from imp.fc_obtem_processo_edital());
insert into psi.processo_cobranca (select * from imp.fc_obtem_processo_cobranca());
insert into psi.processo_isencao (select * from imp.fc_obtem_processo_isencao());
insert into psi.processo_cronograma (select * from imp.fc_obtem_cronograma());
insert into psi.processo_cronograma (select * from imp.fc_obtem_cronograma_v2());
insert into psi.chamada (select * from imp.fc_obtem_chamada());
insert into psi.processo_cronograma_chamada (select * from imp.fc_obtem_cronograma_chamada());
insert into psi.lancamento_bancario_comando (select * from imp.fc_obtem_lancamento_bancario_comando());
insert into psi.lancamento_bancario (select * from imp.fc_obtem_lancamento_bancario());
insert into psi.oferta_curso (select * from imp.fc_obtem_oferta_curso());
insert into psi.oferta_curso (select * from imp.fc_obtem_oferta_curso_v2());

insert into psi.oferta_curso_fase (select * from imp.fc_obtem_oferta_curso_fase());
insert into psi.oferta_curso_fase (select * from imp.fc_obtem_oferta_curso_fase_v2());
insert into psi.oferta_curso_sistema_cotas (select * from imp.fc_obtem_oferta_curso_sistema_cotas());
insert into psi.oferta_curso_cota (select * from imp.fc_obtem_oferta_curso_cota());
insert into psi.sorteio (select * from imp.fc_obtem_sorteio());
insert into psi.oferta_curso_peso (select * from imp.fc_obtem_oferta_curso_peso());
insert into psi.oferta_curso_opcao (select * from imp.fc_obtem_oferta_curso_opcao());
insert into psi.processo_modelo_avaliacao (select * from imp.fc_obtem_processo_modelo_avaliacao());
insert into psi.oferta_curso_modelo_avaliacao (select * from imp.fc_obtem_oferta_curso_modelo_avaliacao());
insert into psi.processo_gabarito (select * from imp.fc_obtem_processo_gabarito());
insert into psi.migracao_vagas (select * from imp.fc_obtem_migracao_vagas());
insert into psi.migracao_vagas_cota (select * from imp.fc_obtem_migracao_vagas_cota());