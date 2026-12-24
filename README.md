<h1 align="center">Game Taste Skills</h1>

<p align="center">
  <b>ذائقة تصميم ألعاب لوكلاء البرمجة: 750 ذائقة في 5 تصنيفات، ومع كل تصنيف بوابة رفض</b><br>
  Game design taste for coding agents: 750 principles across 5 genres, each genre with its own rejection gate.
</p>

<p align="center">
  <a href="#التثبيت">التثبيت</a> ·
  <a href="#المهارات">المهارات</a> ·
  <a href="#كيف-تشتغل">كيف تشتغل</a> ·
  <a href="#المصادر">المصادر</a> ·
  <a href="#english">English</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license" src="https://img.shields.io/badge/license-MIT-blue"></a>
  <img alt="tastes" src="https://img.shields.io/badge/tastes-750-informational">
  <img alt="genres" src="https://img.shields.io/badge/genres-5-informational">
</p>

<div dir="rtl">

وكيل البرمجة يكتب لك نظام حوار نظيف وواجهة شغالة وخوارزمية توليد سليمة، ثم تفتح اللعبة وتلقاها ميتة. الشخصيات تشرح مشاعرها، والوحش مسار دورية، والمتجر جدول بيانات. الكود صحيح، والذي ناقص هو الذائقة.

هذه المكتبة تعطي الوكيل ذائقة محددة يقدر يطبّقها ويُحاسَب عليها. كل ذائقة فيها الدافع البشري وراءها، وخطوات بأرقام، ونفس اللحظة مكتوبة مرتين (حيّة وميتة)، وأمثلة بروابط من ألعاب التصنيف، ومتى تخرب اللعبة لو بالغت فيها، وسؤال فحص مع شرط رفض.

## المهارات

| المهارة | التصنيف | من ألعابها المعيارية |
| :--- | :--- | :--- |
| [`narrative-mystery-taste`](skills/narrative-mystery-taste/SKILL.md) | مغامرة سردية وغموض | Inscryption، Mouthwashing، Firewatch، Outer Wilds |
| [`noir-detective-taste`](skills/noir-detective-taste/SKILL.md) | تحقيق واستنتاج ومكتب نوار | Papers, Please، Obra Dinn، Golden Idol، Disco Elysium |
| [`cozy-sim-story-taste`](skills/cozy-sim-story-taste/SKILL.md) | محاكاة وإدارة بقصة وشخصيات | Stardew Valley، Spiritfarer، Dave the Diver، Potion Craft |
| [`action-roguelite-story-taste`](skills/action-roguelite-story-taste/SKILL.md) | أكشن روقلايت واستكشاف بقصة | Hades، Hollow Knight، Nine Sols، Katana ZERO |
| [`psychological-horror-taste`](skills/psychological-horror-taste/SKILL.md) | رعب نفسي وبقاء سردي | Signalis، Silent Hill 2، SOMA، Darkwood |

كل مهارة فيها 150 ذائقة مقسومة على خمسة محاور، 30 لكل محور: اللعب، القصة، الحوار، الألوان والواجهات والبيئات، الشخصيات. محور الحوار فيه ذوائق مخصصة للعربية: مستوى اللغة، والضمائر، وتعريب السخرية والتورية، واتجاه RTL داخل الفقاعات.

المحتوى كله نحو 465 ألف كلمة، و204 مصادر مختلفة.

## كيف تشتغل

المكتبة كبيرة، فالوكيل لا يقرأها كلها. يمشي على أربع خطوات:

1. يفتح `SKILL.md` للتصنيف المناسب، وفيه جدول يربط كل مهمة (زعيم، تويست، متجر، غرفة آمنة) بأرقام الذوائق المرشحة لها.
2. يختار من 3 إلى 5 ذوائق ويقرأها وحدها من ملف المحور، ويكتب ما الذي سيفعله بسبب كل واحدة.
3. يكتب النسخة الميتة من الفكرة أولاً، ثم يبني ما يخالفها.
4. يمرّر الناتج على `TASTE_GATE.md`: عشر علامات رفض فوري، وعشرة أسئلة كل جواب فيها يحتاج دليلاً، وفحص للعربية. الذي يسقط يُعاد بناؤه، ويرفق الوكيل تقريراً بما طبّقه.

الأرقام داخل الذوائق (مللي ثانية، نسب، أطوال أسطر) نقاط بداية للتجربة وليست قوانين. ورؤيتك للعبتك تغلب أي ذائقة هنا.

## التثبيت

**Claude Code**

</div>

```text
/plugin marketplace add ds1s1s1/game-taste-skills
/plugin install game-taste-skills@game-taste-skills
```

<div dir="rtl">

**Antigravity**: انسخ المستودع كإضافة كاملة.

</div>

```bash
git clone https://github.com/ds1s1s1/game-taste-skills ~/.gemini/config/plugins/game-taste-skills
```

<div dir="rtl">

**أي أداة تدعم `SKILL.md`** (Cursor وCodex وAntigravity وغيرها): انسخ المهارة التي تحتاجها إلى مجلد المهارات داخل مشروعك. كل مجلد مهارة مكتفٍ بنفسه.

</div>

```bash
git clone https://github.com/ds1s1s1/game-taste-skills
mkdir -p my-game/.agents/skills
cp -r game-taste-skills/skills/psychological-horror-taste my-game/.agents/skills/
```

<div dir="rtl">

مجلد المهارات في Claude Code هو `.claude/skills`، وفي Cursor يصلح `.cursor/skills` أو `.agents/skills`. إذا ما ظهرت لك المهارة فراجع توثيق أداتك، لأن المسارات تتغير بين الإصدارات.

بعدها اطلب عادي:

> صمّم زعيم المنطقة الثانية بمهارة الأكشن روقلايت، ومرّره على بوابة الذائقة.

> راجع حوار المشهد الثالث. أحسّه مكتوب بالذكاء الاصطناعي.

## المصادر

في كل مهارة ملف `references/00_sources_and_benchmarks.md` يشرح جمهور التصنيف وألعابه المعيارية ولماذا تموت الألعاب المقلدة فيه، ومعه قائمة المصادر: محاضرات GDC، ومقالات المطورين ومدوناتهم، ومقابلات، وتحليلات مراجعات Steam. كل رابط داخل أي ذائقة لازم يكون مسجّلاً في هذا الملف، والفحص الآلي يرفض غير ذلك.

الجمل المنسوبة لمصدر قورنت بنص الصفحة أو المحاضرة نفسها. ووصف ما يحدث داخل اللعبة مكتوب كملاحظة، بلا نسبة لأحد. بقيت صفحات قليلة تمنع القراءة الآلية ولم تُراجع بهذه الطريقة.

إذا لقيت رابطاً ميتاً أو مثالاً غير دقيق عن لعبة، افتح issue برقم الذائقة.

## الفحص

</div>

```bash
python scripts/validate_skills.py
```

<div dir="rtl">

بدون أي مكتبات إضافية. يتأكد أن كل محور فيه 30 ذائقة بترتيبها وأقسامها السبعة، وأن الروابط الداخلية وأرقام الذوائق في الجداول صحيحة، وأن كل رابط خارجي مسجّل في ملف المصادر. لا يقيس جودة الكتابة نفسها.

</div>

## English

Coding agents write clean dialogue systems and working UIs, and the game still comes out lifeless. This is a set of five agent skills that give them concrete, checkable taste for one genre at a time: narrative mystery, noir detective, cozy management sim, story-rich action roguelite, and psychological horror.

Each skill has 150 entries, 30 for each of gameplay, story, dialogue, visuals/UI/environment, and characters. An entry covers why the idea works on people, how to do it with starting numbers, the same moment written dead and alive, sourced examples from the genre, when it backfires, and a pass/fail question. `SKILL.md` routes a task to the few entries that matter, so the agent never loads a whole file, and `TASTE_GATE.md` is the review it has to pass before showing you the result.

The body text is in Arabic. Titles, terms, and many dialogue samples are also in English, and an English prompt worked without trouble when tested with Claude. The dialogue files include guidance on writing and localizing game text in Arabic.

The library is about 465,000 words and cites 204 sources. Attributed statements were checked against the page or talk they cite; a few pages block automated reading and were not.

Install in Claude Code with the two `/plugin` commands above, or copy any folder from `skills/` into your tool's skills directory (`.agents/skills`, `.claude/skills`, `.cursor/skills`).

## License

[MIT](LICENSE). Game titles belong to their owners and are mentioned for commentary.
