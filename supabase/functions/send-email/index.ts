// Edge Function: emails an in-app notification to its recipient.
// Called by the database (pg_net) right after public.notify() inserts a notification.
// Secrets (Supabase dashboard > Edge Functions > Secrets): SMTP_PASS (required).
// Optional: SMTP_HOST (smtp.hostinger.com), SMTP_PORT (465), SMTP_USER and MAIL_FROM (the sending mailbox), REPLY_TO, SITE_URL.
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
import nodemailer from 'npm:nodemailer@6';

const SITE = Deno.env.get('SITE_URL') ?? 'https://academy.vtiaraclinic.com';
const USER = Deno.env.get('SMTP_USER') ?? 'academy@vtiaraclinic.com';
const FROM = Deno.env.get('MAIL_FROM') ?? USER;
const REPLY_TO = Deno.env.get('REPLY_TO') ?? 'academy@vtiaraclinic.com';
const esc = (s: string) => s.replace(/[&<>"]/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]!));
const SKIP = /\.(demo|test|invalid|example|localhost)$/i;

const NAVY = '#0D2137', TEAL = '#1F7A99', GOLD = '#C9A227';

/** Friendly label and button text for each kind of notification. */
function kind(title: string): { eyebrow: string; cta: string } {
  const t = title.toLowerCase();
  if (t.includes('certificate')) return { eyebrow: 'Certificate', cta: 'View my certificate' };
  if (t.includes('enrol')) return { eyebrow: 'Enrolment', cta: 'View my course' };
  if (t.includes('assessment')) return { eyebrow: 'Assessment', cta: 'Go to my assessment' };
  if (t.includes('seat') || t.includes('booking') || t.includes('waitlist')) return { eyebrow: 'Academy session', cta: 'View my bookings' };
  if (t.includes('sign-off') || t.includes('practical')) return { eyebrow: 'Practical sign-off', cta: 'Review now' };
  return { eyebrow: 'Academy update', cta: 'Open the Academy' };
}

function html(title: string, body: string, link: string | null) {
  const k = kind(title);
  const btn = link
    ? `<table role="presentation" cellpadding="0" cellspacing="0" style="margin:28px 0 4px"><tr><td style="background:${NAVY};border-radius:999px"><a href="${esc(link)}" style="display:inline-block;padding:14px 30px;font-family:Arial,Helvetica,sans-serif;font-size:15px;font-weight:700;color:#ffffff;text-decoration:none">${k.cta} &rarr;</a></td></tr></table>`
    : '';
  const preheader = esc(body).slice(0, 110);
  return `<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><meta name="color-scheme" content="light"><title>${esc(title)}</title></head>
<body style="margin:0;padding:0;background:#EEF2F6">
<div style="display:none;max-height:0;overflow:hidden;opacity:0;color:#EEF2F6">${preheader}</div>
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" style="background:#EEF2F6"><tr><td align="center" style="padding:32px 12px">
  <table role="presentation" width="600" cellpadding="0" cellspacing="0" style="width:100%;max-width:600px;background:#ffffff;border-radius:18px;overflow:hidden;box-shadow:0 6px 24px rgba(13,33,55,0.08)">
    <tr><td style="height:6px;background:${NAVY};font-size:0;line-height:0">&nbsp;</td></tr>
    <tr><td style="height:3px;background:${GOLD};font-size:0;line-height:0">&nbsp;</td></tr>
    <tr><td align="center" style="padding:34px 32px 8px"><img src="${SITE}/logo.png" width="190" alt="VTIARA Training Academy" style="display:block;border:0;height:auto;max-width:190px"></td></tr>
    <tr><td style="padding:22px 44px 8px;font-family:Arial,Helvetica,sans-serif">
      <p style="margin:0 0 10px;font-size:12px;font-weight:700;letter-spacing:2.5px;text-transform:uppercase;color:${TEAL}">${esc(k.eyebrow)}</p>
      <h1 style="margin:0 0 14px;font-size:25px;line-height:1.3;font-weight:700;color:${NAVY}">${esc(title)}</h1>
      <p style="margin:0;font-size:16px;line-height:1.7;color:#3b4f63">${esc(body)}</p>
      ${btn}
    </td></tr>
    <tr><td style="padding:26px 44px 0"><div style="border-top:1px solid #E3E9EF;font-size:0;line-height:0">&nbsp;</div></td></tr>
    <tr><td style="padding:18px 44px 30px;font-family:Arial,Helvetica,sans-serif;font-size:13px;line-height:1.7;color:#6b7c8d">
      Need help? Write to <a href="mailto:academy@vtiaraclinic.com" style="color:${TEAL};text-decoration:none">academy@vtiaraclinic.com</a> or call <a href="tel:+916361347722" style="color:${TEAL};text-decoration:none">+91 63613 47722</a>.
    </td></tr>
    <tr><td style="background:${NAVY};padding:22px 44px;font-family:Arial,Helvetica,sans-serif;text-align:center">
      <p style="margin:0 0 6px;font-size:13px;font-weight:700;color:#ffffff;letter-spacing:0.5px">VTIARA Training Academy</p>
      <p style="margin:0;font-size:12px;line-height:1.6;color:#9fb2c4">The training academy of VTIARA Hair &amp; Skin Clinic<br>Indiranagar &middot; New BEL Road, Bangalore</p>
      <p style="margin:12px 0 0;font-size:11px;line-height:1.6;color:#7f93a6">You are receiving this because you have an account at <a href="${SITE}" style="color:#9fb2c4">academy.vtiaraclinic.com</a>. This is an automated message, please do not reply to it.</p>
    </td></tr>
  </table>
</td></tr></table></body></html>`;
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
      await t.sendMail({ from: `"VTIARA Training Academy" <${FROM}>`, replyTo: REPLY_TO, to, subject: `${n.title} | VTIARA Training Academy`, text: `${n.body ?? ''}${link ? `\n\n${link}` : ''}`, html: html(n.title, n.body ?? '', link) });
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
