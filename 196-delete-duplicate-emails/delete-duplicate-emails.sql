delete from person p
where exists (
    select 1 from person q
    where p.email = q.email
    and p.id > q.id);