drop function if exists utl.fc_valida_email
(
    in p_ed_email character varying, 
    in p_fg_permite_nulo boolean
);

create or replace function utl.fc_valida_email
(
    in p_ed_email character varying, 
    in p_fg_permite_nulo boolean default false
)
returns boolean as
$$
declare
	
	v_ed_email character varying;
	
begin
    
	if p_fg_permite_nulo and p_ed_email is null then	
		return true;
	end if;
	
	select p_ed_email::utl.dm_email
	into v_ed_email;
	return true;	

exception
	when others then
		return false;
end;
$$ language plpgsql;

comment on function utl.fc_valida_email
(
	in p_ed_email character varying, 
    in p_fg_permite_nulo boolean
)
is 'Esta função tem por objetivo validar um E-mail.';

/*
select
utl.fc_valida_email('anderson.ant.oli@gmail.com', false),
utl.fc_valida_email('anderson.ant.oli@gmail. com', false),
utl.fc_valida_email('', true),
utl.fc_valida_email(null, true)
*/