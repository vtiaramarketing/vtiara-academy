#!/usr/bin/env python3
"""Build one study-notes PDF per Common Core module from src/data/content.json (the programme content).
Needs Python playwright + Chrome. Output: public/resources/common-core/*.pdf and /tmp/handouts.json (module -> file)."""
import json, re, html, base64, sys
from playwright.sync_api import sync_playwright
ROOT = '/home/claude/vtiara-academy/'
OUT = ROOT + 'public/resources/common-core/'
course = json.load(open(ROOT + 'src/data/content.json'))['courses'][0]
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
@page { size: A4; margin: 0 }
* { box-sizing: border-box }
body { font-family: 'Inter', Arial, sans-serif; color: #0D2137; font-size: 11pt; line-height: 1.55; margin: 0 }
.top { background: #0D2137; height: 8px } .gold { background: #C9A227; height: 3px }
.wrap { padding: 0 }
header { display: flex; align-items: center; justify-content: space-between; padding: 14px 0 10px; border-bottom: 1px solid #E3E9EF }
header img { height: 38px } header .tag { font-size: 8.5pt; letter-spacing: 1.6px; text-transform: uppercase; color: #1F7A99; font-weight: 700 }
.eyebrow { margin: 22px 0 4px; font-size: 9pt; letter-spacing: 2px; text-transform: uppercase; color: #1F7A99; font-weight: 700 }
h1 { margin: 0 0 8px; font-size: 24pt; line-height: 1.2; color: #0D2137 }
.meta { display: flex; gap: 8px; flex-wrap: wrap; margin: 8px 0 16px }
.chip { background: #EEF2F6; border-radius: 99px; padding: 3px 12px; font-size: 9pt; font-weight: 600; color: #3b4f63 }
.outcome { border-left: 4px solid #C9A227; background: #FBF7E8; padding: 12px 16px; border-radius: 0 12px 12px 0; margin: 0 0 18px; break-inside: avoid }
.outcome b { display: block; font-size: 8.5pt; letter-spacing: 1.6px; text-transform: uppercase; color: #8a6d0b; margin-bottom: 3px }
.lesson { border: 1px solid #E3E9EF; border-radius: 14px; padding: 14px 18px 8px; margin: 0 0 14px; break-inside: avoid }
.lesson h2 { margin: 0 0 6px; font-size: 13.5pt; color: #0D2137; display: flex; gap: 10px; align-items: baseline }
.lesson h2 span.n { background: #0D2137; color: #fff; border-radius: 99px; font-size: 9pt; padding: 1px 9px; font-weight: 700 }
.lesson .min { margin-left: auto; font-size: 9pt; color: #6b7c8d; font-weight: 500 }
ul { margin: 4px 0 8px 0; padding-left: 20px } li { margin: 4px 0 }
li::marker { color: #1F7A99 }
.practice { background: #E8F3F7; border-radius: 10px; padding: 8px 14px; margin: 6px 0 10px; font-size: 10.2pt }
.practice b { color: #1F7A99; text-transform: uppercase; font-size: 8.5pt; letter-spacing: 1.2px }
h3 { font-size: 11pt; margin: 18px 0 6px }
table { border-collapse: collapse; width: 100%; font-size: 10pt; break-inside: avoid } td, th { border: 1px solid #D5DEE7; padding: 6px 10px; text-align: left } th { background: #EEF2F6; font-size: 9pt; text-transform: uppercase; letter-spacing: 1px }
.notes { margin-top: 12px; break-inside: avoid } .notes .line { border-bottom: 1px solid #C9D3DD; height: 24px }
.disc { margin-top: 10px; font-size: 8.5pt; color: #6b7c8d; border-top: 1px solid #E3E9EF; padding-top: 8px }
"""

def lesson_html(i, l):
    pts = points(l.get('transcript'))
    key = [p for p in pts if not p.lower().startswith('practice')]
    prac = [(lambda t: t[:1].upper() + t[1:])(re.sub(r'^practice:\s*', '', p, flags=re.I)) for p in pts if p.lower().startswith('practice')]
    h = f'<section class="lesson"><h2><span class="n">{i}</span>{e(l["title"])}<span class="min">{l["minutes"]} min</span></h2>'
    if key: h += '<ul>' + ''.join(f'<li>{e(p)}</li>' for p in key) + '</ul>'
    for p in prac: h += f'<div class="practice"><b>Practice &nbsp;</b>{e(p)}</div>'
    return h + '</section>'

def page(n, title, hours, outcome, body, total):
    return f"""<!doctype html><html><head><meta charset="utf-8"><style>{CSS}</style></head><body>
<div class="top"></div><div class="gold"></div>
<header><img src="data:image/png;base64,{logo}" alt="VTIARA Training Academy"><span class="tag">Common Core Training · Study notes</span></header>
<p class="eyebrow">Module {n} of {total}</p><h1>{e(title)}</h1>
<div class="meta"><span class="chip">{hours}</span><span class="chip">Common Core Training</span><span class="chip">VTIARA Training Academy</span></div>
{f'<div class="outcome"><b>By the end of this module</b>{e(outcome)}</div>' if outcome else ''}
{body}
<div class="notes"><h3>My notes</h3>{'<div class="line"></div>'*(3 if n in (4, 7) else 5)}</div>
<div class="notes"><h3>Questions for my trainer</h3>{'<div class="line"></div>'*2}</div>
<p class="disc">{e(disclaimer)}</p></body></html>"""

mods = course['modules']; total = len(mods); files = []
with sync_playwright() as pw:
    br = pw.chromium.launch(executable_path='/usr/bin/google-chrome', args=['--no-sandbox'])
    for n, m in enumerate(mods, 1):
        title = re.sub(r'^C\d+\s+', '', m['title'])
        mins = sum(l['minutes'] for l in m['lessons']); hrs = mins / 60
        hours = (f'{hrs:g} hour' + ('s' if hrs != 1 else '')) + ' of training'
        outcome = next((l['description'] for l in m['lessons'] if l.get('description') and n < total), '')
        body = ''.join(lesson_html(i, l) for i, l in enumerate(m['lessons'], 1)) if n < total else ''
        if n == total:
            l = m['lessons'][0]
            rules = course['pass_rules']; ck = course['checklist']
            body = f'<section class="lesson"><h2>{e(l["title"])}<span class="min">{l["minutes"]} min</span></h2>' + ''.join(f'<p style="margin:4px 0 8px">{e(x)}</p>' for x in l['transcript'].split('\n') if x.strip()) + '</section>'
            body += '<h3>To earn the Common Core certificate</h3><ul>' + ''.join(f'<li>{e(x)}</li>' for x in course['requirements_text']) + '</ul>'
            body += f'<h3>{e(ck["title"])}</h3><p style="margin:0 0 8px">{e(ck["description"])} Items marked <b>critical</b> must all be met.</p><table><tr><th>Step</th><th style="width:70px">Critical</th></tr>' + ''.join(f'<tr><td>{e(it["label"])}</td><td>{"Yes" if it["critical"] else ""}</td></tr>' for it in ck['items']) + '</table>'
        slug = re.sub(r'[^a-z0-9]+', '-', title.lower()).strip('-')[:48]
        fn = f'common-core-module-{n}-{slug}.pdf'
        pg = br.new_page(); pg.set_content(page(n, title, hours, outcome, body, total)); pg.wait_for_timeout(300)
        pg.pdf(path=OUT + fn, format='A4', print_background=True, margin={'top': '16mm', 'bottom': '18mm', 'left': '18mm', 'right': '18mm'},
               display_header_footer=True, header_template='<span></span>',
               footer_template=f'<div style="width:100%;font-size:8px;color:#6b7c8d;padding:0 18mm;display:flex;justify-content:space-between;font-family:Arial"><span>VTIARA Training Academy · Common Core · Module {n}</span><span>Page <span class="pageNumber"></span> of <span class="totalPages"></span></span></div>')
        pg.close(); files.append({'n': n, 'module_id_title': m['title'], 'file': '/resources/common-core/' + fn, 'pdf_title': f'Module {n} study notes (PDF)'})
        print(n, fn)
    br.close()
json.dump(files, open('/tmp/handouts.json', 'w'), indent=1)
