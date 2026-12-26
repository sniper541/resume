# Portfolio and projects design

Built from `site/index.html`, `site/style.css` and `site/fonts/manrope.css`. This document stays outside the publicly served site. The implementation remains static HTML/CSS with inline JavaScript for language selection and section indication. Scope includes the main portfolio and the redesigned `/projects/` page, built from `site/projects/index.html` and `site/projects/style.css`. The existing PDF remains unchanged.

## Palette and surfaces

- Background: `#090f17`; text: `#f2f6fc`; muted text: `#a8b7ca`; secondary text: `#cbd7e6`.
- Mint accent: `#64e6c1`; company-name blue: `#9dc7ff`; separators: `#293849`. Surface tokens are `#111c29` and `#1a2a3b`.
- Header: `#101924f5`, 12px radius, `0 8px 30px -16px #000b` shadow. Navigation items use 7px radii; buttons use 8px.
- Evidence strip: 110-degree gradient from `#172635` to `#101b29`, 12px radius. Skills cards use `#131f2d`, 12px radius and `0 12px 32px -22px #000a` shadows.
- All three employment cards share the same 130-degree `#162433` to `#101a27` gradient, 16px radius and `0 18px 50px -22px #0009` shadow. The current employer receives no special surface treatment.
- Platform panel: 120-degree `#183339`, `#13222f` at 62%, `#182839` gradient, 16px radius and `0 24px 64px -30px #000c` shadow. Portrait: 16px radius and `0 24px 60px -24px #000c` shadow.

## Typography and spacing

Onest gives headings and the nameplate a geometric display voice; Golos Text carries body copy, navigation and metadata. Both families support Cyrillic and Latin, are served through local variable WOFF2 subsets with `font-display: swap`, and use Segoe UI/sans-serif fallbacks. Font weights are 400–800 for Onest and 400–700 for Golos Text. Google Fonts supplies the original files; `onest-OFL.txt` and `golostext-OFL.txt` preserve their SIL Open Font Licenses. No remote font requests are made.

Body text is 16px with 1.75 line height. Desktop H1 uses `clamp(3.2rem, 6.25vw, 6rem)`, weight 600, 1.08 line height and −.04em tracking. H2 uses `clamp(2rem, 3.4vw, 3rem)`, weight 600, 1.22 line height and −.035em tracking. H3 defaults to 1.2rem, weight 700 and 1.45 line height. The role is 1.25rem; introductory copy is 1.1rem with 1.8 line height. Skill headings are 1rem; employment bullets are .92rem. Headings use balanced wrapping.

The main content and header cap at 1200px with 40px desktop side gutters. The hero uses a 1.45:1 two-column layout, 88px gap and 68px/48px vertical padding. Sections start with 88px top spacing; section headings have 36px bottom spacing. Employment cards use 36px padding, a 220px metadata column, 36px column gap and 20px between cards. Skills use four columns, 16px gaps and 24px padding. The platform panel has 48px padding. Buttons have a 48px minimum height and 12px/20px padding.

## Responsive behavior

- At 1100px and below: side gutters become 24px, hero gap becomes 48px, skills and evidence become two columns, and employment metadata narrows to 170px with 30px padding.
- At 767px and below: gutters become 16px; the header remains fixed at the top and navigation moves onto its second row. The body reserves 124px for the header. The hero, employment cards, profile content, platform content and education stack. The portrait becomes a 104px column beside contacts, with 12px radius. Sections use 56px top spacing; employment cards use 26px padding. H1 uses `clamp(2.9rem, 12.5vw, 4.7rem)` and H2 uses `clamp(1.75rem, 7vw, 2.5rem)`.
- At 480px and below: skills become one column, the portrait column becomes 90px and employment padding becomes 24px. The page has a 320px minimum width.

## Navigation, contact and accessibility

Navigation is fixed at `top: 0` on desktop and mobile. The body reserves 88px on desktop and 124px on mobile. The brand is plain text, without a link or accent dot. Profile, experience and skills retain their anchor IDs; projects and PDF retain their existing destinations. Native smooth anchor scrolling uses a 96px desktop offset and 144px mobile offset. An IntersectionObserver marks the visible section with `.is-current`, mint text, `#182e30` background and `aria-current="location"`.

The hero's primary contact button opens the original Telegram destination. Secondary actions open the PDF and projects. The closing contact section repeats the original `mailto:sniper28.06@mail.ru` address and Telegram link. The phone contact and closing introductory sentence have been removed. RU/EN selection updates marked text, document language, title and the switch's accessible label, and persists locally when storage is available.

Keyboard users receive a visible skip link and 2px mint focus outlines with 5px offsets. The language switch has a 44px minimum height and a focus outline around its label. The first keyboard event disables the hero entrance animations. With no reduced-motion preference, copy enters over 520ms and portrait over 650ms using `cubic-bezier(.23,1,.32,1)`; content remains visible by default. Reduced motion disables these entrances, smooth scrolling, control transitions and button press scaling. Print styling removes navigation/actions, dark backgrounds, shadows and animation.

## Media provenance

The real portrait is the unchanged user-provided `site/img/photo.jpg`. It is the main page's only shipping raster image. CSS controls its crop and presentation; The new translite bot and Wb_print covers are generated presentation artwork based on the original screenshots; they do not represent a shipped redesign of those applications.

## Projects system and media provenance

The six cards appear in this order: FinLab, RKF Service, Любимая дача, server control panel, translite bot and Wb_print. Desktop uses two columns with 28px gaps; gaps become 20px at 1020px and below. At 767px and below, the gallery becomes one column with 24px gaps. Cards use a 140-degree `#162433` to `#101a27` gradient, 16px radius and `0 20px 50px -24px #000b` shadow. Body padding is 28px, reduced to 24px at 1020px. Card headings use `clamp(1.5rem, 2vw, 2rem)` and 1.7rem on mobile; descriptions are 1rem with 1.75 line height on desktop and mobile. Core stacks, native `<details>` disclosures and preview/access actions remain distinct. Disclosure summaries and preview links have 44px minimum heights and keyboard focus outlines. The projects navigation item uses `aria-current="page"`.

Images use 16:10 containers and `object-fit: contain` to preserve the full uncropped source at rest. Clicking an image or preview link opens a native modal dialog inside the page. Its 48px close control remains separate from the artwork; Escape and clicking the backdrop also close it. Native dialog focus isolation is preserved. Closing restores the activating link and the previous scroll position. A localized alert replaces the image if loading fails. Images fit inside the viewport without cropping. The requested user PNGs are converted without retouching: `fin.png` to `finlab-preview.webp`, `rkf.png` to `rkf-preview.webp`, `dacha.png` to `dacha-preview.webp`, and `scripts.png` to `server-panel.webp`. The two original translite bot and Wb_print screenshots remain as source assets. Their replacement covers, `translite-presentation.webp` and `wb-print-presentation.webp`, are 1672×941 (approximately 16:9), generated with imagegen using those screenshots as factual references, and encoded as WebP. They use the dark navy cinematic presentation style requested by the user. These six images supplement the unchanged main portrait; The new translite bot and Wb_print covers are generated presentation artwork based on the original screenshots; they do not represent a shipped redesign of those applications.

One 480ms introduction animation moves the projects heading/copy upward from 16px with partial opacity. Hover-capable devices receive a small 1.025 image zoom over 240ms. Both effects require no reduced-motion preference; reduced motion removes image transitions, and the first keyboard event disables the introduction animation. Native details expand immediately without animation. Projects reuse the local fonts, shared palette, fixed header and RU/EN preference; inline JavaScript also translates image alt text and accessible navigation labels.
