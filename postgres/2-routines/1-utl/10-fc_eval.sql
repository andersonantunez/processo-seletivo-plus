drop function if exists utl.fc_eval
(
	in p_sq_entrada text
);

create or replace function utl.fc_eval
(
	in p_sq_entrada text
)
returns setof record
as
$$
begin
    return query execute p_sq_entrada;
end
$$ language plpgsql;

comment on function utl.fc_eval
(
	in p_sq_entrada text
)
is 'Esta função tem por objetivo executar uma instrução SQL.';