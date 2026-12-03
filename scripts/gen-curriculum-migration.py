#!/usr/bin/env python3
"""Generate a migration that rebuilds the modules, lessons and PDF resources of the given courses from content.json
and /tmp/handouts-<slug>.json. Usage: gen-curriculum-migration.py out.sql slug [slug...]"""
import json, sys, uuid
out, slugs = sys.argv[1], sys.argv[2:]
d = json.load(open('/home/claude/vtiara-academy/src/data/content.json'))
q = lambda s: 'null' if s is None else "'" + str(s).replace("'", "''") + "'"
sql = ['-- Detailed curriculum and per-module study notes for: ' + ', '.join(slugs) + '. No learner is enrolled yet, so lessons are rebuilt. Safe to re-run.']
for slug in slugs:
    c = next(x for x in d['courses'] if x['slug'] == slug)
    res = {r['module_id_title']: r for r in json.load(open(f'/tmp/handouts-{slug}.json'))}
    sql.append(f"delete from public.course_modules where course_id = (select id from public.courses where slug='{slug}');")
    for mp, m in enumerate(c['modules'], 1):
        mid = str(uuid.uuid4())
        sql.append(f"insert into public.course_modules (id, course_id, title, position) select '{mid}', id, {q(m['title'])}, {mp} from public.courses where slug='{slug}';")
        for lp, l in enumerate(m['lessons'], 1):
            lid = str(uuid.uuid4())
            sql.append(f"insert into public.lessons (id, module_id, course_id, title, description, duration_min, transcript, lesson_type, content_status, is_published, position) select '{lid}', '{mid}', id, {q(l['title'])}, {q(l.get('description'))}, {l['minutes']}, {q(l['transcript'])}, 'text', 'published', true, {lp} from public.courses where slug='{slug}';")
            r = res.get(m['title'])
            if r: sql.append(f"insert into public.lesson_resources (lesson_id, title, kind, file_path) values ('{lid}', {q(r['pdf_title'])}, 'pdf', {q(r['file'])});")
    sql.append(f"update public.lessons set body = transcript where course_id = (select id from public.courses where slug='{slug}');")
open(out, 'w').write('\n'.join(sql) + '\n'); print(len(sql), 'statements', sum(len(s) for s in sql) // 1024, 'KB')
