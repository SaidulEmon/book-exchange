create table books (
  id bigint generated always as identity primary key,
  title text not null,
  course text not null,
  cond text not null,
  type text not null check (type in ('Sell','Swap','Donate')),
  price int,
  contact text not null,
  taken boolean not null default false,
  secret text not null
);

alter table books enable row level security;
create policy "read books" on books for select to anon using (true);
create policy "add books" on books for insert to anon with check (true);

revoke all on books from anon, authenticated;
grant select (id,title,course,cond,type,price,contact,taken) on books to anon;
grant insert (title,course,cond,type,price,contact,secret) on books to anon;

create function set_taken(book_id bigint, code text, value boolean)
returns void language sql security definer set search_path = public as
$$ update books set taken = value where id = book_id and secret = code $$;
