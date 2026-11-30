// Edge Function: emails an in-app notification to its recipient.
// Called by the database (pg_net) right after public.notify() inserts a notification.
// Secrets (Supabase dashboard > Edge Functions > Secrets): SMTP_PASS (required).
// Optional: SMTP_HOST (smtp.hostinger.com), SMTP_PORT (465), SMTP_USER and MAIL_FROM (academy@vtiaraclinic.com), SITE_URL.
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
import nodemailer from 'npm:nodemailer@6';

const SITE = Deno.env.get('SITE_URL') ?? 'https://academy.vtiaraclinic.com';
const USER = Deno.env.get('SMTP_USER') ?? 'academy@vtiaraclinic.com';
const FROM = Deno.env.get('MAIL_FROM') ?? USER;
const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!));
const SKIP = /\.(demo|test|invalid|example|localhost)$/i;

function html(title: string, body: string, link: string | null) {
  const btn = link ? `<p style="margin:24px 0 0"><a href="${esc(link)}" style="background:#0D2137;color:#fff;text-decoration:none;font-weight:700;padding:12px 22px;border-radius:999px;display:inline-block">Open in the Academy</a></p>` : '';
  return `<!doctype html><html><body style="margin:0;background:#F3F6F9;font-family:Arial,Helvetica,sans-serif;color:#0D2137">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr><td align="center" style="padding:28px 12px">
<table role="presentation" width="560" style="max-width:560px;background:#fff;border-radius:16px;overflow:hidden">
<tr><td style="background:#0D2137;padding:20px 28px;color:#fff;font-size:18px;font-weight:700">VTIARA Training Academy</td></tr>
<tr><td style="padding:28px"><h1 style="margin:0 0 12px;font-size:21px">${esc(title)}</h1><p style="margin:0;font-size:15px;line-height:1.6;color:#33485c">${esc(body)}</p>${btn}</td></tr>
<tr><td style="padding:16px 28px;background:#F8FAFC;font-size:12px;color:#6b7c8d">You are receiving this because you have an account at VTIARA Training Academy. Please do not reply to this message. Questions: manager@vtiaraclinic.com</td></tr>
</table></td></tr></table></body></html>`;
}

Deno.serve(async (req) => {
  try {
    const { id } = await req.json();
    if (!id || typeof id !== 'string') return new Response('bad request', { status: 400 });
    const admin = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!);
    // claim the row so a notification is never emailed twice
    const { data: n } = await admin.from('notifications').update({ emailed_at: new Date().toISOString() }).eq('id', id).is('emailed_at', null).select('user_id,title,body,link').maybeSingle();
    if (!n) return new Response('already sent or not found', { status: 200 });
    const { data: u } = await admin.auth.admin.getUserById(n.user_id);
    const to = u?.user?.email;
    if (!to || SKIP.test(to)) return new Response('skipped', { status: 200 });
    const pass = Deno.env.get('SMTP_PASS');
    if (!pass) { await admin.from('notifications').update({ emailed_at: null }).eq('id', id); return new Response('SMTP_PASS not set', { status: 500 }); }
    const link = n.link ? (n.link.startsWith('http') ? n.link : SITE + n.link) : null;
    const t = nodemailer.createTransport({ host: Deno.env.get('SMTP_HOST') ?? 'smtp.hostinger.com', port: Number(Deno.env.get('SMTP_PORT') ?? 465), secure: Number(Deno.env.get('SMTP_PORT') ?? 465) === 465, auth: { user: USER, pass } });
    try {
      await t.sendMail({ from: `"VTIARA Training Academy" <${FROM}>`, to, subject: n.title, text: `${n.body ?? ''}${link ? `\n\n${link}` : ''}`, html: html(n.title, n.body ?? '', link) });
    } catch (e) {
      await admin.from('notifications').update({ emailed_at: null }).eq('id', id);
      console.error('send failed', (e as Error).message);
      return new Response('send failed', { status: 502 });
    }
    return new Response('sent', { status: 200 });
  } catch (e) {
    console.error(e);
    return new Response('error', { status: 500 });
  }
});
