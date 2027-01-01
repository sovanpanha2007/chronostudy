-- A scheduled GitHub job calls this with the publishable key so the Free plan
-- project sees a real, successful query and is not paused. It reads no data.
create function public.keep_alive()
returns boolean
language sql
stable
set search_path = ''
as $$ select true $$;

revoke all on function public.keep_alive() from public, authenticated;
grant execute on function public.keep_alive() to anon;
