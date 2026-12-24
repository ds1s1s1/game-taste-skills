<p align="center">
  <img src="assets/banner.png" alt="ورقة سيناريو: سطر الرعب المكرر «الظلام يعرف اسمك» مشطوب بالقلم الأحمر، ومكتوب بدله بخط اليد «نسيتي النور فوق المغسلة». A clichéd horror line struck out in red pen and rewritten by hand.">
</p>

<h1 align="center">Game Taste Skills</h1>

<p align="center">
  <b>ذائقة تصميم ألعاب لوكلاء البرمجة: 750 ذائقة في 5 تصنيفات، ومع كل تصنيف بوابة رفض</b>
</p>

<p align="center">
  Game design taste for coding agents: 750 principles across 5 genres, each genre with its own rejection gate.
</p>

<p align="center">
  <a href="#التثبيت">التثبيت</a> ·
  <a href="#المهارات">المهارات</a> ·
  <a href="#كيف-تشتغل">كيف تشتغل</a> ·
  <a href="#داخل-كل-ذائقة">داخل كل ذائقة</a> ·
  <a href="#المصادر">المصادر</a> ·
  <a href="#english">English</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-0f3d33"></a>
  <img alt="tastes: 750" src="https://img.shields.io/badge/tastes-750-d92f24">
  <img alt="genres: 5" src="https://img.shields.io/badge/genres-5-d92f24">
  <img alt="sources: 204" src="https://img.shields.io/badge/sources-204-0f3d33">
</p>

<div dir="rtl">

وكيل البرمجة يكتب لك نظام حوار نظيف وواجهة شغالة وخوارزمية توليد سليمة، ثم تفتح اللعبة وتلقاها ميتة. الشخصيات تشرح مشاعرها، والوحش مسار دورية، والمتجر جدول بيانات. الكود صحيح، والذي ناقص هو الذائقة.

هذه المكتبة تعطي الوكيل ذائقة محددة يقدر يطبّقها ويُحاسَب عليها. هذه أمثلة من داخلها:

</div>

<p align="center">
  <img src="assets/dead-vs-alive.png" alt="أربعة أسطر حوار من أربعة تصنيفات. في كل صف النسخة الميتة مشطوبة والنسخة الحيّة بجانبها. Four dialogue lines from four genres, each shown dead and then alive.">
</p>

<div dir="rtl">

## التثبيت

**في Claude Code**

</div>

```text
/plugin marketplace add ds1s1s1/game-taste-skills
/plugin install game-taste-skills@game-taste-skills
```

<div dir="rtl">

**في Antigravity**: انسخ المستودع كإضافة كاملة.

</div>

```bash
git clone https://github.com/ds1s1s1/game-taste-skills ~/.gemini/config/plugins/game-taste-skills
```

<div dir="rtl">

**أي أداة تدعم `SKILL.md`** (Cursor وCodex وغيرها): انسخ المهارة التي تحتاجها إلى مجلد المهارات داخل مشروعك. كل مجلد مهارة مكتفٍ بنفسه.

</div>

```bash
git clone https://github.com/ds1s1s1/game-taste-skills
mkdir -p my-game/.agents/skills
cp -r game-taste-skills/skills/psychological-horror-taste my-game/.agents/skills/
```

<div dir="rtl">

مجلد المهارات في Claude Code هو <code dir="ltr">.claude/skills</code>، وفي Cursor يصلح <code dir="ltr">.cursor/skills</code> أو <code dir="ltr">.agents/skills</code>. إذا ما ظهرت لك المهارة فراجع توثيق أداتك، لأن المسارات تتغير بين الإصدارات.

بعدها اطلب عادي:

> صمّم زعيم المنطقة الثانية بمهارة الأكشن روقلايت، ومرّره على بوابة الذائقة.

> راجع حوار المشهد الثالث. أحسّه مكتوب بالذكاء الاصطناعي.

## المهارات

| المهارة | التصنيف | من ألعابها المعيارية |
| --- | --- | --- |
| [`narrative-mystery-taste`](skills/narrative-mystery-taste/SKILL.md) | مغامرة سردية وغموض | Inscryption، Mouthwashing، Firewatch، Outer Wilds |
| [`noir-detective-taste`](skills/noir-detective-taste/SKILL.md) | تحقيق واستنتاج ومكتب نوار | Papers, Please، Obra Dinn، Golden Idol، Disco Elysium |
| [`cozy-sim-story-taste`](skills/cozy-sim-story-taste/SKILL.md) | محاكاة وإدارة بقصة وشخصيات | Stardew Valley، Spiritfarer، Dave the Diver، Potion Craft |
| [`action-roguelite-story-taste`](skills/action-roguelite-story-taste/SKILL.md) | أكشن روقلايت واستكشاف بقصة | Hades، Hollow Knight، Nine Sols، Katana ZERO |
| [`psychological-horror-taste`](skills/psychological-horror-taste/SKILL.md) | رعب نفسي وبقاء سردي | Signalis، Silent Hill 2، SOMA، Darkwood |

كل مهارة فيها 150 ذائقة مقسومة على خمسة محاور، 30 لكل محور: اللعب، القصة، الحوار، الألوان والواجهات والبيئات، الشخصيات. محور الحوار فيه ذوائق مخصصة للعربية: مستوى اللغة، والضمائر، وتعريب السخرية والتورية، واتجاه RTL داخل الفقاعات.

المحتوى كله نحو 465 ألف كلمة، و204 مصادر مختلفة.

## كيف تشتغل

المكتبة كبيرة، فالوكيل لا يقرأها كلها. `SKILL.md` فيه جدول يربط كل مهمة (زعيم، تويست، متجر، غرفة آمنة) بأرقام الذوائق المرشحة لها، فيقرأ القليل الذي يخصها.

</div>

<p align="center">
  <img src="assets/how-it-works.png" alt="أربع خطوات: تطلب طلبك، يقرأ الوكيل من 3 إلى 5 ذوائق من 150، يكتب النسخة الميتة أولاً، ثم يمر على بوابة الرفض. Four steps: you ask, the agent reads 3 to 5 of 150 entries, writes the dead version first, then passes the rejection gate.">
</p>

<div dir="rtl">

بوابة الرفض ملف مستقل في كل مهارة، اسمه `TASTE_GATE.md`. فيه عشر علامات رفض فوري، وعشرة أسئلة كل جواب فيها يحتاج دليلاً، وفحص للعربية.

مثال من تجربة فعلية: طلبنا نظام حوار لشخصية تستقبل البطلة بعد كل موت. شرط الرفض في الذائقة <code dir="ltr">03: 1</code> أسقط السطر الاحتياطي العام «أهلاً بعودتك»، فصار لكل نوع عدو جمل تخصه، من الرائحة والصوت وما يقطر من ملابسها.

الأرقام داخل الذوائق (مللي ثانية، نسب، أطوال أسطر) نقاط بداية للتجربة وليست قوانين. ورؤيتك للعبتك تغلب أي ذائقة هنا.

## داخل كل ذائقة

سبعة أقسام ثابتة. هذه ذائقة من مهارة الرعب، مختصرة:

</div>

<p align="center">
  <img src="assets/taste-anatomy.png" alt="ذائقة واحدة بأقسامها السبعة: الجوهر البشري، التنفيذ العملي، حيّ مقابل ميت، أمثلة موثّقة، الإنتاج، حدود الاستخدام، واختبار الذائقة. One entry with its seven sections annotated.">
</p>

<div dir="rtl">

النص الكامل في <a href="skills/psychological-horror-taste/references/03_dialogue_taste.md"><code dir="ltr">03_dialogue_taste.md</code></a>، الذائقة 23.

## المصادر

في كل مهارة ملف `references/00_sources_and_benchmarks.md` يشرح جمهور التصنيف وألعابه المعيارية ولماذا تموت الألعاب المقلدة فيه، ومعه قائمة المصادر: محاضرات GDC، ومقالات المطورين ومدوناتهم، ومقابلات، وتحليلات مراجعات Steam. كل رابط داخل أي ذائقة لازم يكون مسجّلاً في هذا الملف، والفحص الآلي يرفض غير ذلك.

الجمل المنسوبة لمصدر قورنت بنص الصفحة أو المحاضرة نفسها. ووصف ما يحدث داخل اللعبة مكتوب كملاحظة، بلا نسبة لأحد. بقيت صفحات قليلة تمنع القراءة الآلية ولم تُراجع بهذه الطريقة.

## محتويات المستودع

</div>

```text
skills/<name>/
  SKILL.md                 routing table: task -> entry numbers
  TASTE_GATE.md            instant rejects, 10 questions, Arabic check
  references/
    00_sources_and_benchmarks.md
    01_gameplay_taste.md
    02_story_taste.md
    03_dialogue_taste.md
    04_visuals_ui_env_taste.md
    05_character_taste.md
scripts/validate_skills.py
```

<div dir="rtl">

## الفحص

</div>

```bash
python scripts/validate_skills.py
```

<div dir="rtl">

بدون أي مكتبات إضافية. يتأكد أن كل محور فيه 30 ذائقة بترتيبها وأقسامها السبعة، وأن الروابط الداخلية وأرقام الذوائق في الجداول صحيحة، وأن كل رابط خارجي مسجّل في ملف المصادر. لا يقيس جودة الكتابة نفسها.

## المساهمة

لقيت رابطاً ميتاً، أو كلاماً منسوباً لمصدر ما قاله، أو مثالاً غير دقيق عن لعبة؟ [افتح بلاغاً](https://github.com/ds1s1s1/game-taste-skills/issues/new/choose) برقم الذائقة. وقبل أي تعديل اقرأ [CONTRIBUTING.md](CONTRIBUTING.md).

</div>

## English

Coding agents write clean dialogue systems and working UIs, and the game still comes out lifeless. This is a set of five agent skills that give them concrete, checkable taste for one genre at a time: narrative mystery, noir detective, cozy management sim, story-rich action roguelite, and psychological horror.

The banner shows the idea with one entry from the horror skill. An anonymous text message, first draft: *"The darkness knows your name... No one escapes their past..."* After the entry: *"You left the light on over the sink." / "Who is this?" / "I got it for you."*

Each skill has 150 entries, 30 for each of gameplay, story, dialogue, visuals/UI/environment, and characters. An entry covers why the idea works on people, how to do it with starting numbers, the same moment written dead and alive, sourced examples from the genre, when it backfires, and a pass/fail question. `SKILL.md` routes a task to the few entries that matter, so the agent never loads a whole file, and `TASTE_GATE.md` is the review it has to pass before showing you the result.

The body text is in Arabic. Titles, terms, and many dialogue samples are also in English, and an English prompt worked without trouble when tested with Claude. The dialogue files include guidance on writing and localizing game text in Arabic.

The library is about 465,000 words and cites 204 sources. Attributed statements were checked against the page or talk they cite; a few pages block automated reading and were not.

Install in Claude Code with the two `/plugin` commands above, or copy any folder from `skills/` into your tool's skills directory (`.agents/skills`, `.claude/skills`, `.cursor/skills`).

## License

[MIT](LICENSE). Game titles belong to their owners and are mentioned for commentary. The images use [IBM Plex Sans Arabic](https://github.com/IBM/plex) and [Aref Ruqaa](https://github.com/aliftype/aref-ruqaa), both under the SIL Open Font License.
