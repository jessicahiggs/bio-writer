# Bio Writer

Written by [jessicahiggs](https://github.com/jessicahiggs).

A Claude skill that writes a professional **bio tailored to where it's going** — LinkedIn, a
resume/CV, or a speaker/event program — and **verifies it fits the exact character or word cap**.

Most bio generators take your facts and hand back one generic paragraph. This one works the way a
good editor does: it reads your **resume/CV** for the real material, asks what you want emphasized
and how it should read, then derives the *voice and format from the destination itself* — first
person and warm for LinkedIn, tight and no-pronoun for a resume summary, third person for an
event — instead of making you spell that out. And because bios live under hard limits, it counts
the result and holds it under the cap rather than guessing.

## What it looks like

You give it a destination and a limit, it reads your resume, and it hands back a bio that fits —
counted, not guessed. A short exchange (illustrative, fictional person):

```text
You: Write my speaker bio for a design conference. Third person, 60 words.
     Here's my resume: [paste]. Lead with the accessibility work.

Bio Writer: A couple of event details so the intro lands right —
  • Name + pronouns as they should appear?
  • The talk title?

You: Priya Raman, she/her. Talk: "Designing for the Next Billion Users."

Bio Writer:
  Priya Raman is a product designer who builds technology for people the
  industry usually overlooks. Over the past decade she has led accessibility
  and inclusive-design work across fintech and health, shipping products used
  in more than 30 countries. She speaks widely on designing for the next
  billion users, and mentors early-career designers from underrepresented
  backgrounds.

  58 / 60 words ✓

  Want a LinkedIn version or a one-line intro from the same material?
```

Same facts, a different destination, a different bio — not just swapped pronouns. Ask for the
LinkedIn "About" next and it comes back first-person and warm; ask for a resume summary and it
comes back tight and no-pronoun. Every one is checked against its limit before you see it.

## What it does

1. **Reads your resume/CV** for the source facts — no invented titles, awards, or metrics.
2. **Takes your notes** — what to feature, warm vs. formal, anything to leave out.
3. **Derives voice + format from the destination:**
   - **LinkedIn (About):** first person, warm, hook first, keyword-aware.
   - **Resume / CV summary:** no pronouns, tight, achievement-led, ATS-aware.
   - **Event / speaker bio:** third person, and it asks for the organizer's specific fields
     (name + pronouns, title, talk title, credentials to feature).
4. **Enforces the length** — you give a character or word limit and it verifies the draft against
   it (`58 / 60 words ✓`), tightening until it fits.
5. **Offers consistent variants** at other lengths from the same source, so your one-liner and
   your long-form don't contradict each other.

## Installing

**Claude Code / Claude Agent SDK / Cowork:** drop the `bio-writer/` folder into your skills
directory, then in a conversation just say something like:

> Write my LinkedIn about section. Here's my resume: [paste]. Lead with the AI work, keep it warm.

or

> I need a speaker bio, third person, 75 words, for a fintech conference.

## Customizing

The default voice and craft rules live in [`bio-writer/references/voice.md`](bio-writer/references/voice.md) —
edit them to match your taste (the defaults avoid em dashes and the usual AI tells, and keep the
bio about *you* rather than your employer's mission). Your in-conversation notes always override
the defaults.

## License

MIT — see [LICENSE](LICENSE).
