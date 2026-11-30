-- Email every in-app notification via the send-email Edge Function (SMTP from academy@vtiaraclinic.com).
create extension if not exists pg_net with schema extensions;

alter table public.notifications add column if not exists emailed_at timestamptz;

create or replace function public.notify(p_user uuid, p_title text, p_body text, p_link text default null)
returns void language plpgsql security definer set search_path = '' as $$
declare v_id uuid;
begin
  insert into public.notifications (user_id, title, body, link) values (p_user, p_title, p_body, p_link) returning id into v_id;
  begin
    perform net.http_post(
      url := 'https://pbjydsdyslnxjueoosdk.supabase.co/functions/v1/send-email',
      headers := '{"Content-Type":"application/json"}'::jsonb,
      body := jsonb_build_object('id', v_id));
  exception when others then
    null; -- email must never block the action that raised the notification
  end;
end $$;
