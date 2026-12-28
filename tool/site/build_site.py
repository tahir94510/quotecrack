#!/usr/bin/env python3
"""Builds the website in pages/: seven languages, six pages each, no framework.

    python3 tool/site/build_site.py            (needs fonttools, brotli, Pillow)

The words live in tool/site/text/<lang>.py. Setting names and book titles are
read from the app's own lib/l10n files and the letter counts from its quotes, so
the site cannot drift away from the game. Everything written here is committed;
CI only copies pages/ next to the web build (/app/).

Addresses that must never move: / , privacy.html (compiled into the app and set
in Play Console), delete.html (Play Console), app-ads.txt.

Screens: STORE_DEVICE=site STORE_OUT=<dir> STORE_LANG=<lang> flutter test
test/preview/store_shots_test.dart --tags preview, then pass --screens <dir>.
"""
import argparse
import collections
import glob
import html
import importlib.util
import json
import random
import re
import unicodedata
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
OUT = ROOT / 'pages'
SITE = 'https://tahir94510.github.io/quotecrack/'
PLAY = 'https://play.google.com/store/apps/details?id=io.github.tahir94510.quotecrack'
MAIL = 'tahir94510@gmail.com'
DATE = '2026-12-28'
LANGS = ['en', 'tr', 'es', 'de', 'fr', 'it', 'pt']
NAMES = dict(en='English', tr='Türkçe', es='Español', de='Deutsch',
             fr='Français', it='Italiano', pt='Português')
OG_LOCALE = dict(en='en_US', tr='tr_TR', es='es_ES', de='de_DE', fr='fr_FR',
                 it='it_IT', pt='pt_BR')
HINT = dict(tr='Bu site Türkçe de var', es='Este sitio también está en español',
            de='Diese Seite gibt es auch auf Deutsch', fr='Ce site existe aussi en français',
            it='Questo sito è disponibile anche in italiano',
            pt='Este site também está em português')
# Front page puzzle, guide puzzle.
PUZZLES = dict(en=('hum-023', 'hum-018'), tr=('tr-x014', 'tr-n019'),
               es=('es-009', 'es-155'), de=('de-001', 'de-025'),
               fr=('fr-101', 'fr-023'), it=('it-001', 'it-020'),
               pt=('pt-151', 'pt-001'))
BOOKS = [  # ARB name, cloth, foil, height in px (lib/ui/theme/book_style.dart)
    ('Beginner', '#3F6B4C', '#F3E7CC', 236), ('Casual', '#7A4A33', '#F3E7CC', 214),
    ('Skilled', '#2C4A72', '#E8C77A', 246), ('Expert', '#7B2B30', '#E8C77A', 226),
    ('ShortSweet', '#9A4B6B', '#F3E7CC', 204), ('Proverbs', '#9C4A24', '#F3E7CC', 240),
    ('Wisdom', '#3E3A6B', '#E8C77A', 220), ('Literature', '#1F4A3F', '#E8C77A', 250),
    ('Wit', '#1E6A73', '#F3E7CC', 208), ('Classics', '#23242B', '#E8C77A', 232),
    ('Inspire', '#8C2F45', '#E8C77A', 218)]
SCREENS = ['puzzle', 'hints', 'evening']


def load_text(lang):
    spec = importlib.util.spec_from_file_location(lang, HERE / 'text' / f'{lang}.py')
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod.T


def load_quotes(lang):
    base = ROOT / 'assets/data/quotes'
    files = glob.glob(str(base / '*.json')) if lang == 'en' else glob.glob(str(base / lang / '*.json'))
    return [q for f in sorted(files) for q in json.loads(Path(f).read_text('utf-8'))]


def upper(s, lang):
    if lang == 'tr':
        s = s.replace('i', 'İ').replace('ı', 'I')
    return s.replace('ß', 'ss').upper().replace('Œ', 'OE').replace('Æ', 'AE').replace('’', "'")


def fold(ch, lang):
    if lang == 'tr' or (lang == 'es' and ch == 'Ñ'):
        return ch
    return ''.join(c for c in unicodedata.normalize('NFD', ch) if not unicodedata.combining(c))


class Counts:
    def __init__(self, lang, quotes):
        self.n = len(quotes)
        self.letters, self.words = collections.Counter(), collections.Counter()
        for q in quotes:
            t = ''.join(fold(c, lang) for c in upper(q['text'], lang))
            self.letters.update(c for c in t if c.isalpha())
            self.words.update(re.findall(r'[^\W\d_]+', t))
        self.total = sum(self.letters.values())


def number(x, lang, digits=1):
    s = f'{x:.{digits}f}'
    return s if lang == 'en' else s.replace('.', ',')


def puzzle(lang, t, quote, missing, seed):
    """One playable board: `missing` letters blank, everything else given."""
    text = upper(quote['text'], lang)
    alphabet = 29 if lang == 'tr' else 27 if lang == 'es' else 26
    letters = collections.Counter(fold(c, lang) for c in text if c.isalpha())
    ranked = [c for c, _ in sorted(letters.items(), key=lambda x: (-x[1], x[0]))]
    picks = {4: (1, 3, 5, 7), 7: (0, 2, 3, 5, 6, 8, 9)}[missing]
    blank = {ranked[i] for i in picks}
    rnd = random.Random(seed + lang)
    nums = dict(zip(ranked, rnd.sample(range(1, alphabet + 1), len(ranked))))
    pool = [c for c in 'DGHKMOPSUVYB' if c not in letters]
    tray = sorted(blank | set(pool[:2]), key=lambda c: fold(c, 'en') + c)

    words = []
    for w in text.split():
        cells = []
        for ch in w:
            if not ch.isalpha():
                cells.append(f'<span class="dot">{html.escape(ch)}</span>')
                continue
            f = fold(ch, lang)
            n = nums[f]
            if f in blank:
                label = f'{t["cell"]} {n}, {t["empty"]}'
                cells.append(f'<button type="button" class="cell" data-n="{n}" data-l="{f}" data-a="{ch}" '
                             f'data-e="{label}" aria-label="{label}"><b></b><i>{n}</i></button>')
            else:
                cells.append(f'<span class="cell"><b>{ch}</b><i>{n}</i></span>')
        words.append('<span class="word">' + ''.join(cells) + '</span>')
    keys = ''.join(f'<button type="button">{c}</button>' for c in tray)
    return f'''<div class="sheet" data-puzzle><div class="sheet-in">
<div class="board">{''.join(words)}</div>
<p class="author">{html.escape(quote['author'])}</p>
<div class="tray" role="group" aria-label="{t['tray']}">{keys}</div>
<div class="done" aria-live="polite" hidden><span>{t['solved'] if missing == 4 else t['g_end']}</span><button type="button">{t['again']}</button></div>
</div></div>'''


class Site:
    def __init__(self):
        self.t = {l: load_text(l) for l in LANGS}
        keys = {l: set(self.t[l]) for l in LANGS}
        for l in LANGS:
            assert keys[l] == keys['en'], (l, keys[l] ^ keys['en'])
            for k in 'gptcd':
                a, b = self.t[l][k], self.t['en'][k]
                assert len(a) == len(b), (l, k)
        self.app = {l: json.loads((ROOT / f'lib/l10n/app_{l}.arb').read_text('utf-8')) for l in LANGS}
        self.quotes = {l: load_quotes(l) for l in LANGS}
        self.counts = {l: Counts(l, self.quotes[l]) for l in LANGS}
        self.pages = []

    def quote(self, lang, qid):
        return next(q for q in self.quotes[lang] if q['id'] == qid)

    def fill(self, lang, s):
        t, a, c = self.t[lang], self.app[lang], self.counts[lang]
        link = lambda url, text: f'<a href="{url}" rel="noopener">{text}</a>'
        hl = {'pt': 'pt-BR'}.get(lang, lang)
        table = {
            'n': str(c.n), 'mail': f'<a href="mailto:{MAIL}">{MAIL}</a>',
            'partners': link(f'https://policies.google.com/technologies/partner-sites?hl={hl}', t['partners']),
            'google': link(f'https://policies.google.com/privacy?hl={hl}', t['google']),
            'github': link('https://docs.github.com/site-policy/privacy-policies/github-general-privacy-statement', t['github']),
            'refund': link(f'https://support.google.com/googleplay/answer/2479637?hl={hl}', t['refund']),
            'delete': f'<a href="delete.html">{t["delete"]}</a>',
            'credits': f'<a href="credits.html">{t["credits"]}</a>',
            'opt': a['privacyOptions'], 'restore': a['restorePurchases'],
            'credits_app': a['creditsTitle'], 'oss': a['openSourceLicenses'],
            'piano': 'Salamander Grand Piano',
            'ccby': link('https://creativecommons.org/licenses/by/3.0/', 'Creative Commons Attribution 3.0'),
            'ofl': link('https://openfontlicense.org/', 'SIL Open Font License'),
        }

        def sub(m):
            k = m[1]
            if k.startswith('c:'):
                assert c.words[k[2:]], (lang, k)
                return str(c.words[k[2:]])
            return table[k]
        s = re.sub(r'\{([^{}]+)\}', sub, s)
        if lang == 'fr':  # French sets a no-break space before high punctuation
            s = re.sub(r' (?=[:;?!»])', '\u00a0', s).replace('« ', '«\u00a0')
        return s

    def path(self, lang, name):
        return ('' if lang == 'en' else f'{lang}/') + ('' if name == 'index' else f'{name}.html')

    def names(self, page):
        """File name of the same page in every language."""
        return {l: self.t[l]['g_slug'] if page == 'guide' else page for l in LANGS}

    def write(self, lang, page, title, desc, body, *, hero='', ld=None):
        t = {k: self.fill(lang, v) if isinstance(v, str) else v for k, v in self.t[lang].items()}
        up = '' if lang == 'en' else '../'
        names = self.names(page)
        url = SITE + self.path(lang, names[lang])
        title, desc = self.fill(lang, title), self.fill(lang, desc)
        assert len(title) <= 65 and len(desc) <= 165, (lang, page, len(title), len(desc))
        alt = ''.join(f'<link rel="alternate" hreflang="{l}" href="{SITE + self.path(l, names[l])}">\n' for l in LANGS)
        alt += f'<link rel="alternate" hreflang="x-default" href="{SITE + self.path("en", names["en"])}">'
        menu = ''.join(f'<li><a href="{(up + self.path(l, names[l])) or "./"}" hreflang="{l}" lang="{l}"'
                       f'{" aria-current=page" if l == lang else ""}>{NAMES[l]}</a></li>' for l in LANGS)
        og = SITE + ('og-image.png' if lang == 'en' else f'og/{lang}.jpg')
        hint = ''
        if page == 'index' and lang == 'en':
            hint = (f"<a class=\"hint\" hidden href=\"./\" data-all='{json.dumps(HINT, ensure_ascii=False)}'></a>")
        guide = t['g_slug'] + '.html'
        foot = ''.join(f'<a href="{h}">{x}</a>' for h, x in [
            ('./', t['home']), (guide, t['tease_a']), ('privacy.html', t['privacy']),
            ('terms.html', t['terms']), ('credits.html', t['credits']),
            ('delete.html', t['delete']), (f'mailto:{MAIL}', t['contact'])])
        ld = f'\n<script type="application/ld+json">{json.dumps(ld, ensure_ascii=False)}</script>' if ld else ''
        doc = f'''<!DOCTYPE html>
<html lang="{'pt-BR' if lang == 'pt' else lang}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(title, quote=False)}</title>
<meta name="description" content="{html.escape(desc)}">
<link rel="canonical" href="{url}">
{alt}
<meta name="theme-color" content="#1E4A3F">
<link rel="icon" type="image/svg+xml" href="{up}img/icon.svg">
<link rel="icon" type="image/png" sizes="48x48" href="{up}img/icon-48.png">
<link rel="apple-touch-icon" href="{up}img/icon-180.png">
<link rel="preload" href="{up}fonts/lora.woff2" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="{up}site.css">
<meta property="og:site_name" content="Quotecrack">
<meta property="og:type" content="website">
<meta property="og:locale" content="{OG_LOCALE[lang]}">
<meta property="og:title" content="{html.escape(title)}">
<meta property="og:description" content="{html.escape(desc)}">
<meta property="og:url" content="{url}">
<meta property="og:image" content="{og}">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta name="twitter:card" content="summary_large_image">{ld}
</head>
<body>
<a class="skip" href="#main">{t['skip']}</a>
{hint}<div class="cloth">
<header class="wrap bar">
<a class="brand" href="./"><img src="{up}img/mark.svg" alt="" width="40" height="40">Quotecrack</a>
<details class="lang"><summary aria-label="{t['langs']}: {NAMES[lang]}">{NAMES[lang]}</summary><ul>{menu}</ul></details>
</header>
{hero}</div>
<main id="main">
{body}
</main>
<footer><div class="wrap">
<nav>{foot}</nav>
<p>© 2026 Luminosus Studios</p>
</div></footer>
<script src="{up}site.js" defer></script>
</body>
</html>
'''
        dest = OUT / (self.path(lang, names[lang]) or 'index.html')
        if dest.is_dir() or str(dest).endswith('/') or names[lang] == 'index':
            dest = OUT / ('' if lang == 'en' else lang) / 'index.html'
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_text(doc, 'utf-8')
        self.pages.append((page, lang, url))

    def home(self, lang):
        t = {k: self.fill(lang, v) if isinstance(v, str) else v for k, v in self.t[lang].items()}
        up = '' if lang == 'en' else '../'
        a = self.app[lang]
        play = f'{PLAY}&amp;hl={lang}'
        shot = lambda n: (f'<div class="phone"><img src="{up}img/{lang}/{n}.webp" width="390" height="748" '
                          f'loading="lazy" alt="{t["shot"]}"></div>')
        text = lambda k: f'<div class="text"><h2>{t[k + "_h"]}</h2><p>{t[k + "_p"]}</p></div>'
        hero = f'''<div class="wrap hero">
<div><h1>{t['h1']}</h1>
<p class="lead">{t['lead']}</p>
<div class="cta"><a class="btn" href="{play}">{t['play']}</a><a class="quiet" href="{up}app/">{t['web']}</a></div></div>
{puzzle(lang, t, self.quote(lang, PUZZLES[lang][0]), 4, 'home')}
</div>
'''
        spines = ''.join(
            f'<div class="spine" style="height:{h}px;background-color:{cloth};color:{foil}"><span>{a["packTitle" + k]}</span></div>'
            for k, cloth, foil, h in BOOKS)
        tongues = ''
        for l in LANGS:
            q = self.quote(l, PUZZLES[l][0])
            tongues += (f'<li><a href="{(up + self.path(l, "index")) or "./"}" lang="{l}" hreflang="{l}"><strong>{NAMES[l]}</strong>'
                        f'<q>{html.escape(q["text"], quote=False)}</q><small>{html.escape(q["author"], quote=False)}</small></a></li>')
        body = f'''<section><div class="wrap row">{text('f1')}{shot('puzzle')}</div></section>
<section class="books"><div class="wrap">{text('f3')}
<div class="shelf"><div class="spines">{spines}</div><div class="board-edge"></div></div></div></section>
<section><div class="wrap row flip">{text('f2')}{shot('hints')}</div></section>
<section class="night"><div class="wrap row">{text('f4')}{shot('evening')}</div></section>
<section><div class="wrap"><div class="plain"><h2>{t['cost_h']}</h2><p>{t['cost_p']}</p></div></div></section>
<section style="padding-top:0"><div class="wrap"><div class="plain"><h2>{t['lang_h']}</h2><p>{t['lang_p']}</p></div>
<ul class="tongues">{tongues}</ul></div></section>
<section style="padding-top:0"><div class="wrap"><div class="plain"><h2>{t['tease_h']}</h2><p>{t['tease_p']}</p>
<p><a class="quiet" href="{t['g_slug']}.html">{t['tease_a']}</a></p></div></div></section>
<section class="cloth end"><div class="wrap"><h2>{t['end_h']}</h2>
<div class="cta"><a class="btn" href="{play}">{t['play']}</a><a class="quiet" href="{up}app/">{t['web']}</a></div>
<p class="note">{t['web_note']}</p></div></section>'''
        ld = {'@context': 'https://schema.org', '@type': ['VideoGame', 'MobileApplication'],
              'name': 'Quotecrack', 'url': SITE + self.path(lang, 'index'), 'installUrl': PLAY,
              'description': self.fill(lang, t['home_desc']),
              'image': SITE + 'img/icon-512.png', 'inLanguage': LANGS,
              'applicationCategory': 'GameApplication', 'genre': 'Word puzzle',
              'operatingSystem': 'Android', 'gamePlatform': ['Android', 'Web browser'],
              'author': {'@type': 'Organization', 'name': 'Luminosus Studios', 'url': SITE},
              'offers': {'@type': 'Offer', 'price': '0', 'priceCurrency': 'USD'}}
        self.write(lang, 'index', t['home_title'], t['home_desc'], body, hero=hero, ld=ld)

    def guide(self, lang):
        t = {k: self.fill(lang, v) if isinstance(v, str) else v for k, v in self.t[lang].items()}
        c = self.counts[lang]
        top = c.letters.most_common(12)
        most = top[0][1]
        rows = ''.join(
            f'<tr><th scope="row">{ch}</th><td><span class="b" style="width:{v / most * 100:.1f}%"></span></td>'
            f'<td>{number(v / c.total * 100, lang)}{" %" if lang in ("de", "fr", "es") else "%"}</td></tr>'.replace(' %', '\u00a0%') for ch, v in top)
        if lang == 'tr':
            rows = re.sub(r'<td>([\d,]+)%</td>', r'<td>%\1</td>', rows)
        chart = f'<figure class="freq"><figcaption>{t["g_chart"]}</figcaption><table>{rows}</table></figure>'
        parts = ''
        for i, (h, p) in enumerate(self.t[lang]['g']):
            parts += f'<h2>{self.fill(lang, h)}</h2><p>{self.fill(lang, p)}</p>' + (chart if i == 1 else '')
        up = '' if lang == 'en' else '../'
        body = f'''<article class="doc on-page-sheet"><h1>{t['g_h1']}</h1><p class="lead">{t['g_lead']}</p>
{parts}
<h2>{t['g_try']}</h2><p>{t['g_try_p']}</p>
{puzzle(lang, t, self.quote(lang, PUZZLES[lang][1]), 7, 'guide')}
<div class="cta"><a class="btn on-page" href="{PLAY}&amp;hl={lang}">{t['play']}</a><a class="quiet" href="{up}app/">{t['web']}</a></div></article>'''
        ld = {'@context': 'https://schema.org', '@type': 'Article', 'headline': t['g_h1'],
              'description': t['g_desc'], 'inLanguage': lang, 'datePublished': DATE,
              'author': {'@type': 'Organization', 'name': 'Luminosus Studios', 'url': SITE},
              'image': SITE + 'og-image.png'}
        self.write(lang, 'guide', t['g_title'], t['g_desc'], body, ld=ld)

    def plain(self, lang, page, key):
        t = self.t[lang]
        f = lambda s: self.fill(lang, s)
        parts = ''.join(f'<h2>{f(h)}</h2>' + ''.join(f'<p>{f(p)}</p>' for p in ps) for h, ps in t[key])
        body = (f'<article class="doc"><h1>{f(t[key + "_title"])}</h1><p class="date">{t["updated"]}</p>'
                f'<p class="lead">{f(t[key + "_lead"])}</p>{parts}</article>')
        self.write(lang, page, f'{t[key + "_title"]} | Quotecrack', t[key + '_desc'], body)

    def not_found(self):
        base = '/quotecrack/'
        words = {l: [self.fill(l, self.t[l][k]) for k in ('nf_h', 'nf_p', 'nf_a')] for l in LANGS}
        h, p, a = words['en']
        (OUT / '404.html').write_text(f'''<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>404 | Quotecrack</title>
<meta name="robots" content="noindex">
<meta name="theme-color" content="#1E4A3F">
<link rel="icon" type="image/svg+xml" href="{base}img/icon.svg">
<link rel="stylesheet" href="{base}site.css">
</head>
<body class="cloth">
<main class="wrap end" style="min-height:100vh;display:grid;place-content:center;justify-items:center">
<img src="{base}img/icon.svg" alt="Quotecrack" width="96" height="96" style="border-radius:22px;margin-bottom:28px">
<h1 id="h" style="font-size:clamp(2rem,5vw,3rem)">{h}</h1>
<p id="p" style="margin:18px 0 30px">{p}</p>
<a id="a" class="btn" href="{base}">{a}</a>
</main>
<script>
(function(){{
  var w={json.dumps(words, ensure_ascii=False)};
  var m=location.pathname.split('/')[2],l=w[m]&&m!=='en'?m:(w[m]?'en':(navigator.language||'en').slice(0,2));
  if(!w[l])l='en';
  document.documentElement.lang=l;
  ['h','p','a'].forEach(function(k,i){{document.getElementById(k).textContent=w[l][i];}});
  if(l!=='en')document.getElementById('a').href='{base}'+l+'/';
}})();
</script>
</body>
</html>
''', 'utf-8')

    def moved(self):
        """Old addresses without .html keep working."""
        for name in ('privacy', 'delete'):
            title = self.t['en']['p_title' if name == 'privacy' else 'd_title']
            d = OUT / name
            d.mkdir(exist_ok=True)
            (d / 'index.html').write_text(
                f'<!DOCTYPE html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
                f'<meta http-equiv="refresh" content="0; url=../{name}.html">\n'
                f'<link rel="canonical" href="{SITE}{name}.html">\n<title>{title} | Quotecrack</title>\n</head>\n'
                f'<body><p><a href="../{name}.html">{title}</a></p></body>\n</html>\n', 'utf-8')

    def sitemap(self):
        groups = collections.OrderedDict()
        for page, lang, url in self.pages:
            groups.setdefault(page, {})[lang] = url
        out = ['<?xml version="1.0" encoding="UTF-8"?>',
               '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">']
        for page, urls in groups.items():
            links = ''.join(f'<xhtml:link rel="alternate" hreflang="{l}" href="{u}"/>' for l, u in urls.items())
            for u in urls.values():
                out.append(f'<url><loc>{u}</loc><lastmod>{DATE}</lastmod>{links}</url>')
        out.append(f'<url><loc>{SITE}app/</loc><lastmod>{DATE}</lastmod></url>')
        out.append('</urlset>\n')
        (OUT / 'sitemap.xml').write_text('\n'.join(out), 'utf-8')

    def build(self):
        for l in LANGS:
            self.home(l)
            self.guide(l)
            for page, key in (('privacy', 'p'), ('terms', 't'), ('credits', 'c'), ('delete', 'd')):
                self.plain(l, page, key)
        self.not_found()
        self.moved()
        self.sitemap()
        for f in ('site.css', 'site.js'):
            (OUT / f).write_text((HERE / f).read_text('utf-8'), 'utf-8')


def glyph(ch, weight, size, cx, cy):
    """SVG path of a Lora glyph, its ink box centred on (cx, cy)."""
    from fontTools.pens.boundsPen import BoundsPen
    from fontTools.pens.svgPathPen import SVGPathPen
    from fontTools.pens.transformPen import TransformPen
    from fontTools.ttLib import TTFont
    from fontTools.varLib.instancer import instantiateVariableFont
    font = instantiateVariableFont(TTFont(ROOT / 'assets/fonts/Lora-Variable.ttf'), {'wght': weight})
    gs = font.getGlyphSet()
    g = gs[font.getBestCmap()[ord(ch)]]
    box = BoundsPen(gs)
    g.draw(box)
    x0, y0, x1, y1 = box.bounds
    k = size / font['head'].unitsPerEm
    pen = SVGPathPen(gs, ntos=lambda v: f'{v:.1f}'.rstrip('0').rstrip('.'))
    g.draw(TransformPen(pen, (k, 0, 0, -k, cx - (x0 + x1) / 2 * k, cy + (y0 + y1) / 2 * k)))
    return pen.getCommands()


def assets():
    """Icon as real outlines, cloth pattern, font subsets: only when missing."""
    from fontTools import subset
    from PIL import Image
    img = OUT / 'img'
    img.mkdir(parents=True, exist_ok=True)
    # Same proportions as paint_artwork() in tool/generate_icons.py.
    s = 512
    icon = (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {s} {s}">'
            '<defs><linearGradient id="g" x2="0" y2="1"><stop stop-color="#265A4C"/><stop offset="1" stop-color="#14322B"/></linearGradient></defs>'
            f'<rect width="{s}" height="{s}" rx="{s * .22:.0f}" fill="url(#g)"/>'
            f'<path fill="#F7F0E0" d="{glyph("Q", 600, s * .56, s * .44, s * .42)}"/>'
            f'<path fill="#E8C77A" d="{glyph("?", 700, s * .235, s * .76, s * .29)}"/>'
            f'<rect x="{s * .2:.1f}" y="{s * .775:.1f}" width="{s * .6:.1f}" height="{s * .05:.1f}" rx="{s * .025:.1f}" fill="#E8C77A"/></svg>\n')
    for p in (img / 'icon.svg', ROOT / 'web/favicon.svg'):
        p.write_text(icon)
    # The same mark without its tile, cropped, for use on the cloth itself.
    (img / 'mark.svg').write_text(re.sub(r'<defs>.*?</defs><rect[^>]*/>', '', icon).replace(
        f'viewBox="0 0 {s} {s}"', 'viewBox="70 60 372 372"'))
    master = Image.open(ROOT / 'assets/icon/icon.png')
    master.resize((48, 48), Image.LANCZOS).save(img / 'icon-48.png')
    full = Image.open(ROOT / 'store_assets/play_icon_512.png').convert('RGB')
    full.save(img / 'icon-512.png', optimize=True)
    full.resize((180, 180), Image.LANCZOS).save(img / 'icon-180.png', optimize=True)

    # The fleuron of the Literature book (Ornament.fleuron), half-drop repeat.
    def fleuron(x, y, k):
        p = lambda a, b: f'{x + a * k:.1f} {y + b * k:.1f}'
        d = ''
        for m in (1, -1):
            d += (f'M{p(0, .3)}C{p(.3 * m, .22)} {p(.36 * m, -.06)} {p(.18 * m, -.12)}'
                  f'C{p(.06 * m, -.15)} {p(.04 * m, .02)} {p(.15 * m, .03)}')
        return d + f'M{p(0, .3)}L{p(0, -.08)}Q{p(-.1, -.2)} {p(0, -.36)}Q{p(.1, -.2)} {p(0, -.08)}'
    d = ''.join(fleuron(x, y, 38) for x, y in ((22, 22), (66, 66)))
    (img / 'cloth.svg').write_text(
        '<svg xmlns="http://www.w3.org/2000/svg" width="88" height="88"><path d="' + d +
        '" fill="none" stroke="#E8C77A" stroke-opacity=".13" stroke-width="1.3" stroke-linecap="round" stroke-linejoin="round"/></svg>\n')

    fonts = OUT / 'fonts'
    fonts.mkdir(exist_ok=True)
    chars = ''.join(chr(c) for c in range(0x20, 0x180)) + '‘’“”„«»–…→€™©'
    for src, name in (('Lora-Variable', 'lora'), ('Lora-Italic-Variable', 'lora-italic'),
                      ('Inter-Regular', 'inter-400'), ('Inter-SemiBold', 'inter-600')):
        opt = subset.Options(flavor='woff2', layout_features=['kern', 'liga', 'locl', 'tnum', 'ccmp', 'mark'])
        font = subset.load_font(str(ROOT / f'assets/fonts/{src}.ttf'), opt)
        sub = subset.Subsetter(opt)
        sub.populate(text=chars)
        sub.subset(font)
        subset.save_font(font, str(fonts / f'{name}.woff2'), opt)
    for f in ('OFL-Inter.txt', 'OFL-Lora.txt'):
        (fonts / f).write_text((ROOT / 'assets/fonts' / f).read_text('utf-8'), 'utf-8')


def check():
    """Every relative link and file on every page must exist."""
    bad = []
    for page in OUT.rglob('*.html'):
        for url in re.findall(r'(?:href|src)="([^"#]+)"', page.read_text('utf-8')):
            if re.match(r'[a-z]+:', url) or url.rstrip('/').endswith('/app') or url == 'app/':
                continue
            f = OUT / url[len('/quotecrack/'):] if url.startswith('/quotecrack/') else page.parent / url
            if not (f / 'index.html' if f.is_dir() else f).exists():
                bad.append((str(page.relative_to(OUT)), url))
    assert not bad, bad


def screens(folder):
    from PIL import Image
    for l in LANGS:
        (OUT / 'img' / l).mkdir(parents=True, exist_ok=True)
        for n in SCREENS:
            Image.open(Path(folder) / l / f'{n}.png').convert('RGB').save(
                OUT / 'img' / l / f'{n}.webp', quality=82, method=6)
        png = OUT / 'og' / f'{l}.png'
        if png.exists():
            Image.open(png).convert('RGB').save(png.with_suffix('.jpg'), quality=88, optimize=True)
            png.unlink()


if __name__ == '__main__':
    ap = argparse.ArgumentParser()
    ap.add_argument('--screens', help='folder with freshly photographed screens')
    args = ap.parse_args()
    if args.screens:
        screens(args.screens)
    assets()
    Site().build()
    check()
    print('pages:', len(list(OUT.rglob('*.html'))))
