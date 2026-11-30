import { useEffect, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import { backend } from '@/lib/db';
import { Button, ErrorNote, Field, Logo, PasswordInput, useAction } from '@/components/ui';
import { usePageMeta } from '@/lib/seo';

export default function ResetPassword() {
  usePageMeta('Set a new password', 'Choose a new password for your VTIARA Training Academy account.', { noindex: true });
  const nav = useNavigate();
  const { busy, run } = useAction();
  // A valid reset link signs the user in with a recovery session. Without one (link already used, expired,
  // or the page opened directly) the update can only fail, so say so instead of showing the form.
  const [link, setLink] = useState<'checking' | 'ok' | 'bad'>('checking');
  useEffect(() => {
    if (backend.mode === 'demo') { setLink('ok'); return; }
    let live = true;
    const hashErr = /error(_code)?=/.test(window.location.hash + window.location.search);
    const check = async () => { const u = hashErr ? null : await backend.auth.getUser(); if (live) setLink(u ? 'ok' : 'bad'); };
    const t = setTimeout(check, 700); // give Supabase a moment to read the token from the link
    return () => { live = false; clearTimeout(t); };
  }, []);
  const [pw, setPw] = useState(''); const [pw2, setPw2] = useState(''); const [err, setErr] = useState('');
  const submit = async (e: React.FormEvent) => {
    e.preventDefault(); setErr('');
    if (pw.length < 8) return setErr('Use at least 8 characters.');
    if (pw !== pw2) return setErr('The two passwords do not match.');
    const ok = await run(() => backend.auth.updatePassword(pw), 'Password updated');
    if (ok) nav('/app/dashboard', { replace: true });
  };
  if (link !== 'ok') {
    return (
      <div className="mx-auto flex min-h-[70vh] max-w-md flex-col justify-center px-4 py-12">
        <div className="mb-6 flex justify-center"><Logo /></div>
        <div className="card space-y-4 text-center">
          {link === 'checking' ? <p className="text-sm text-navy/65">Checking your reset link…</p> : (<>
            <h1 className="font-display text-2xl font-semibold">This link has expired</h1>
            <p className="text-sm text-navy/65">Reset links work once and expire soon. Email programs sometimes open the link before you do, which uses it up. Request a fresh link and open it right away.</p>
            <Link to="/forgot-password" className="btn-primary w-full">Get a new reset link</Link>
            <p className="text-sm"><Link to="/login" className="text-teal">Back to sign in</Link></p>
          </>)}
        </div>
      </div>
    );
  }
  return (
    <div className="mx-auto flex min-h-[70vh] max-w-md flex-col justify-center px-4 py-12">
      <div className="mb-6 flex justify-center"><Logo /></div>
      <form onSubmit={submit} className="card space-y-4">
        <h1 className="font-display text-2xl font-semibold">Set a new password</h1>
        <p className="text-sm text-navy/65">Open this page from the link in your reset email, then choose a new password.</p>
        {err && <ErrorNote message={err} />}
        <Field label="New password" htmlFor="np"><PasswordInput id="np" autoComplete="new-password" value={pw} onChange={(e) => setPw(e.target.value)} required /></Field>
        <Field label="Confirm password" htmlFor="np2"><PasswordInput id="np2" autoComplete="new-password" value={pw2} onChange={(e) => setPw2(e.target.value)} required /></Field>
        <Button className="btn-primary w-full" loading={busy} type="submit">Update password</Button>
        <p className="text-center text-sm"><Link to="/login" className="text-teal">Back to sign in</Link></p>
      </form>
    </div>
  );
}
