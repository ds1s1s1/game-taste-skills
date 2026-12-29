<div align="center">

[English](README.md) &middot; **العربية**

</div>

<p align="center">
  <img src="assets/ar/banner.png" alt="ورقة سيناريو: سطر الرعب المكرر «الظلام يعرف اسمك» مشطوب بالقلم الأحمر، ومكتوب بدله بخط اليد «نسيتي النور فوق المغسلة».">
</p>

<h1 align="center">Game Taste Skills</h1>

<p align="center" dir="rtl">
  <b>ذائقة تصميم ألعاب لوكلاء البرمجة: 750 ذائقة في 5 تصنيفات، ومع كل تصنيف بوابة رفض</b>
</p>

<p align="center" dir="rtl">
  <a href="#التثبيت">التثبيت</a> ·
  <a href="#المهارات">المهارات</a> ·
  <a href="#كيف-تشتغل">كيف تشتغل</a> ·
  <a href="#داخل-كل-ذائقة">داخل كل ذائقة</a> ·
  <a href="#المصادر">المصادر</a>
</p>

<p align="center">
  <a href="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml"><img alt="validate" src="https://github.com/ds1s1s1/game-taste-skills/actions/workflows/validate.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="license: MIT" src="https://img.shields.io/badge/license-MIT-0f3d33"></a>
</p>

<div dir="rtl">

وكيل البرمجة يكتب لك نظام حوار نظيف وواجهة شغالة وخوارزمية توليد سليمة، ثم تفتح اللعبة وتلقاها ميتة. الشخصيات تشرح مشاعرها، والوحش مسار دورية، والمتجر جدول بيانات. الكود صحيح، والذي ناقص هو الذائقة.

هذه المكتبة تعطي الوكيل ذائقة محددة يقدر يطبّقها ويُحاسَب عليها. هذه أمثلة من داخلها:

</div>

<p align="center">
  <img src="assets/ar/dead-vs-alive.png" alt="أربعة أسطر حوار من أربعة تصنيفات. في كل صف النسخة الميتة مشطوبة والنسخة الحيّة بجانبها.">
</p>

<div dir="rtl">

## التثبيت

**أي وكيل يدعم `SKILL.md`** (Claude Code وCodex وCursor وغيرها):

</div>

```bash
npx skills add ds1s1s1/game-taste-skills
```

<div dir="rtl">

أضف <code dir="ltr">--skill psychological-horror-taste</code> إذا تبي تصنيف لعبتك فقط.

**في Claude Code كإضافة**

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

**يدوياً**: كل مجلد داخل <code dir="ltr">skills/</code> مكتفٍ بنفسه. انسخ الذي تحتاجه إلى مجلد المهارات في مشروعك (<code dir="ltr">.claude/skills</code> في Claude Code، و<code dir="ltr">.agents/skills</code> في أغلب الأدوات).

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

المكتبة بنسختين كاملتين بنفس أرقام الذوائق: الإنجليزية في <code dir="ltr">references/</code> وهي التي يقرأها الوكيل، والعربية في <code dir="ltr">references/ar/</code>. إذا تبيه يقرأ العربية فاطلبها منه.

## كيف تشتغل

المكتبة كبيرة، فالوكيل لا يقرأها كلها. `SKILL.md` فيه جدول يربط كل مهمة (زعيم، تويست، متجر، غرفة آمنة) بأرقام الذوائق المرشحة لها، فيقرأ القليل الذي يخصها.

</div>

<p align="center">
  <img src="assets/ar/how-it-works.png" alt="أربع خطوات: تطلب طلبك، يقرأ الوكيل من 3 إلى 5 ذوائق من 150، يكتب النسخة الميتة أولاً، ثم يمر على بوابة الرفض.">
</p>

<div dir="rtl">

بوابة الرفض ملف مستقل في كل مهارة، اسمه `TASTE_GATE.md`. فيه عشر علامات رفض فوري، وعشرة أسئلة كل جواب فيها يحتاج دليلاً، وفحص للنص المكتوب، ومنه العربية، وفحص للوضوح: هل يفهم العمل من لا يملك إلا صفحته؟

مثال من تجربة فعلية: طلبنا نظام حوار لشخصية تستقبل البطلة بعد كل موت. شرط الرفض في الذائقة <code dir="ltr">03: 1</code> أسقط السطر الاحتياطي العام «أهلاً بعودتك»، فصار لكل نوع عدو جمل تخصه، من الرائحة والصوت وما يقطر من ملابسها.

الأرقام داخل الذوائق (مللي ثانية، نسب، أطوال أسطر) نقاط بداية للتجربة وليست قوانين. ورؤيتك للعبتك تغلب أي ذائقة هنا.

## داخل كل ذائقة

سبعة أقسام ثابتة. هذه ذائقة من مهارة الرعب، مختصرة:

</div>

<p align="center">
  <img src="assets/ar/taste-anatomy.png" alt="ذائقة واحدة بأقسامها السبعة: الجوهر البشري، التنفيذ العملي، حيّ مقابل ميت، أمثلة موثّقة، الإنتاج، حدود الاستخدام، واختبار الذائقة.">
</p>

<div dir="rtl">

النص الكامل في <a href="skills/psychological-horror-taste/references/ar/03_dialogue_taste.md"><code dir="ltr">03_dialogue_taste.md</code></a>، الذائقة 23.

## المصادر

في كل مهارة ملف `references/00_sources_and_benchmarks.md` يشرح جمهور التصنيف وألعابه المعيارية ولماذا تموت الألعاب المقلدة فيه، ومعه قائمة المصادر: محاضرات GDC، ومقالات المطورين ومدوناتهم، ومقابلات، وتحليلات مراجعات Steam. كل رابط داخل أي ذائقة لازم يكون مسجّلاً في هذا الملف، والفحص الآلي يرفض غير ذلك.

الجمل المنسوبة لمصدر قورنت بنص الصفحة أو المحاضرة نفسها. ووصف ما يحدث داخل اللعبة مكتوب كملاحظة، بلا نسبة لأحد. بقيت صفحات قليلة تمنع القراءة الآلية ولم تُراجع بهذه الطريقة.

## محتويات المستودع

</div>

```text
skills/<name>/
  SKILL.md                 routing table: task -> entry numbers
  TASTE_GATE.md            instant rejects, ten questions, text and clarity checks
  references/
    00_sources_and_benchmarks.md
    01_gameplay_taste.md
    02_story_taste.md
    03_dialogue_taste.md
    04_visuals_ui_env_taste.md
    05_character_taste.md
    ar/                    the same files in Arabic
scripts/validate_skills.py
```

<div dir="rtl">

## الفحص

</div>

```bash
python scripts/validate_skills.py
```

<div dir="rtl">

بدون أي مكتبات إضافية. يتأكد أن كل محور فيه 30 ذائقة بترتيبها وأقسامها السبعة، وأن الروابط الداخلية وأرقام الذوائق في الجداول صحيحة، وأن كل رابط خارجي مسجّل في ملف المصادر، وأن روابط كل ذائقة متطابقة في النسختين. لا يقيس جودة الكتابة نفسها.

## المساهمة

لقيت رابطاً ميتاً، أو كلاماً منسوباً لمصدر ما قاله، أو مثالاً غير دقيق عن لعبة؟ [افتح بلاغاً](https://github.com/ds1s1s1/game-taste-skills/issues/new/choose) برقم الذائقة. وقبل أي تعديل اقرأ [دليل المساهمة](CONTRIBUTING.ar.md).

## الرخصة

[MIT](LICENSE). أسماء الألعاب تعود لملاكها وتُذكر هنا لأغراض النقد والتحليل. تستخدم الصور خطَّي [IBM Plex Sans Arabic](https://github.com/IBM/plex) و[Aref Ruqaa](https://github.com/aliftype/aref-ruqaa) وكلاهما تحت رخصة SIL Open Font License.

</div>
