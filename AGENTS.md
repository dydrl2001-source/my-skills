# Personal agent skills

The user designated `https://github.com/dydrl2001-source/my-skills` as the canonical home for future custom skills. Update the source here when asked to customize these skills, then verify the relevant behavior. Follow [docs/CUSTOMIZATION.md](docs/CUSTOMIZATION.md) for distribution. Existing `skills/` and `.claude/` resources are separate legacy collections; preserve their files and do not automatically activate or publish all of them with the personal plugin.

This repository contains reusable skills in `.agents/skills/`:
- `diagram-design`: diagrams and visual explanations.
- `engineering-upgrades`: domain language, module boundaries and code review checks.
- `video-reader`: timestamped video frames and local speech transcription.
- `web-design`: audience, brand, user journey and working web actions.
- `card-news`: portable Korean PNG carousel rendering with a bundled licensed font.
- `emil-design-eng`: Emil Kowalski's UI polish, component and animation guidance (MIT; pinned upstream in PROVENANCE.md).
- `apple-design`: Apple-inspired fluid web interaction guidance (MIT; pinned upstream and adaptation in PROVENANCE.md).
- `web-design-guidelines`: original review adapter for Vercel's current Web Interface Guidelines.
- `hwpkit`: read and preview Korean Hangul documents, or create HWP/HWPX files from Markdown.
- `hwpx-editing`: edit and validate existing HWPX documents and templates.
- `clone-app`: rebuild mobile app screenshots as an Expo / React Native project with working local interactions.
- `clone-website`: rebuild web pages as editable code from observed layout, assets, and behavior.
- `true-web-clone`: preserve public frontend resources, animation, and runtime behavior in a local website copy.

For cloning skills, follow [docs/CLONING_TOOLS.md](docs/CLONING_TOOLS.md) and the skill's setup reference. Work in a separate app workspace; this skills repository is not an Expo or Next.js app. GitHub source installation, local runtime setup, and account-plugin deployment are separate operations.

Read the relevant skill's SKILL.md before use. Supporting resources live in that skill's directory. Explain results in the user's language. Existing authorization and task scope take precedence over optional setup prompts in imported guidance.

For each new website/page or substantial visual redesign, ask the user to choose or confirm the visual style before style-dependent creation, then wait for the answer. Keep that choice through the current task. The web-design skill contains the portable version of this personal preference.

For video runtime setup use Python 3.11–3.13 (3.12 recommended):
`python3 .agents/skills/video-reader/scripts/setup.py`
Then run `python3 .agents/skills/video-reader/scripts/run.py doctor`.
Setup needs PyPI network access. Online video retrieval and first speech model download need network access during execution or preloading. Do not claim videos were watched without reviewing generated frames and transcript status. Hosts without shell/Python cannot execute the video pipeline.

Card rendering needs Python with Pillow; read `.agents/skills/card-news/SKILL.md`. It can reuse the installed video runtime's Python or a separate compatible environment. Do not automatically install into the system interpreter. Open generated PNGs to verify the visual result.

Run tests with the video runtime interpreter: `python -m unittest discover -s tests -v`.
Build the portable plugin archive: `python scripts/build_plugin.py --output <outside-repo-path.zip>`.
Never commit private media, cookies, credentials, model caches or runtime environments.

## Skill selection
For substantive requests, use [skill-selection-guide](.agents/skills/skill-selection-guide/SKILL.md) to select existing capabilities, identify gaps, and compare public documentation. See [skill discovery](docs/SKILL_DISCOVERY.md). Reuse existing tools before considering additional packages.
