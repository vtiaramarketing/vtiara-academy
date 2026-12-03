#!/usr/bin/env python3
"""Build one study-notes PDF per Common Core module from src/data/content.json (the programme content).
Needs Python playwright + Chrome. Output: public/resources/common-core/*.pdf and /tmp/handouts.json (module -> file)."""
import json, re, html, base64, sys
sys.path.insert(0, ROOT_DIR := __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
import importlib
SLUG = sys.argv[1] if len(sys.argv) > 1 else 'common-core'
_MODS = {'common-core': 'syllabus_data', 'housekeeping': 'syllabus_housekeeping', 'skin-therapist': 'syllabus_skin_therapist', 'staff-nurse': 'syllabus_staff_nurse', 'telecaller': 'syllabus_telecaller'}
_syl = importlib.import_module(_MODS[SLUG])
META = getattr(_syl, 'META', None)
SYL, REVISION_BANK = _syl.MODULES, _syl.REVISION_BANK
from playwright.sync_api import sync_playwright
ROOT = '/home/claude/vtiara-academy/'
OUT = ROOT + f'public/resources/{SLUG}/'
__import__('os').makedirs(OUT, exist_ok=True)
course = next(c for c in json.load(open(ROOT + 'src/data/content.json'))['courses'] if c['slug'] == SLUG)
CT = course['title']
A = course['assessment']
PREP = META['prep'] if META else ('Practise the hand hygiene steps and the 5 moments until you can do them without thinking.' if SLUG == 'common-core' else 'Practise the dilution, the cleaning order, the spill steps and the bin colours until you can do them without thinking.')
FLOW = META['flow'] if META else ('{FLOW}' if SLUG == 'common-core' else 'Practicals (dilution, timed room turnover, spill drill, waste sorting) are never skipped.')
FLOWTXT = 'Practicals (hand hygiene, PPE, waste sorting, fainting drill, branch walk-through) are never skipped.' if SLUG == 'common-core' else FLOW
logo = base64.b64encode(open(ROOT + 'public/logo.png', 'rb').read()).decode()
DISCLAIMER = re.search(r"DISCLAIMER\s*=\s*\n?\s*['\"`](.+?)['\"`]", open(ROOT + 'src/lib/utils.ts').read(), re.S)
disclaimer = DISCLAIMER.group(1) if DISCLAIMER else 'Training aid only.'
e = html.escape

def points(tr):
    out = []
    for ln in (tr or '').split('\n'):
        ln = ln.strip()
        if ln.startswith('- '): out.append(ln[2:].strip())
        elif ln and not ln.lower().startswith('key points'): out.append(ln)
    return out

CSS = """
@page { size: A4; margin: 16mm 18mm 20mm 18mm }
* { box-sizing: border-box }
body { font-family: 'Inter', Arial, sans-serif; color: #0D2137; font-size: 10.3pt; line-height: 1.55; font-weight: 400; color: #34495e; margin: 0 }
.top { background: #0D2137; height: 8px } .gold { background: #C9A227; height: 3px }
.wrap { padding: 0 }
header { display: flex; align-items: center; justify-content: space-between; padding: 14px 0 10px; border-bottom: 1px solid #E3E9EF }
header img { height: 38px } header .tag { font-size: 8.5pt; letter-spacing: 1.6px; text-transform: uppercase; color: #1F7A99; font-weight: 700 }
.eyebrow { margin: 22px 0 4px; font-size: 9pt; letter-spacing: 2px; text-transform: uppercase; color: #1F7A99; font-weight: 700 }
h1 { margin: 0 0 8px; font-size: 26pt; font-weight: 800; line-height: 1.2; color: #0D2137 }
.meta { display: flex; gap: 8px; flex-wrap: wrap; margin: 8px 0 16px }
.chip { background: #EEF2F6; border-radius: 99px; padding: 3px 12px; font-size: 9pt; font-weight: 600; color: #3b4f63 }
.outcome { border-left: 4px solid #C9A227; background: #FBF7E8; padding: 12px 16px; border-radius: 0 12px 12px 0; margin: 0 0 18px; break-inside: avoid }
.outcome b { display: block; font-size: 8.5pt; letter-spacing: 1.6px; text-transform: uppercase; color: #8a6d0b; margin-bottom: 3px }
.lesson { break-before: page; padding: 0 0 4px; margin: 0 0 14px } .lesson.short { break-before: auto; border: 1px solid #E3E9EF; border-radius: 14px; padding: 14px 18px 8px; break-inside: avoid; margin: 0 0 14px }
.lesson h2 { margin: 0 0 10px; padding-bottom: 8px; border-bottom: 2px solid #C9A227; font-size: 18pt; font-weight: 800; color: #0D2137; display: flex; gap: 10px; align-items: baseline }
.lesson h2 span.n { background: #0D2137; color: #fff; border-radius: 99px; font-size: 11pt; padding: 2px 12px; font-weight: 700 }
.lesson .min { margin-left: auto; white-space: nowrap; font-size: 9pt; color: #6b7c8d; font-weight: 500 }
ul { margin: 4px 0 8px 0; padding-left: 20px } li { margin: 4px 0 }
li::marker { color: #1F7A99 }
.practice { background: #E8F3F7; border-radius: 10px; padding: 8px 14px; margin: 6px 0 10px; font-size: 10.2pt }
.practice b, .practice strong { color: #1F7A99; text-transform: uppercase; font-size: 8.5pt; letter-spacing: 1.2px }
h3 { font-size: 13pt; font-weight: 800; margin: 18px 0 6px; padding: 3px 0 3px 10px; border-left: 4px solid #C9A227; background: #F4F7FA } .lesson h2 { break-after: avoid } h4 { font-size: 12.5pt; font-weight: 800; margin: 18px 0 6px; padding: 3px 0 3px 10px; border-left: 4px solid #C9A227; color: #0D2137; background: #F4F7FA; break-after: avoid } p { margin: 4px 0 8px } tr { break-inside: avoid } .obj { background: #F4F7FA; border-radius: 10px; padding: 8px 14px 4px; margin: 6px 0 8px; break-inside: avoid } .obj b { font-size: 8.5pt; letter-spacing: 1.2px; text-transform: uppercase; color: #3b4f63 } .box { border-left: 4px solid #1F7A99; background: #E8F3F7; padding: 8px 14px; border-radius: 0 10px 10px 0; margin: 8px 0; break-inside: avoid } .box b { color: #1F7A99; font-size: 8.5pt; letter-spacing: 1.2px; text-transform: uppercase; display: block } .dd { display: flex; gap: 12px; break-inside: avoid } .dd > div { flex: 1; border-radius: 10px; padding: 6px 12px; font-size: 10.2pt } .dd .do { background: #EAF6EE } .dd .dont { background: #FCEDED } .dd b { font-size: 8.5pt; letter-spacing: 1.2px; text-transform: uppercase } .qa td:first-child { width: 48% } .terms { font-size: 10pt; color: #3b4f63; margin: 6px 0 8px } ol { margin: 4px 0 8px; padding-left: 22px } ol li::marker { color: #1F7A99; font-weight: 700 }
table { border-collapse: collapse; width: 100%; font-size: 10pt; break-inside: avoid } td, th { border: 1px solid #D5DEE7; padding: 6px 10px; text-align: left } th { background: #EEF2F6; font-size: 9pt; text-transform: uppercase; letter-spacing: 1px }
.final { break-before: page; break-inside: avoid } .notes { margin-top: 12px; break-inside: avoid } .notes .line { border-bottom: 1px solid #C9D3DD; height: 24px }
.disc { margin-top: 10px; font-size: 8.5pt; color: #6b7c8d; border-top: 1px solid #E3E9EF; padding-top: 8px }
"""

def lesson_html(i, l):
    pts = points(l.get('transcript'))
    key = [p for p in pts if not p.lower().startswith('practice')]
    prac = [(lambda t: t[:1].upper() + t[1:])(re.sub(r'^practice:\s*', '', p, flags=re.I)) for p in pts if p.lower().startswith('practice')]
    h = f'<section class="lesson short"><h2><span class="n">{i}</span>{e(l["title"])}<span class="min">{l["minutes"]} min</span></h2>'
    if key: h += '<ul>' + ''.join(f'<li>{e(p)}</li>' for p in key) + '</ul>'
    for p in prac: h += f'<div class="practice"><b>Practice &nbsp;</b>{e(p)}</div>'
    return h + '</section>'


def blocks_html(blocks):
    h = ''
    for b in blocks:
        t = b[0]
        if t == 'p': h += f'<p>{e(b[1])}</p>'
        elif t == 'h': h += f'<h4>{e(b[1])}</h4>'
        elif t == 'ul': h += '<ul>' + ''.join(f'<li>{e(x)}</li>' for x in b[1]) + '</ul>'
        elif t == 'ol': h += '<ol>' + ''.join(f'<li>{e(x)}</li>' for x in b[1]) + '</ol>'
        elif t == 'box': h += f'<div class="box"><b>{e(b[1])}</b>{e(b[2])}</div>'
        elif t == 'dd': h += '<div class="dd"><div class="do"><b>Do</b><ul>' + ''.join(f'<li>{e(x)}</li>' for x in b[1]) + '</ul></div><div class="dont"><b>Do not</b><ul>' + ''.join(f'<li>{e(x)}</li>' for x in b[2]) + '</ul></div></div>'
        elif t == 'tbl': h += '<table><tr>' + ''.join(f'<th>{e(x)}</th>' for x in b[1]) + '</tr>' + ''.join('<tr>' + ''.join(f'<td>{e(c)}</td>' for c in r) + '</tr>' for r in b[2]) + '</table>'
    return h

def syllabus_lesson(i, l, d):
    h = f'<section class="lesson"><h2><span class="n">{i}</span>{e(l["title"])}<span class="min">{l["minutes"]} min</span></h2>'
    h += '<div class="obj"><b>You will be able to</b><ul>' + ''.join(f'<li>{e(x)}</li>' for x in d['obj']) + '</ul></div>'
    h += blocks_html(d['blocks'])
    if d.get('activity'): h += f'<div class="practice"><b>Activity &nbsp;</b>{e(d["activity"])}</div>'
    if d.get('check'): h += '<h4>Check yourself</h4><table class="qa"><tr><th>Question</th><th>Answer</th></tr>' + ''.join(f'<tr><td>{e(q)}</td><td>{e(a)}</td></tr>' for q, a in d['check']) + '</table>'
    if d.get('terms'): h += '<p class="terms"><b>Key terms:</b> ' + ' &nbsp;|&nbsp; '.join(f'<b>{e(t)}</b> ' + e(m) for t, m in d['terms']) + '</p>'
    return h + '</section>'

def module_front(n, m, d):
    h = f'<p>{e(d["intro"])}</p><div class="outcome"><b>By the end of this module you can</b><ul style="margin:4px 0 0">' + ''.join(f'<li>{e(x)}</li>' for x in d['objectives']) + '</ul></div>'
    h += '<h4>Session plan</h4><table><tr><th>Lesson</th><th style="width:80px">Time</th></tr>' + ''.join(f'<tr><td>{i}. {e(l["title"])}</td><td>{l["minutes"]} min</td></tr>' for i, l in enumerate(m['lessons'], 1)) + '</table>'
    return h

def module_end(d):
    return '<h3>Revision summary</h3><ul>' + ''.join(f'<li>{e(x)}</li>' for x in d['summary']) + '</ul>'

def page(n, title, hours, outcome, body, total, endhtml=''):
    return f"""<!doctype html><html><head><meta charset="utf-8"><style>{CSS}</style></head><body>
<header><img src="data:image/png;base64,{logo}" alt="VTIARA Training Academy"><span class="tag">{e(CT)} · Study notes</span></header>
<p class="eyebrow">Module {n} of {total}</p><h1>{e(title)}</h1>
<div class="meta"><span class="chip">{hours}</span><span class="chip">{e(CT)}</span><span class="chip">VTIARA Training Academy</span></div>
{f'<div class="outcome"><b>By the end of this module</b>{e(outcome)}</div>' if outcome else ''}
{body}
<div class="final">{endhtml}<div class="notes"><h3>My notes</h3>{'<div class="line"></div>'*8}</div>
<div class="notes"><h3>Questions for my trainer</h3>{'<div class="line"></div>'*4}</div></div>
<p class="disc">{e(disclaimer)}</p></body></html>"""

SCHED = META['sched'] if META else ('The course runs over 2.5 days: 6 hours + 5.5 hours + 4.5 hours.' if SLUG == 'common-core' else 'The course runs over 6 days: 16 hours of Common Core (taught first, with every VTIARA role) plus the 20 hours in this guide. Taught mostly through pictures and demonstrations, in Kannada, Hindi or the local language, with English terms for chemicals and equipment.')
mods = course['modules']; total = len(mods); files = []; parts = []
with sync_playwright() as pw:
    br = pw.chromium.launch(executable_path='/usr/bin/google-chrome', args=['--no-sandbox'])
    for n, m in enumerate(mods, 1):
        title = re.sub(r'^[A-Z]\d+\s+', '', m['title'])
        mins = sum(l['minutes'] for l in m['lessons']); hrs = mins / 60
        hours = (f'{hrs:g} hour' + ('s' if hrs != 1 else '')) + ' of training'
        outcome = next((l['description'] for l in m['lessons'] if l.get('description') and n < total), '')
        endhtml = ''
        if n < total and n in SYL:
            d = SYL[n]
            body = module_front(n, m, d) + ''.join(syllabus_lesson(i, l, dl) for i, (l, dl) in enumerate(zip(m['lessons'], d['lessons']), 1)); endhtml = module_end(d)
            outcome = ''
        else:
            body = ''.join(lesson_html(i, l) for i, l in enumerate(m['lessons'], 1)) if n < total else ''
        if n == total:
            l = m['lessons'][0]
            rules = course['pass_rules']; ck = course['checklist']
            body = f'<section class="lesson short"><h2>{e(l["title"])}<span class="min">{l["minutes"]} min</span></h2>' + ''.join(f'<p style="margin:4px 0 8px">{e(x)}</p>' for x in l['transcript'].split('\n') if x.strip()) + '</section>'
            body += f'<h3>To earn the {e(course["certificate_title"])} certificate</h3><ul>' + ''.join(f'<li>{e(x)}</li>' for x in course['requirements_text']) + '</ul>'
            body += f'<h3>{e(ck["title"])}</h3><p style="margin:0 0 8px">{e(ck["description"])} Items marked <b>critical</b> must all be met.</p><table><tr><th>Step</th><th style="width:70px">Critical</th></tr>' + ''.join(f'<tr><td>{e(it["label"])}</td><td>{"Yes" if it["critical"] else ""}</td></tr>' for it in ck['items']) + '</table>'
            body += f'<h3>How to prepare</h3><ul><li>Re-read your notes and the Revision summary at the end of Modules 1 to {total - 1}.</li><li>{PREP}</li><li>Use the practice questions below, then ask your trainer about anything you got wrong.</li><li>Rest well the night before and bring your ID badge.</li></ul>'
            body += '<h3>Practice questions (with answers)</h3><table class="qa"><tr><th>Question</th><th>Answer</th></tr>' + ''.join(f'<tr><td><i>{e(mo)}.</i> {e(q)}</td><td>{e(a)}</td></tr>' for mo, q, a in REVISION_BANK) + '</table>'
            body += f'<p class="terms">Practice questions are for revision. The real test has {A["num_questions"]} questions drawn from the whole course.</p>'
        parts.append((n, title, hours, body, endhtml))
        slug = re.sub(r'[^a-z0-9]+', '-', title.lower()).strip('-')[:48]
        fn = f'{SLUG}-module-{n}-{slug}.pdf'
        pg = br.new_page(); pg.set_content(page(n, title, hours, outcome, body, total, endhtml)); pg.wait_for_timeout(300)
        pg.pdf(path=OUT + fn, format='A4', print_background=True, margin={'top': '16mm', 'bottom': '18mm', 'left': '18mm', 'right': '18mm'},
               display_header_footer=True, header_template='<span></span>',
               footer_template=f'<div style="width:100%;font-size:8px;color:#6b7c8d;padding:0 18mm;display:flex;justify-content:space-between;font-family:Arial"><span>VTIARA Training Academy · {CT} · Module {n}</span><span>Page <span class="pageNumber"></span> of <span class="totalPages"></span></span></div>')
        pg.close(); files.append({'n': n, 'module_id_title': m['title'], 'file': f'/resources/{SLUG}/' + fn, 'pdf_title': f'Module {n} study notes (PDF)'})
        print(n, fn)

    # ---- one combined trainer syllabus PDF
    TOUT = ROOT + 'docs/'
    import os; os.makedirs(TOUT, exist_ok=True)
    A = course['assessment']
    cover = f"""<section class="cover"><img src="data:image/png;base64,{logo}" alt="VTIARA Training Academy" style="height:64px"><p class="eyebrow" style="margin-top:90px">Trainer syllabus</p><h1 style="font-size:36pt;line-height:1.1">{e(course['title'])}</h1><p style="font-size:14pt;color:#1F7A99;margin:6px 0 24px">{e(course['duration_label'])} &nbsp;·&nbsp; {len(mods)} modules &nbsp;·&nbsp; {sum(len(m['lessons']) for m in mods)} lessons</p><p style="max-width:140mm;font-size:11.5pt">{e(course['overview'])}</p><p style="margin-top:40px;font-size:9pt;color:#6b7c8d">Draft for review by the Academy Head and Medical Advisor. Items marked "Your trainer will confirm" are filled in per branch.</p></section>"""
    rows = ''.join(f'<tr><td>{n}</td><td>{e(t)}</td><td>{e(h.replace(" of training", ""))}</td></tr>' for n, t, h, _, _ in parts)
    overview = f"""<section class="mod"><p class="eyebrow">Programme overview</p><h1>How the {sum(l["minutes"] for m in mods for l in m["lessons"]) // 60} hours run</h1>
<h4>Who it is for</h4><p>{e(course['audience'])}</p>
<h4>Entry requirements</h4><ul>{''.join(f'<li>{e(x)}</li>' for x in course['eligibility'])}</ul>
<h4>What learners can do at the end</h4><ul>{''.join(f'<li>{e(x)}</li>' for x in course['outcomes'])}</ul>
<h4>Modules</h4><table><tr><th style="width:50px">No.</th><th>Module</th><th style="width:110px">Hours</th></tr>{rows}</table>
<h4>Schedule</h4><p>{SCHED} Languages: {e(', '.join(course['languages']))}. Learning modes: classroom sessions, demonstrations, role-play and a short quiz.</p>
<h4>To earn the {e(course['certificate_title'])} certificate</h4><ul>{''.join(f'<li>{e(x)}</li>' for x in course['requirements_text'])}</ul>
<p>Certificate validity: {course['validity_months']} months. Knowledge test: {A['num_questions']} questions, {A['time_limit_min']} minutes, pass mark {A['pass_mark']}%; a learner below the pass mark revises with the trainer and retakes after {A['retake_after_days']} days. Trainer approval is required.</p>
<h4>How to use this guide</h4><ul><li>Each lesson has objectives, notes to teach from, an activity and self-check questions with answers.</li><li>Read the notes, run the activity, then ask the self-check questions out loud before moving on.</li><li>Fill in every "Your trainer will confirm" item for your branch before the first session.</li><li>Keep to the time in each session plan. {FLOWTXT}</li><li>Clinical content here is a training aid. Staff never diagnose or prescribe.</li></ul></section>"""
    mods_html = ''.join(f'<section class="mod"><p class="eyebrow">Module {n} of {total}</p><h1>{e(t)}</h1><div class="meta"><span class="chip">{h.replace(" of training", "")}</span></div>{b}{en}</section>' for n, t, h, b, en in parts)
    doc = f"""<!doctype html><html><head><meta charset="utf-8"><style>{CSS} .mod {{ break-before: page }} .cover {{ break-after: page; padding-top: 30mm }}</style></head><body>{cover}{overview}{mods_html}<p class="disc">{e(disclaimer)}</p></body></html>"""
    pg = br.new_page(); pg.set_content(doc); pg.wait_for_timeout(500)
    tfile = TOUT + (META['trainer_file'] if META else ('VTIARA-Common-Core-Trainer-Syllabus.pdf' if SLUG == 'common-core' else 'VTIARA-Housekeeping-Trainer-Syllabus.pdf'))
    pg.pdf(path=tfile, format='A4', print_background=True, margin={'top': '16mm', 'bottom': '18mm', 'left': '18mm', 'right': '18mm'},
           display_header_footer=True, header_template='<span></span>',
           footer_template='<div style="width:100%;font-size:8px;color:#6b7c8d;padding:0 18mm;display:flex;justify-content:space-between;font-family:Arial"><span>VTIARA Training Academy · '+CT+' · Trainer syllabus</span><span>Page <span class="pageNumber"></span> of <span class="totalPages"></span></span></div>')
    pg.close(); print('trainer', tfile)
    br.close()
json.dump(files, open(f'/tmp/handouts-{SLUG}.json', 'w'), indent=1)
