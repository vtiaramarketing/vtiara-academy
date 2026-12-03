# Shared helpers for the per-course syllabus data files.
CONFIRM = 'Your trainer will confirm'
def P(t): return ('p', t)
def H(t): return ('h', t)
def U(*x): return ('ul', list(x))
def O(*x): return ('ol', list(x))
def DD(do, dont): return ('dd', list(do), list(dont))
def BOX(label, t): return ('box', label, t)
def T(head, *rows): return ('tbl', list(head), [list(r) for r in rows])
def C(t): return ('p', f'{CONFIRM}: {t}')
def L(title, minutes, obj, blocks, activity, check, terms, key, desc=None):
    """key = reading key points shown in the learner app; check = [(q, a)]; terms = [(term, meaning)]"""
    return dict(title=title, minutes=minutes, obj=obj, blocks=blocks, activity=activity, check=check, terms=terms, key=key, desc=desc)
