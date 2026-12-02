-- Reminds booked learners the day before their academy session, including the practical when the course has one.
create or replace function public.send_session_reminders() returns int
language plpgsql security definer set search_path = '' as $$
declare r record; n int := 0;
begin
  if auth.uid() is not null and not public.is_admin() then raise exception 'Admins only'; end if;
  for r in
    select bb.id, bb.user_id, b.title, b.starts_on, b.start_time, b.location, co.requires_practical
    from public.batch_bookings bb
    join public.batches b on b.id = bb.batch_id
    join public.courses co on co.id = b.course_id
    where bb.status = 'booked' and b.status <> 'cancelled' and b.starts_on = current_date + 1
      and not exists (select 1 from public.notifications nt where nt.user_id = bb.user_id and nt.title = 'Academy session tomorrow' and nt.body like b.title || '%' and nt.created_at::date = current_date)
  loop
    perform public.notify(r.user_id, 'Academy session tomorrow',
      r.title || ' starts ' || to_char(r.starts_on,'DD Mon YYYY') || ' at ' || to_char(r.start_time,'HH12:MI AM') || coalesce(' at ' || r.location, '') || '. Arrive 15 minutes early.' ||
      case when r.requires_practical then ' Your practical assessment is done in person at this session.' else '' end, '/app/bookings');
    n := n + 1;
  end loop;
  return n;
end $$;
revoke execute on function public.send_session_reminders() from public, anon;
grant execute on function public.send_session_reminders() to authenticated;

-- Runs every morning at 9:30 IST (04:00 UTC).
create extension if not exists pg_cron;
select cron.unschedule('session-reminders') where exists (select 1 from cron.job where jobname = 'session-reminders');
select cron.schedule('session-reminders', '0 4 * * *', 'select public.send_session_reminders()');
