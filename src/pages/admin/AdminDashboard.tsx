import { Link } from 'react-router-dom';
import { Award, CalendarDays, ClipboardCheck, GraduationCap, Inbox, MessageCircle, UserCheck, Users } from 'lucide-react';
import { useAuth } from '@/lib/auth';
import { backend, useQuery } from '@/lib/db';
import { ActionCard, Badge, Button, Empty, ErrorNote, PageHeader, Spinner, Stat, useAction, useToast } from '@/components/ui';
import { fmtDate, fmtTime, STATUS_LABEL, STATUS_TONE, waitingFor } from '@/lib/utils';
import TrainerDashboard from './TrainerDashboard';
import type { BatchAvailability, Certificate, Course, Enquiry, Enrolment, Lesson, LessonQuestion, PracticalAssessment, Profile } from '@/lib/types';

export default function AdminDashboard() {
  const { isAdmin } = useAuth();
  return isAdmin ? <AdminOverview /> : <TrainerDashboard />;
}

function AdminOverview() {
  const { user, isAdmin } = useAuth();
  const { busy, run } = useAction();
  const toast = useToast();
  const { data, loading, error, reload } = useQuery(async () => {
    await backend.rpc('sync_certificate_statuses').catch(() => {});
    const [enquiries, enrols, certs, batches, practicals, courses, profiles, questions, lessons] = await Promise.all([
      isAdmin ? backend.select<Enquiry>('enquiries') : Promise.resolve([] as Enquiry[]),
      backend.select<Enrolment>('course_enrolments'), backend.select<Certificate>('certificates'),
      backend.select<BatchAvailability>('v_batch_availability', { order: ['starts_on'] }),
      backend.select<PracticalAssessment>('practical_assessments'), backend.select<Course>('courses'), backend.select<Profile>('profiles'),
      backend.select<LessonQuestion>('lesson_questions', { order: ['created_at', true] }).catch(() => [] as LessonQuestion[]),
      backend.select<Lesson>('lessons').catch(() => [] as Lesson[]),
    ]);
    return { enquiries, enrols, certs, batches, practicals, courses, profiles, questions, lessons };
  }, []);
  if (loading) return <Spinner />;
  if (error || !data) return <ErrorNote message={error ?? 'Could not load dashboard'} />;
  const { enquiries, enrols, certs, batches, practicals, courses, profiles, questions, lessons } = data;
  const soon = certs.filter((c) => c.status === 'valid' && c.valid_until && Date.parse(c.valid_until) - Date.now() <= (courses.find((x) => x.id === c.course_id)?.expiry_reminder_days ?? 30) * 864e5).sort((a, z) => (a.valid_until ?? '').localeCompare(z.valid_until ?? ''));
  const remind = async () => { let n = 0; const ok = await run(async () => { n = Number(await backend.rpc<number>('send_certificate_expiry_reminders')) || 0; }); if (ok) { toast(n ? `${n} reminder${n === 1 ? '' : 's'} sent` : 'No new reminders were due'); reload(); } };
  const today = new Date().toISOString().slice(0, 10);
  const upcoming = batches.filter((b) => b.starts_on >= today && b.status !== 'cancelled').slice(0, 5);
  const pending = practicals.filter((p) => p.result === 'passed' && p.approval_status === 'pending');
  const waiting = enrols.filter((e) => ['assessment_unlocked', 'awaiting_approval'].includes(e.status));
  const requests = enrols.filter((e) => e.access_status === 'pending');
  const newEnquiries = enquiries.filter((e) => e.status === 'new');
  const openQuestions = questions.filter((q) => !q.answer);
  const nameOf = (id: string) => profiles.find((p) => p.id === id)?.full_name ?? 'Learner';
  const courseOf = (id: string) => courses.find((c) => c.id === id)?.title ?? '';
  const learnersEnrolled = new Set(enrols.map((e) => e.user_id)).size;
  const inTraining = enrols.filter((e) => e.access_status === 'active' && e.status !== 'certified').length;
  const totalToDo = openQuestions.length + requests.length + pending.length + newEnquiries.length;
  return (
    <>
      <PageHeader title={`Welcome, ${user?.profile?.full_name.split(' ')[0] ?? ''}`} subtitle={totalToDo ? `${totalToDo} thing${totalToDo === 1 ? '' : 's'} need${totalToDo === 1 ? 's' : ''} your attention today.` : 'Everything is up to date. Nothing is waiting for you.'} />

      <h2 className="mb-3 text-sm font-semibold uppercase tracking-wider text-navy/50">Needs your action</h2>
      <div className="grid gap-4 md:grid-cols-2 xl:grid-cols-4">
        <ActionCard urgent count={openQuestions.length} icon={<MessageCircle className="h-5 w-5" />} title="Learner questions" waitingText={`${openQuestions.length === 1 ? 'A learner is' : `${openQuestions.length} learners are`} waiting for an answer.`} doneText="All questions have been answered." to="/admin/support" cta="Answer questions" />
        <ActionCard urgent count={requests.length} icon={<UserCheck className="h-5 w-5" />} title="Enrolment requests" waitingText={`${requests.length === 1 ? 'A learner wants' : `${requests.length} learners want`} to join a course. Approve or reject.`} doneText="No requests waiting." to="/admin/enrolments" cta="Review requests" />
        <ActionCard urgent count={pending.length} icon={<ClipboardCheck className="h-5 w-5" />} title="Practical results to approve" waitingText={`${pending.length === 1 ? 'A learner has' : `${pending.length} learners have`} passed the practical and need${pending.length === 1 ? 's' : ''} your approval for the certificate.`} doneText="No practical results waiting." to="/admin/practicals" cta="Review and approve" />
        {isAdmin && <ActionCard urgent count={newEnquiries.length} icon={<Inbox className="h-5 w-5" />} title="New enquiries" waitingText={`${newEnquiries.length === 1 ? 'Someone has' : `${newEnquiries.length} people have`} asked about a course and not had a reply yet.`} doneText="Every enquiry has a reply." to="/admin/enquiries" cta="Reply to enquiries" />}
      </div>

      <h2 className="mb-3 mt-8 text-sm font-semibold uppercase tracking-wider text-navy/50">Academy at a glance</h2>
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <Stat label="Learners" hint="People enrolled in at least one course" value={learnersEnrolled} icon={<Users className="h-5 w-5" />} />
        <Stat label="Studying now" hint="Enrolments with access, not yet certified" value={inTraining} icon={<GraduationCap className="h-5 w-5" />} />
        <Stat label="Certificates in force" hint="Issued and not expired or revoked" value={certs.filter((c) => c.status === 'valid').length} tone="gold" icon={<Award className="h-5 w-5" />} />
        <Stat label="Upcoming batches" hint="Academy sessions that have not started" value={batches.filter((b) => b.starts_on >= today && b.status !== 'cancelled').length} icon={<CalendarDays className="h-5 w-5" />} />
      </div>

      <div className="mt-8 grid gap-5 lg:grid-cols-2">
        <div className="card lg:col-span-2">
          <div className="mb-1 flex items-center justify-between"><h2 className="font-semibold">Questions waiting for an answer</h2><Link to="/admin/support" className="text-sm font-semibold text-teal">Open all</Link></div>
          <p className="mb-3 text-xs text-navy/55">Learners ask these while studying a lesson. The oldest are shown first.</p>
          {openQuestions.length === 0 ? <p className="text-sm text-navy/55">No pending questions.</p> : (
            <ul className="divide-y divide-navy/5">{openQuestions.slice(0, 5).map((q) => { const l = lessons.find((x) => x.id === q.lesson_id); return (
              <li key={q.id} className="flex flex-wrap items-start justify-between gap-3 py-3 text-sm">
                <span className="min-w-0 flex-1"><strong>{nameOf(q.user_id)}</strong><span className="text-navy/55"> asked about </span>{l?.title ?? 'a lesson'}{l && <span className="text-navy/55"> · {courseOf(l.course_id)}</span>}
                  <span className="mt-1 block text-navy/80">“{q.question}”</span></span>
                <span className="flex items-center gap-3"><Badge tone={Date.now() - Date.parse(q.created_at) > 2 * 864e5 ? 'red' : 'gold'}>Asked {waitingFor(q.created_at)}</Badge><Link className="btn-outline btn-sm" to="/admin/support">Reply</Link></span>
              </li>); })}</ul>
          )}
        </div>
        <div className="card">
          <div className="mb-1 flex items-center justify-between"><h2 className="font-semibold">Practical results to approve</h2><Link to="/admin/practicals" className="text-sm font-semibold text-teal">Open</Link></div>
          <p className="mb-3 text-xs text-navy/55">The learner passed the practical. Your approval releases the certificate.</p>
          {pending.length === 0 ? <p className="text-sm text-navy/55">Nothing waiting for approval.</p> : <ul className="divide-y divide-navy/5">{pending.slice(0, 6).map((p) => { const e = enrols.find((x) => x.id === p.enrolment_id); return <li key={p.id} className="flex items-center justify-between py-2.5 text-sm"><span><strong>{nameOf(p.learner_id)}</strong><span className="block text-xs text-navy/55">{e ? courseOf(e.course_id) : ''}</span></span><Link className="btn-outline btn-sm" to={`/admin/practicals/${p.enrolment_id}`}>Review</Link></li>; })}</ul>}
        </div>
        <div className="card">
          <div className="mb-1 flex items-center justify-between"><h2 className="font-semibold">Upcoming batches</h2><Link to="/admin/batches" className="text-sm font-semibold text-teal">All batches</Link></div>
          <p className="mb-3 text-xs text-navy/55">The number shows seats booked out of seats available.</p>
          {upcoming.length === 0 ? <p className="text-sm text-navy/55">No upcoming batches.</p> : <ul className="divide-y divide-navy/5">{upcoming.map((b) => <li key={b.id} className="flex items-center justify-between gap-3 py-2.5 text-sm"><span className="min-w-0"><CalendarDays className="mr-1.5 inline h-4 w-4 text-teal" /><strong>{b.title}</strong><span className="block text-xs text-navy/55">{fmtDate(b.starts_on)} · {fmtTime(b.start_time)} · {b.branch_name}</span></span><Badge tone={b.seats_taken >= b.capacity ? 'red' : 'green'}>{b.seats_taken >= b.capacity ? 'Full' : `${b.seats_taken} of ${b.capacity} seats`}</Badge></li>)}</ul>}
        </div>
        {isAdmin && (
          <div className="card lg:col-span-2">
            <div className="mb-1 flex flex-wrap items-center justify-between gap-2"><h2 className="font-semibold">Certificates expiring soon</h2><Button className="btn-outline btn-sm" loading={busy} onClick={remind}>Send expiry reminders</Button></div>
            <p className="mb-3 text-xs text-navy/55">These learners will need to renew. Reminders go to the learner by notification.</p>
            {soon.length === 0 ? <p className="text-sm text-navy/55">No certificates are close to expiry.</p> : <ul className="divide-y divide-navy/5">{soon.slice(0, 8).map((c) => <li key={c.id} className="flex flex-wrap items-center justify-between gap-2 py-2.5 text-sm"><span><strong>{c.learner_name}</strong> · {c.course_title}</span><Badge tone="gold">Expires {fmtDate(c.valid_until)}</Badge></li>)}</ul>}
          </div>
        )}
        <div className="card lg:col-span-2">
          <h2 className="mb-1 font-semibold">Learners ready for the practical test</h2>
          <p className="mb-3 text-xs text-navy/55">They finished the online lessons and passed the knowledge test. The next step is a trainer-observed practical.</p>
          {waiting.length === 0 ? <Empty title="No one waiting" /> : <ul className="divide-y divide-navy/5">{waiting.slice(0, 8).map((e) => <li key={e.id} className="flex flex-wrap items-center justify-between gap-2 py-2.5 text-sm"><span><strong>{nameOf(e.user_id)}</strong> · {courseOf(e.course_id)}</span><span className="flex items-center gap-3"><Badge tone={STATUS_TONE[e.status]}>{STATUS_LABEL[e.status]}</Badge><Link className="font-semibold text-teal" to={`/admin/practicals/${e.id}`}>Open practical</Link></span></li>)}</ul>}
        </div>
      </div>
    </>
  );
}
