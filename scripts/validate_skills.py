#!/usr/bin/env python3
"""Deterministic quality validator for the Game Taste Skills repository.

Checks:
- plugin.json and .claude-plugin/*.json validity
- game-director has valid frontmatter and working links (its tools are tested by tests/test_tools.py)
- All 5 genre skills exist with SKILL.md (valid YAML frontmatter).
- Both editions (English in references/, Arabic in references/ar/) have TASTE_GATE.md,
  00_sources_and_benchmarks.md, and the 01..05 pillar files.
- Each pillar file has 30 entries numbered in order (## 01. ... ## 30.),
  each entry has all 7 mandatory sections, >= 130 words, a unique title,
  and at least one source URL.
- Every URL cited in a pillar file is listed in that edition's 00_sources file.
- Entry N cites the same URLs in both editions, and the English index matches the headings.
- Relative links and entry references (`01: 4`) in SKILL.md and TASTE_GATE.md resolve.
"""

from __future__ import annotations

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

SKILLS = [
    "narrative-mystery-taste",
    "noir-detective-taste",
    "cozy-sim-story-taste",
    "action-roguelite-story-taste",
    "psychological-horror-taste",
]

PILLAR_FILES = [
    "01_gameplay_taste.md",
    "02_story_taste.md",
    "03_dialogue_taste.md",
    "04_visuals_ui_env_taste.md",
    "05_character_taste.md",
]

# Mandatory section markers (7 sections per entry), by edition
SECTIONS_EN = [
    (s, re.escape(s))
    for s in (
        "1. Human core",
        "2. In practice",
        "3. Dead vs alive",
        "4. In real games",
        "5. In production",
        "6. Limits",
        "7. Taste test",
    )
]
SECTIONS_AR = [
    ("core", r"الجوهر البشري"),
    ("execution", r"التنفيذ العملي|كيف تشتغل"),
    ("alive_vs_dead", r"حيّ.*ميت|حي.*ميت|AI Slop"),
    ("examples", r"أمثلة موثّقة|أمثلة موثقة"),
    ("production", r"تطبيقها|تطبيق عملي|الإنتاج"),
    ("limits", r"متى تخرب|حدود الاستخدام"),
    ("gate", r"اختبار الذائقة|Taste Gate"),
]

TASTE_HEADING_RE = re.compile(r"^##\s+(\d{1,2})\.\s+(.+)$", re.MULTILINE)
URL_RE = re.compile(r"https?://[^\s\)\]>\"'`]+")
REL_LINK_RE = re.compile(r"\]\((\./[^)]+)\)")
TASTE_REF_RE = re.compile(r"\b0[1-5]: (\d+(?:[,،] \d+)*)")
INDEX_ROW_RE = re.compile(r"^\| (\d\d) \| \[(.+?)\]\(#(\S+?)\) \|", re.MULTILINE)


def cited_urls(text: str) -> set[str]:
    return {u.rstrip(".,،؛") for u in URL_RE.findall(text)}


def validate_refs(path: Path) -> list[str]:
    text = path.read_text(encoding="utf-8")
    errors = [
        f"{path.parent.name}/{path.name}: broken link {rel}"
        for rel in REL_LINK_RE.findall(text)
        if not (path.parent / rel).exists()
    ]
    for group in TASTE_REF_RE.findall(text):
        for num in re.split(r"[,،] ", group):
            if not 1 <= int(num) <= 30:
                errors.append(f"{path.parent.name}/{path.name}: taste reference {num} out of range")
    return errors


def validate_frontmatter(skill_md: Path, expected_name: str) -> list[str]:
    errors: list[str] = []
    text = skill_md.read_text(encoding="utf-8")
    m = re.match(r"^---\s*\n(.*?)\n---\s*\n", text, re.DOTALL)
    if not m:
        return [f"{skill_md}: missing YAML frontmatter"]
    fm = m.group(1)
    if not re.search(rf"^name:\s*{re.escape(expected_name)}\s*$", fm, re.MULTILINE):
        errors.append(f"{skill_md}: frontmatter name must be '{expected_name}'")
    if not re.search(r"^description:\s*\S+", fm, re.MULTILINE):
        errors.append(f"{skill_md}: missing frontmatter description")
    return errors


def entry_urls(path: Path) -> dict[int, set[str]]:
    text = path.read_text(encoding="utf-8")
    parts = TASTE_HEADING_RE.split(text)
    return {int(parts[i]): cited_urls(parts[i + 2]) for i in range(1, len(parts), 3)}


def validate_index(path: Path) -> list[str]:
    text = path.read_text(encoding="utf-8")
    rows = [(n, title, anchor) for n, title, anchor in INDEX_ROW_RE.findall(text)]
    expected = [
        (n, title, re.sub(r"[^\w\- ]", "", f"{n} {title}".lower()).replace(" ", "-"))
        for n, title in TASTE_HEADING_RE.findall(text)
    ]
    return [f"{path.name}: index row {e[0]} does not match its heading" for e in expected if e not in rows]


def validate_pillar(path: Path, min_tastes: int = 30, min_words: int = 130) -> tuple[list[str], dict]:
    errors: list[str] = []
    stats = {"tastes": 0, "words": 0, "urls": 0, "min_entry_words": 0}
    if not path.exists():
        return [f"Missing pillar file: {path}"], stats

    text = path.read_text(encoding="utf-8")
    matches = list(TASTE_HEADING_RE.finditer(text))
    stats["tastes"] = len(matches)
    stats["words"] = len(text.split())
    stats["urls"] = len(URL_RE.findall(text))

    if len(matches) < min_tastes:
        errors.append(f"{path.name}: found {len(matches)} tastes, expected >= {min_tastes}")

    numbers = [int(m.group(1)) for m in matches]
    if numbers != list(range(1, len(numbers) + 1)):
        errors.append(f"{path.name}: tastes are not numbered 1..{len(numbers)} in order")

    seen_titles: set[str] = set()
    min_entry = 10**9

    for idx, match in enumerate(matches):
        num = int(match.group(1))
        title = match.group(2).strip()
        norm_title = re.sub(r"\s+", " ", title.lower())
        if norm_title in seen_titles:
            errors.append(f"{path.name}: duplicate taste title '#{num} {title}'")
        seen_titles.add(norm_title)

        start = match.end()
        end = matches[idx + 1].start() if idx + 1 < len(matches) else len(text)
        body = text[start:end].strip()
        word_count = len(body.split())
        if word_count < min_entry:
            min_entry = word_count

        if word_count < min_words:
            errors.append(
                f"{path.name} #{num:02d} ({title[:40]}): too short ({word_count} words < {min_words})"
            )

        if not URL_RE.search(body):
            errors.append(f"{path.name} #{num:02d} ({title[:40]}): no source URL")

        for sec_key, sec_pattern in SECTIONS_AR if path.parent.name == "ar" else SECTIONS_EN:
            if not re.search(rf"^### .*(?:{sec_pattern})", body, re.MULTILINE):
                errors.append(
                    f"{path.name} #{num:02d} ({title[:40]}): missing section '{sec_key}'"
                )

    stats["min_entry_words"] = 0 if min_entry == 10**9 else min_entry
    if stats["urls"] < 5:
        errors.append(f"{path.name}: too few source URLs ({stats['urls']} < 5)")

    return errors, stats


def validate_single_file(file_path: Path) -> int:
    errs, stats = validate_pillar(file_path)
    print(json.dumps({"file": str(file_path), "stats": stats, "errors": errs}, ensure_ascii=False, indent=2))
    return 0 if not errs else 1


def main() -> int:
    if len(sys.argv) == 2 and sys.argv[1] != "--summary":
        return validate_single_file(Path(sys.argv[1]))

    all_errors: list[str] = []
    report: dict = {"skills": {}, "totals": {"tastes": 0, "words": 0, "urls": set()}}

    plugin_json = ROOT / "plugin.json"
    if not plugin_json.exists():
        all_errors.append("Missing root plugin.json")
    else:
        try:
            pj = json.loads(plugin_json.read_text(encoding="utf-8"))
            for key in ("name", "description"):
                if not pj.get(key):
                    all_errors.append(f"plugin.json missing '{key}'")
        except json.JSONDecodeError as e:
            all_errors.append(f"plugin.json invalid JSON: {e}")

    for manifest in ("plugin.json", "marketplace.json"):
        try:
            json.loads((ROOT / ".claude-plugin" / manifest).read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as e:
            all_errors.append(f".claude-plugin/{manifest}: {e}")

    director = ROOT / "skills" / "game-director" / "SKILL.md"
    if not director.exists():
        all_errors.append("Missing skill: game-director")
    else:
        all_errors.extend(validate_frontmatter(director, "game-director"))
        all_errors.extend(validate_refs(director))

    for skill in SKILLS:
        sdir = ROOT / "skills" / skill
        srep = {"tastes": 0, "words": 0, "urls": set()}
        if not sdir.exists():
            all_errors.append(f"Missing skill dir: {sdir}")
            report["skills"][skill] = srep
            continue

        skill_md = sdir / "SKILL.md"
        if not skill_md.exists():
            all_errors.append(f"{skill}: missing SKILL.md")
        else:
            all_errors.extend(validate_frontmatter(skill_md, skill))
            all_errors.extend(validate_refs(skill_md))

        for lang, refs_dir, gate_md in (
            ("en", sdir / "references", sdir / "TASTE_GATE.md"),
            ("ar", sdir / "references" / "ar", sdir / "references" / "ar" / "TASTE_GATE.md"),
        ):
            where = f"{skill}/{lang}"
            if not gate_md.exists() or len(gate_md.read_text(encoding="utf-8").split()) < 150:
                all_errors.append(f"{where}: missing or too short TASTE_GATE.md")
            else:
                all_errors.extend(validate_refs(gate_md))

            listed: set[str] = set()
            sources_md = refs_dir / "00_sources_and_benchmarks.md"
            if not sources_md.exists():
                all_errors.append(f"{where}: missing 00_sources_and_benchmarks.md")
            else:
                listed = cited_urls(sources_md.read_text(encoding="utf-8"))
                if len(listed) < 8:
                    all_errors.append(f"{where}: 00_sources_and_benchmarks.md has only {len(listed)} URLs (< 8)")

            for pf in PILLAR_FILES:
                p_path = refs_dir / pf
                perrs, pstats = validate_pillar(p_path)
                all_errors.extend([f"{where}/{e}" for e in perrs])
                if not p_path.exists():
                    continue
                urls = entry_urls(p_path)
                for url in sorted(set().union(*urls.values()) - listed):
                    all_errors.append(f"{where}/{pf}: URL not listed in 00_sources: {url}")
                if lang == "en":
                    all_errors.extend([f"{where}/{e}" for e in validate_index(p_path)])
                    srep["tastes"] += pstats["tastes"]
                    srep["words"] += pstats["words"]
                    srep["urls"] |= listed
                elif (sdir / "references" / pf).exists():
                    en_urls = entry_urls(sdir / "references" / pf)
                    for num in sorted(n for n in urls if urls[n] != en_urls.get(n)):
                        all_errors.append(f"{skill}/{pf} #{num:02d}: links differ between English and Arabic")

        report["skills"][skill] = srep
        report["totals"]["tastes"] += srep["tastes"]
        report["totals"]["words"] += srep["words"]
        report["totals"]["urls"] |= srep["urls"]

    # Counts describe the English edition; URLs are unique
    print(json.dumps({"totals": report["totals"], "error_count": len(all_errors), "skills": report["skills"]},
                     ensure_ascii=False, indent=2, default=len))

    if all_errors:
        print("\nERRORS:")
        for err in all_errors[:60]:
            print(f"  - {err}")
        if len(all_errors) > 60:
            print(f"  ... and {len(all_errors) - 60} more errors.")
        return 1

    print("\nALL VALIDATIONS PASSED.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
