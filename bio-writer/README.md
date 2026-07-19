# Bio Writer

Written by Jessica Higgs.

A Claude skill that writes a professional **bio tailored to where it's going** — LinkedIn, a
resume/CV, or a speaker/event program — and **verifies it fits the exact character or word cap**.

Most bio generators take your facts and hand back one generic paragraph. This one works the way a
good editor does: it reads your **resume/CV** for the real material, asks what you want emphasized
and how it should read, then derives the *voice and format from the destination itself* — first
person and warm for LinkedIn, tight and no-pronoun for a resume summary, third person for an
event — instead of making you spell that out. And because bios live under hard limits, it counts
the result and holds it under the cap rather than guessing.

## What it does

1. **Reads your resume/CV** for the source facts — no invented titles, awards, or metrics.
2. **Takes your notes** — what to feature, warm vs. formal, anything to leave out.
3. **Derives voice + format from the destination:**
   - **LinkedIn (About):** first person, warm, hook first, keyword-aware.
   - **Resume / CV summary:** no pronouns, tight, achievement-led, ATS-aware.
   - **Event / speaker bio:** third person, and it asks for the organizer's specific fields
     (name + pronouns, title, talk title, credentials to feature).
4. **Enforces the length** — you give a character or word limit and it verifies the draft against
   it (`412 / 500 characters ✓`), tightening until it fits.
5. **Offers consistent variants** at other lengths from the same source, so your one-liner and
   your long-form don't contradict each other.

## Installing

**Claude Code / Claude Agent SDK / Cowork:** drop the `bio-writer/` folder into your skills
directory, then in a conversation just say something like:

> Write my LinkedIn about section. Here's my resume: [paste]. Lead with the AI work, keep it warm.

or

> I need a speaker bio, third person, 75 words, for a fintech conference.

## Customizing

The default voice and craft rules live in [`references/voice.md`](references/voice.md) — edit them
to match your taste (the defaults avoid em dashes and the usual AI tells, and keep the bio about
*you* rather than your employer's mission). Your in-conversation notes always override the
defaults.

## License

MIT — see [LICENSE](LICENSE).
