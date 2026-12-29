#!/usr/bin/env python3
"""Reads every line of a game's text the way an editor would, and points at the ones that sound written by nobody.

  python read_lines.py <project or files>            what to fix, with file and line
  python read_lines.py <project or files> --voices   also compares how the speakers talk
  python read_lines.py <project or files> --all      prints every text it found, to read aloud from start to end

Reads .gd .tscn .tres .json .csv .txt .md .dialogue .ink .yarn .cs. English and Arabic.
Every rule here is a question, not a verdict: a line that breaks one on purpose may be the best line in the game.
"""
import argparse, csv, json, re, statistics, sys
from collections import Counter, defaultdict
from pathlib import Path

SKIP = {".godot", ".taste", ".git", "addons", "kit", "node_modules", "test", "tests", "fonts"}
KINDS = {".gd", ".tscn", ".tres", ".json", ".csv", ".txt", ".md", ".dialogue", ".ink", ".yarn", ".cs"}

FEEL = r"sad|scared|afraid|angry|guilty|lonely|terrified|worried|frightened|ashamed|heartbroken|devastated|nervous|anxious|hopeless|desperate|depressed|happy|grateful|jealous"
RULES = [
    ("says the feeling out loud", "let the feeling show in what they do, avoid or change the subject to",
     re.compile(rf"\b(?:I am|I'm|I feel|I felt|I've been|you are|you're|he is|she is|they are)\s+(?:so |very |just |really |a bit |too |feeling )*(?:{FEEL})\b|أنا\s+(?:جد[اً]*\s+)?(?:حزين|خائف|خايف|غاضب|وحيد|نادم|زعلان|سعيد)ة?|أشعر\s+ب", re.I)),
    ("names the horror", "say what is seen, heard or touched; a dry towel on a wet floor beats any darkness",
     re.compile(r"\b(?:the|this|eternal|endless|creeping) (?:darkness|void|abyss|shadows?)\b|\b(?:something|someone) (?:is|was) (?:watching|out there|wrong|coming)\b|\bunspeakable|\bancient evil|\bthey(?:'re| are) coming\b|\byou should(?:n't| not) (?:be here|have come)\b|\bwhispers?\b.{0,20}\b(?:dark|walls|night)|\bno one escapes|الظلام (?:يعرف|يراقب|الأبدي)|لا أحد يهرب", re.I)),
    ("not this but that", "drop the half that is denied and say the other half as a fact",
     re.compile(r"\b(?:it|this|that|we|I|you|he|she|they)(?:'s| is| was|'re| are|'m| am)? ?n[o']t (?:just |only |about |merely |simply )?[^.?!]{3,40}[.,;—-]+ ?(?:it|this|that|but|we|I|you|he|she|they)\b(?:'s| is|'re| are)?|ليس(?:ت)? مجرد .{3,40}(?:بل|إنه)", re.I)),
    ("ends in a wise saying", "stop one line earlier",
     re.compile(r"(?:^|[.!?] )(?:some(?:times| things| doors| people)|every \w+ has|we all|in the end|maybe that's|perhaps that's|that's the thing about|nothing is ever|the (?:past|truth|heart|sea|night) (?:never|always|has a way|remembers))\b[^?]*$|(?:^|[.!؟] )(?:أحيانا|في النهاية|كلنا نحمل|لكل \S+ (?:قصة|ثمن))", re.I)),
    ("three in a row", "keep the one that surprises",
     re.compile(r"\b\w+, \w+,? and \w+[.!]?$", re.I)),
    ("explains what both people know", "people do not tell each other their own history; let one of them get a detail wrong",
     re.compile(r"\bas you (?:know|remember|recall)\b|\bremember when we\b|\bever since (?:the|that) (?:accident|war|incident|fire|day)\b|\bit's been \w+ years since\b|كما تعلم|كما تعرف", re.I)),
    ("instruction that sounds like a manual", "put the key next to the thing, or let the first room teach it",
     re.compile(r"\b(?:use|press) (?:the )?(?:WASD|arrow keys|\[?\w{1,5}\]?) to\b.*\b(?:and|then)\b.*\bto\b|\byour (?:goal|objective|mission) is\b", re.I)),
    ("praise for nothing", "let the world change instead",
     re.compile(r"\b(?:great job|well done|good job|congratulations|you did it|amazing work|excellent)\b|أحسنت|عمل رائع|تهانينا", re.I)),
    ("translated Arabic", "write it again from the meaning",
     re.compile(r"\bقم ب|(?:^|\s)تم \S+|من قبل ال|بشكل \S+|هل أنت بخير")),
]


def texts_in(path):
    """Yields (line number, speaker or '', text)."""
    try:
        raw = path.read_text(encoding="utf-8-sig")
    except (UnicodeDecodeError, OSError):
        return
    kind = path.suffix.lower()
    if kind == ".json":
        try:
            data = json.loads(raw)
        except ValueError:
            return
        yield from walk(data, raw)
    elif kind == ".csv":
        rows = list(csv.reader(raw.splitlines()))
        if len(rows) < 2:
            return
        head = [h.strip().lower() for h in rows[0]]
        who = next((i for i, h in enumerate(head) if h.strip("_") in ("who", "speaker", "name", "character")), None)
        for n, row in enumerate(rows[1:], 2):
            for i, cell in enumerate(row):
                if i != who and is_text(cell):
                    yield n, row[who].strip() if who is not None and who < len(row) else "", cell
    elif kind in (".gd", ".cs", ".tscn", ".tres"):
        for m in re.finditer(r'"""(.*?)"""|"((?:[^"\\\n]|\\.)*)"', raw, re.S):
            line = raw.count("\n", 0, m.start()) + 1
            start = raw.rfind("\n", 0, m.start()) + 1
            before = raw[start:m.start()]
            if before.lstrip().startswith("#") or re.search(r"(?:print\w*|push_error|push_warning|assert|get_node|load|preload|connect|has_\w+|add_to_group|is_in_group|play|emit_signal|ExtResource|SubResource|uid|path|type|id)\s*[=(]\s*$", before):
                continue
            whole = m[1] if m[1] is not None else m[2]
            whole = re.sub(r"\\u([0-9a-fA-F]{4})", lambda u: chr(int(u[1], 16)), whole)
            for k, part in enumerate(re.split(r"\\n|\n", whole)):
                if "shader_type" in whole or "void fragment" in whole:
                    break
                said = re.match(r"\s*([A-Z][A-Z .'-]{1,18}): (.+)", part)
                speaker = said[1] if said else (re.search(r'(?:who|speaker|name)"?\s*[:=]\s*"([^"]+)"', before) or ["", ""])[1]
                part = said[2] if said else part
                if is_text(part):
                    yield line + (k if m[1] is not None else 0), speaker, part.replace('\\"', '"').strip()
    else:
        for n, l in enumerate(raw.splitlines(), 1):
            said = re.match(r"\s*(?:\(if [^)]*\) ?)?([^\W\d_][\w .'-]{0,18}): (.+)", l)
            t = said[2] if said else l.strip().lstrip("-*#>= ").split(" -> ")[0]
            if is_text(t) and not l.lstrip().startswith(("(do", "(set", "(wait", "->", "= ", "//")):
                yield n, said[1].strip() if said else "", t


def walk(d, raw, speaker=""):
    if isinstance(d, dict):
        speaker = next((str(d[k]) for k in ("who", "speaker", "character", "name") if isinstance(d.get(k), str)), speaker)
        for k, v in d.items():
            if k not in ("who", "speaker", "character", "name", "id"):
                yield from walk(v, raw, speaker)
    elif isinstance(d, list):
        for v in d:
            yield from walk(v, raw, speaker)
    elif isinstance(d, str) and is_text(d):
        at = raw.find(json.dumps(d, ensure_ascii=False)[1:25])
        yield raw.count("\n", 0, max(at, 0)) + 1, speaker, d


def is_text(s):
    s = s.strip()
    return len(re.findall(r"[^\W\d_]{2,}", s)) >= 3 and " " in s and not re.search(r"res://|user://|https?://|^\w+(?:/\w+)+$|[{};]\s*$|\bfunc \w+\(|^shader_type", s)


def words(s):
    return re.findall(r"[\w'’]+", s)


def main():
    sys.stdout.reconfigure(encoding="utf-8")
    sys.stderr.reconfigure(encoding="utf-8")
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("where", nargs="+")
    p.add_argument("--voices", action="store_true")
    p.add_argument("--all", action="store_true")
    a = p.parse_args()
    files = []
    for w in map(Path, a.where):
        files += [w] if w.is_file() else sorted(f for f in w.rglob("*") if f.suffix.lower() in KINDS and not SKIP & set(f.relative_to(w).parts[:-1]) and f.name.lower() not in ("readme.md", "taste.md", "license.txt") and "OFL" not in f.name)
    found = [(f, *t) for f in files for t in texts_in(f)]
    if not found:
        sys.exit("No text of three words or more was found.")
    if a.all:
        for f, n, who, t in found:
            print(f"{f.name}:{n}  {who + ': ' if who else ''}{t}")
        return
    print(f"{len(found)} texts in {len({f for f, *_ in found})} files\n")
    problems = 0
    for title, cure, rule in RULES:
        hits = [(f, n, who, t) for f, n, who, t in found if rule.search(t)]
        if hits:
            problems += len(hits)
            print(f"{title.upper()} ({len(hits)}). {cure}")
            for f, n, who, t in hits[:8]:
                print(f"  {f.name}:{n}  {t[:150]}")
            print()
    long = [(f, n, t) for f, n, who, t in found if who and len(words(t)) > 28]
    if long:
        problems += len(long)
        print(f"SPEECHES ({len(long)}). more than 28 words in one mouth without a break; give half to the other person or to an object")
        for f, n, t in long[:6]:
            print(f"  {f.name}:{n}  {len(words(t))} words: {t[:110]}...")
        print()
    n = len(found)
    habits = [("trail off with ...", sum("..." in t or "…" in t for *_, t in found), .15), ("have a long dash", sum("—" in t or " -- " in t for *_, t in found), .2), ("shout with !", sum("!" in t for *_, t in found), .25)]
    for what, k, most in habits:
        if n >= 15 and k / n > most:
            problems += 1
            print(f"HABIT. {k} of {n} texts {what}. Keep it for one person or one moment\n")
    first = Counter(" ".join(words(t)[:2]).lower() for *_, t in found)
    same = [(k, c) for k, c in first.most_common(5) if c >= max(4, n * .06)]
    if same:
        problems += 1
        print("HABIT. many texts open the same way: " + ", ".join(f'"{k}" {c} times' for k, c in same) + "\n")
    twice = [t for t, c in Counter(t for *_, t in found if len(words(t)) > 5).items() if c > 1]
    if twice:
        print(f"SAID TWICE ({len(twice)}). fine for a refrain: " + "; ".join(f'"{t[:60]}"' for t in twice[:5]) + "\n")

    speakers = defaultdict(list)
    for _, _, who, t in found:
        if who:
            speakers[who].append(t)
    speakers = {w: ts for w, ts in speakers.items() if len(ts) >= 4}
    if len(speakers) >= 2 and (a.voices or n >= 15):
        rows = {}
        for w, ts in speakers.items():
            all_words = [x.lower() for t in ts for x in words(t)]
            rows[w] = (statistics.fmean(len(words(t)) for t in ts), sum("?" in t or "؟" in t for t in ts) / len(ts), sum("'" in x or "’" in x for x in all_words) / len(all_words),
                       sum(len(words(s)) <= 3 for t in ts for s in re.split(r"[.!?؟]+", t) if s.strip()) / max(1, sum(bool(s.strip()) for t in ts for s in re.split(r"[.!?؟]+", t))))
        if a.voices:
            print("VOICES            lines  words each  asks  short forms  broken sentences")
            for w, (l, q, c, b) in rows.items():
                print(f"  {w[:14]:<16}{len(speakers[w]):>4}{l:>11.1f}{q:>7.0%}{c:>12.0%}{b:>16.0%}")
            print()
        names = list(rows)
        twins = [(x, y) for i, x in enumerate(names) for y in names[i + 1:] if abs(rows[x][0] - rows[y][0]) < 1.5 and abs(rows[x][1] - rows[y][1]) < .12 and abs(rows[x][2] - rows[y][2]) < .03 and abs(rows[x][3] - rows[y][3]) < .12]
        if twins:
            problems += len(twins)
            print("SAME VOICE. cover the names and nobody could tell them apart: " + "; ".join(f"{x} and {y}" for x, y in twins) + "\n")
    print(f"{problems} things to look at. Now read it all aloud once: --all" if problems else "Nothing caught. That only means the obvious mistakes are gone; read it aloud once: --all")


if __name__ == "__main__":
    main()
