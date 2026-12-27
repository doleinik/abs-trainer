create schema if not exists private;
revoke all on schema private from public, anon, authenticated;
create or replace function private.only_owner() returns trigger language plpgsql security definer set search_path = '' as $$
declare ok boolean;
begin
  select u.email_confirmed_at is not null into ok from auth.users u where u.id = new.id;
  if not found then return null; end if;
  if not ok then raise exception 'signups are disabled'; end if;
  if exists (select 1 from auth.users u where u.id <> new.id and u.email_confirmed_at is not null) then
    raise exception 'owner already exists';
  end if;
  return null;
end $$;
revoke all on function private.only_owner() from public, anon, authenticated;
-- deferred: the dashboard creates and confirms a user in one transaction, a public sign-up stays unconfirmed
create constraint trigger only_owner after insert on auth.users deferrable initially deferred for each row execute function private.only_owner();
