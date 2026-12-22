# immersion-learning-tools

Home repo for Christopher's immersion language-learning and Anki mining tools. It holds
shared docs and agent instructions, and a script that clones the code repos into this
folder (they are gitignored here).

```sh
gh repo clone c-ehrlich/immersion-learning-tools
cd immersion-learning-tools
./setup.sh          # --ssh to clone over SSH, --pull to update existing clones
```

| Folder | What |
| --- | --- |
| `freegaku/` | Chrome extension + web player for mining Anki cards from YouTube and Netflix |
| `mineki/` | Personal iOS app for offline Anki vocabulary card creation (private) |
| `immersionkit-mining-ext/` | Chrome extension to mine ImmersionKit example sentences to Anki |
| `4989/` | Searchable *4989* Japanese podcast corpus (`4989.c-ehrlich.dev`) |
| `thaidict/` | Volubilis Thai–English dictionary builder for Yomitan |
| `vocab-learn-order-t3/` | Japanese vocabulary learning-order tool (`vocab.c-ehrlich.dev`) |
| `screenshots/` | Project screenshots used in this README |

`mineki` is private; the other repos are public. See [`AGENTS.md`](AGENTS.md) for how
agents should work across them.

---

## Projects

### 1. [freegaku](https://github.com/c-ehrlich/freegaku)

Chrome MV3 extension (plus a GitHub Pages web video player) for mining Anki cards from
**YouTube** and **Netflix**. Adds a synced subtitle sidebar (real and auto-generated
captions), conjugation-aware Japanese subtitle search, and a `+` button to attach sentence
audio, a screenshot, text, and a source link to the latest Yomitan-created Anki card.

![Freegaku on YouTube with Japanese subtitle sidebar and Anki mining button](screenshots/freegaku.jpg)

---

### 2. [mineki](https://github.com/c-ehrlich/mineki) *(private)*

Personal **iOS app** for creating Anki vocabulary cards offline and sending them directly
to AnkiMobile. Supports Thai, Japanese, and English, with photo capture and Apple Image
Playground card art, voice recording with silence trimming and hum reduction, on-device
Thai/Japanese → English sentence translation, and optional word audio via a Cloudflare
Worker.

<img src="screenshots/mineki.png" width="320" alt="Mineki iOS New Card screen with photo capture, sentence recording, and Thai dictionary lookup" />

---

### 3. [immersionkit-mining-ext](https://github.com/c-ehrlich/immersionkit-mining-ext)

**ImmersionKit Mining Helper** — Chrome extension that adds an `Add to latest Anki card`
button to ImmersionKit example rows, sending the selected sentence, image, and audio to
Anki via AnkiConnect.

![ImmersionKit example rows with Add to latest Anki card button](screenshots/immersionkit-mining-ext.jpg)

---

### 4. [4989](https://github.com/c-ehrlich/4989)

**4989単語調べ** ([4989.c-ehrlich.dev](https://4989.c-ehrlich.dev)) — Searchable Japanese
podcast corpus built from *4989* YouTube episodes and official blog scripts (aligned with
SudachiPy, `faster-whisper` for captionless episodes, and Yomitan deinflection), with
Freegaku/Anki transcript card capture.

![4989単語調べ search results with loaded video clip and synced Japanese transcript](screenshots/4989.png)

---

### 5. [thaidict](https://github.com/c-ehrlich/thaidict)

Python builder that converts the **Volubilis Thai–English Dictionary** (edition 26.2;
~100.8k entries, ~111.4k English senses) into an importable **Yomitan** dictionary zip
(`dist/volubilis-th-en-26.2-yomitan.zip`).

---

### 6. [vocab-learn-order-t3](https://github.com/c-ehrlich/vocab-learn-order-t3)

**Vocab Learn Order** ([vocab.c-ehrlich.dev](https://vocab.c-ehrlich.dev)) — Static
Next.js app for Japanese learners that ranks a pasted word list by weighted frequency
lists and JMdict, with quick lookup links to JPDB, YouGlish, ImmersionKit, and
`4989単語調べ`.

![Vocab Learn Order showing Japanese words ranked by suggested learn order](screenshots/vocab-learn-order-t3.png)
