"""One-off converter: design/source/content/pregnancy_week_by_week.pdf -> assets/content (English).

Copies text faithfully (only joins PDF line-wraps). Run: python -I tool/pdf_to_content.py
Requires PyMuPDF (pip install pymupdf). Re-run only if the source PDF changes.
"""
import json
import os
import re
import sys

import pymupdf

SRC = 'design/source/content/pregnancy_week_by_week.pdf'
VERSION = '2026-12-01'
HEADS = {
    'Your baby this week': 'baby',
    'Changes you may notice': 'body',
    'Food and nutrition': 'food',
    'Check-ups and tests': 'checkups',
    'Healthy habits': 'healthy_habits',
    'A note about baby movements': 'movement',
    'Warning signs — get medical help': 'warning_signs_pregnancy',
    'A reassuring reminder': 'reassurance',
    'Myth or fact?': 'myths',
}
STAGES = {'Early pregnancy': 'early', 'Middle pregnancy': 'middle', 'Late pregnancy': 'late'}


def page_lines(page):
    out = []
    for line in page.get_text().split('\n'):
        line = line.rstrip()
        if not line.strip() or line.startswith('Pregnancy app content |') or re.fullmatch(r'Page \d+', line):
            continue
        out.append(line)
    return out


def join(lines):
    text = ''
    for line in lines:
        line = line.strip()
        if not text:
            text = line
        elif text.endswith('-') and not text.endswith(' -'):
            text += line
        else:
            text += ' ' + line
    return text.replace('’', "'")


def sections(lines, heads):
    result, cur, buf, pre = {}, None, [], []
    for line in lines:
        if line.strip() in heads:
            if cur:
                result[cur] = buf
            cur, buf = line.strip(), []
        elif cur:
            buf.append(line)
        else:
            pre.append(line)
    if cur:
        result[cur] = buf
    return pre, result


def bullets(lines):
    items, cur = [], []
    for line in lines:
        if line.startswith('•'):
            if cur:
                items.append(join(cur))
            cur = [line[1:].strip()]
        else:
            cur.append(line)
    if cur:
        items.append(join(cur))
    return items


def write(path, data):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, 'w', encoding='utf-8', newline='\n') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
        f.write('\n')


def main():
    doc = pymupdf.open(SRC)
    weeks, shared, movement = [], {}, {}
    for idx in range(2, 42):
        pre, sec = sections(page_lines(doc[idx]), HEADS)
        week = int(re.match(r'WEEK (\d+)', pre[0]).group(1))
        stage = STAGES[pre[1].split(' | ')[0]]
        texts = {HEADS[k]: join(v) for k, v in sec.items()}
        weeks.append({'week': week, 'stage': stage, 'baby': texts['baby'],
                      'body': texts['body'], 'checkups': texts['checkups']})
        for key in ('food', 'healthy_habits', 'warning_signs_pregnancy', 'reassurance', 'myths'):
            if shared.setdefault(key, texts[key]) != texts[key]:
                sys.exit(f'{key} differs on week {week}; cannot store as a shared block')
        band = 'movement_early' if week <= 19 else 'movement_starting' if week <= 23 else 'movement_monitor'
        if movement.setdefault(band, texts['movement']) != texts['movement']:
            sys.exit(f'movement text differs inside band {band} (week {week})')
    shared.update(movement)

    # Page 1: intro.
    intro_heads = ['What you will find each week', 'Important: How pregnancy weeks are counted', 'Please remember']
    pre, sec = sections(page_lines(doc[0]), set(intro_heads))
    intro = {
        'title': pre[0].strip(),
        'subtitle': pre[1].strip(),
        'contents_title': intro_heads[0],
        'contents': bullets(sec[intro_heads[0]]),
        'how_counted_title': intro_heads[1],
        'how_counted': join(sec[intro_heads[1]]),
        'remember_title': intro_heads[2],
        'remember': join(sec[intro_heads[2]]),
    }

    # Page 2: helpful tips for every week.
    tip_heads = ['Eat a variety of foods', 'Take supplements only as advised', 'Be careful with medicines',
                 'Keep moving safely', 'Keep your appointments', 'Vaccines', 'Sex and rest']
    tip_keys = ['eat_variety', 'supplements', 'medicines', 'moving_safely', 'appointments', 'vaccines',
                'sex_and_rest']
    pre, sec = sections(page_lines(doc[1]), set(tip_heads))
    tips = [{'key': k, 'title': h, 'body': join(sec[h])} for k, h in zip(tip_keys, tip_heads)]

    # Page 43: hospital list, labour signs, myths, clinical note.
    heads43 = ['When should I go to the hospital?', 'Labour signs near the due date', 'Common myths — simple facts',
               'For app developers: suggested home-page layout', 'Clinical and content note']
    _, sec = sections(page_lines(doc[42]), set(heads43))
    hosp = sec[heads43[0]]
    hospital = {'title': heads43[0], 'intro': hosp[0].strip(), 'items': bullets(hosp[1:])}
    myth_items = []
    for item in bullets(sec[heads43[2]]):
        m = re.match(r'Myth: (.*?) Fact: (.*)', item)
        myth_items.append({'myth': m.group(1), 'fact': m.group(2)})

    common = {'version': VERSION, 'source': os.path.basename(SRC), 'requires_clinician_review': True,
              'translation_reviewed': True}
    write('assets/content/weeks/en.json', {**common, 'weeks': weeks})
    write('assets/content/shared_blocks/en.json', {
        **common,
        'intro': intro,
        'blocks': shared,
        'tips_title': 'Helpful tips for every week',
        'tips': tips,
        'labour_signs_title': heads43[1],
        'labour_signs': join(sec[heads43[1]]),
        'clinical_note_title': heads43[4],
        'clinical_note': join(sec[heads43[4]]),
    })
    write('assets/content/myths/en.json', {**common, 'title': heads43[2], 'items': myth_items})
    # Consumed by hand into warning_signs/en.json (the PDF list is the "pregnancy" list).
    print(json.dumps(hospital, ensure_ascii=False, indent=2))
    print('weeks', len(weeks), 'shared', sorted(shared), 'tips', len(tips), 'myths', len(myth_items))


if __name__ == '__main__':
    main()
