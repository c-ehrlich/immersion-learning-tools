# Immersion Learning Tools home repo

This is the home repo for Christopher's immersion language-learning and Anki mining tools
(Japanese and Thai). It holds shared docs, agent instructions, and a setup script that
clones each child repo next to this file. Start cross-repo agent sessions here, not inside
a child repo.

## Child repos

The child repos are cloned into this folder by `./setup.sh` (list in `repos.txt`) and are
gitignored here; each has its own git history, branches, and remotes. If one is missing,
run `./setup.sh`. Commit inside the child repo, not in this one.

- `freegaku` (TypeScript, pnpm/Turborepo monorepo, Chrome MV3 extension + GitHub Pages web video player for YouTube/Netflix Anki mining with Yomitan): `./freegaku`. Public, default branch `main`. Read `SPEC.md` and `CONTEXT.md` first.
- `mineki` (Swift/SwiftUI iOS app for offline Anki vocabulary card creation with AnkiMobile delivery, Thai/Japanese/English dictionaries, sentence/word recording, translation, and optional Cloudflare Worker word audio): `./mineki`. Private, default branch `main`. Read its `AGENTS.md` first.
- `immersionkit-mining-ext` (TypeScript/Vite Chrome extension adding an "Add to latest Anki card" action to ImmersionKit via AnkiConnect): `./immersionkit-mining-ext`. Public, default branch `main`. Read its `AGENTS.md` first.
- `4989` (TypeScript, pnpm/Turborepo monorepo + Python corpus pipeline; searchable *4989* Japanese podcast corpus at `4989.c-ehrlich.dev` with Freegaku/Anki transcript card capture): `./4989`. Public, default branch `main`.
- `thaidict` (Python stdlib builder converting the Volubilis Thai–English dictionary into an importable Yomitan dictionary archive): `./thaidict`. Public, default branch `main`.
- `vocab-learn-order-t3` (TypeScript/Next.js static app at `vocab.c-ehrlich.dev` that ranks Japanese vocabulary lists by weighted frequency lists + JMdict and links to lookup/immersion tools including `4989単語調べ`): `./vocab-learn-order-t3`. Public, default branch `main`.

## Shared material in this repo

- `repos.txt` / `setup.sh`: manifest and clone/update script for all child repos.
- `screenshots/`: README screenshots for the projects.
- `AGENTS-PAPERCUTS.md`: friction agents ran into across any of these repos (see Papercuts below).

Put cross-repo docs, skills (`skills/<name>/SKILL.md`), and shared decisions here.
Repo-specific build, deploy, and test notes belong in that child repo.

## Papercuts

If tooling, setup, or docs slow you down in any of these repos, add an entry to
`AGENTS-PAPERCUTS.md` in this repo, not in the child repo: what you were doing, what
failed, your workaround, and what should change. Follow the rules at the top of that file.
In short, add lines and don't rewrite other entries, so that its union merge stays
conflict-free.
