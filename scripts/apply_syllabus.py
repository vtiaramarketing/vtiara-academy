#!/usr/bin/env python3
"""Apply a syllabus data module to src/data/content.json: replaces the lessons of every module that has syllabus data.
Usage: apply_syllabus.py <slug> <module-name>   (the module defines MODULES, REVISION_BANK)"""
import json, sys, importlib
sys.path.insert(0, __import__('os').path.dirname(__import__('os').path.abspath(__file__)))
slug, modname = sys.argv[1], sys.argv[2]
syl = importlib.import_module(modname)
P = '/home/claude/vtiara-academy/src/data/content.json'
d = json.load(open(P)); c = next(x for x in d['courses'] if x['slug'] == slug)
for n, m in enumerate(c['modules'], 1):
    if n not in syl.MODULES: continue
    ls = []
    for i, l in enumerate(syl.MODULES[n]['lessons']):
        tr = 'Key points:\n' + '\n'.join('- ' + k for k in l['key'])
        ls.append(dict(title=l['title'], minutes=l['minutes'], description=l.get('desc') or (syl.MODULES[n]['objectives'][0] if i == 0 else None), transcript=tr))
    m['lessons'] = ls
json.dump(d, open(P, 'w'), indent=2, ensure_ascii=False)
print(slug, sum(l['minutes'] for m in c['modules'] for l in m['lessons']) / 60, 'hours;', sum(len(m['lessons']) for m in c['modules']), 'lessons')
