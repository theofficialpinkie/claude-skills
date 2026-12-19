---
name: "cracked-gtm-follow-up"
description: "Use when Priyanka wants a follow-up email to a prospect or client after a call (e.g. 'write a follow up with Rodrigue', 'follow up from the call'), drafted from the call transcript into Gmail."
---

# Post-call follow-up email

Turn a sales call into a short follow-up email in Priyanka's voice, saved as a Gmail draft (never sent without her explicit yes). Short always beats thorough.

## 1. Pull everything together (silently, in parallel)
- **Call transcript**: Wispr Flow `search_meetings` with the company or contact name, `sort: start`, recent window. Open the latest call with `get_meeting` and `view_transcript` (char_limit 40000, page through the rest). Work from the transcript, not the summary. Skim earlier calls with the same account for pricing history.
- **Account memory**: read the matching `/areas/<company>.md` file and `/areas/cracked-gtm.md` for pricing stance and past offers.
- **Email thread**: Gmail `search_threads` for the contact or company (newer_than:30d), then `get_thread` on the relevant thread. Copy recipient addresses ONLY from `get_thread` sender/recipient fields, never from search previews.
- **Calendar**: find the next scheduled meeting with this account (Wispr Flow `search_calendar_events` / `list_upcoming_meetings`, or accepted invites in Gmail) so the closing line names the right timing.
- **Promises made on the call**: note what we said we'd send or do (a proposal, a client reference intro, a launch agency intro) and who owns it.

## 2. Give Priyanka a short read on the call first
In the chat reply, alongside the draft, cover briefly:
- The buyer's core pain in their own words, especially what they kept coming back to
- What actually changed in what the buyer wants (scope, structure, timing)
- Budget signals and how they compare to our offer
- Hooks the buyer handed us (a planned hire, a launch, a priority beyond sales)
- What the buyer was NOT excited about (e.g. having their LinkedIn managed), so it gets played down in the email and proposal
- Which ideas came from Khaled or Priyanka rather than the buyer
- Honest pushback where useful, e.g. if we have been dropping price without being asked, say so and suggest holding the line

## 3. Locked format (latest, from the Vicaro email she sent, Dec 2026)

```
Hey Amit,

Great chatting with you yesterday. Here's a quick recap of the call, and I've linked a proposal below.

Vicaro Current State

- You need more pipeline. You're currently at 7 demos/week but would like more volume, even with high conversion
- Sales so far has been all founder-led and mostly warm intros, and you're now hiring more than one salesperson in the US
- Trust is the biggest hurdle, since your agents get write access to a company's most sensitive data
- You want a brand any CIO sees as a legit option, not a small startup
- There's no email outbound yet, and X has been challenging to kickstart

Where Cracked GTM Can Help

- We own outbound to the AI transformation buyer (CIOs, heads of IT and heads of AI transformation) on LinkedIn and email, to grow your weekly demo count
- We use small CIO dinners and creative ideas (like Khaled's croissant drop) as the reason to reach out, so outbound stands out and builds the community around Vicaro at the same time
- LinkedIn and X posting that keeps iterating the positioning and messaging enterprise buyers trust
- Working with your agents to sharpen website positioning and overall company branding
- Help hiring top US sales and growth talent through Khaled's Monopoly Money community

GTM Proposal  (hyperlinked to https://crackedgtm.ai/vicaro)
password: vicaro

Khaled will connect you with a client reference shortly. Let us know if you have any questions before we connect next Wednesday.

Talk soon,
Priyanka Sundhar
Cofounder | Cracked GTM  (hyperlinked to https://crackedgtm.ai)
```

**Greeting and opener**
- "Hey {first name},"
- Match the day it goes out. Sent the same day as the call: "Great chatting with you today." Sent later: "Great chatting with you yesterday." (or the weekday). Never say "today" for a call that wasn't today.
- Second sentence names what's coming: "Here's a quick recap of the call, and I've linked a proposal below." (or "attached our deck below." when it's a deck after an initial call with no proposal yet)

**"<Company> Current State"** (3 bullets, tightly targeted)
- Lead with the pain the buyer mentioned most, stated plainly. Groundwork they've already done is optional and goes last.
- Build bullets from near-verbatim transcript quotes, one fact per bullet, in Priyanka's tone. Be accurate to what they said. Quote a memorable word they used for their own problem (e.g. Marketing has mostly been "vibes").
- Plain words, no shorthand.

**"Where Cracked GTM Can Help"** (3 bullets, tightly targeted)
- Exactly three bullets in each section (Dec 2026 feedback). Cut anything not core to the buyer's main pain, even if discussed (partner referrals, hiring help), and raise it live instead. The Vicaro example above predates this rule.
- When the founder or CEO has a standout profile, lead outbound with their profile ("leading with Bindia's profile"), not "their network".
- Each bullet answers a pain from the current state section.
- Give the offer a buyer-specific name where it fits (e.g. "your experimentation unit" for InMarket).
- No pricing unless it was discussed on the call.
- Lead with outbound when the pain is pipeline, written as ownership ("We own outbound to {buyer} on LinkedIn and email, to grow your weekly demo count"). Name the buyer titles from the call.
- Never list events or creative stunts as a standalone bullet. They are the reason outbound gets a reply: "We use small {buyer} dinners and creative ideas (like Khaled's croissant drop) as the reason to reach out, so outbound stands out and builds the community around {company} at the same time." Stunts are ideas and advisory, not a promise to run them.
- If the buyer siloes sales and marketing, lead with unifying them into one motion (core Cracked GTM thesis).
- Work with what the buyer already has (e.g. "Working with your agents to..." when their agents ship changes).
- Include hiring help (Monopoly Money, 20% placement) when they're hiring.
- Don't pitch paid add-ons the buyer didn't raise (e.g. a separate brand sprint). Bring those up live if at all.
- Keep these bullets in sync with the proposal's plan, wording close enough that the email and proposal read as one story. The email is the source of truth: when Priyanka edits the email, update the proposal to match, never the reverse.

**Proposal or deck line**
- When a proposal page exists on crackedgtm.ai, link it instead of attaching a PDF: a line "GTM Proposal" hyperlinked to https://crackedgtm.ai/{slug}, then the password on the next line (the password equals the slug).
- After an initial call with no proposal yet, attach the deck instead: "I've attached our deck with case studies below." Use the newest deck she has already sent (search her Sent mail for the latest "Cracked_GTM" PDF, download it with download_gmail_attachment and attach it), or, when a custom deck was built for this buyer, leave the attachment off and tell her to export that deck as PDF and attach it. First-call decks carry no pricing slide.

**After an initial call where we promised a custom plan** (Earthena, Arcessio, Dec 2026)
- Close with the plan promise, timing and who's joining, e.g. "Khaled and I will put together a custom launch plan with pricing before Tuesday, and we're looking forward to meeting Bindia then."
- Offer the customer reference in one line if it came up.

**After a pilot proposal call** (InMarket, Dec 2026)
- Opener: "I've attached our deck and linked a step by step plan that maps out the pilot, including what we'd need from your team and time estimates."
- Sections "Approach to Get {X} meetings in {N} weeks" (3 bullets) and "Success Criteria (Tiered)" (top tier moves to a longer plan, middle tier means tweaks, zero still gets a full audit and learnings), then a "Mutual Action Plan" line linked to the shared sheet
- Close with the paperwork step, then the usual questions line naming the check-in day

**Close**
- Restate promises made on the call with the owner, e.g. "Khaled will connect you with a client reference shortly."
- Then "Let us know if you have any questions before we connect {relative day, e.g. next Wednesday}."
- No questions by default. Only add a "Two questions for you" block when Priyanka asks for it.
- Sign-off is always "Talk soon," then "Priyanka Sundhar" then "Cofounder | Cracked GTM" with Cracked GTM linked to crackedgtm.ai.

**After a proposal / pricing call** (same format, plus pricing)
- After the current state section, recap pricing as concise bullets, each option a short header line like "Option 1, $6.66K/mo (advisory)" followed by 2 to 3 bullets, then a "Both options" block for shared terms
- One sentence proposing the next step (e.g. a one week diagnostic with two days in person)
- No deck line (they already know us)

Proposal call example (Morphean; she asked for the two questions here)

```
Hi Rodrigue,

Thanks for making the call work from the train today. Quick recap of where we landed.

Option 1, $6.66K/mo (advisory)
- Strategic advisory plus the partnership audit
- Social concepts with your team to build the Morphean brand
- We coach your team on running outbound

Option 2, $10K/mo (embedded)
- Khaled and I embedded with your team
- We build the materials, work with partners and drive outbound ourselves

Both options
- 3 months with a check-in
- Success fee of 10% on revenue we help move

Before either, we'd start with a one week diagnostic, including two days in person with your team next week.

Two questions for you
1. What budget do you have in mind for the diagnostic week?
2. Which two days next week work best, and should we meet in London or Switzerland?

Talk tomorrow,
Priyanka
```

## Voice rules (hard)
- No em dashes anywhere
- No colons in the body copy (section headers end without one; the password line is the one exception, as she sends it)
- Casual and conversational, like she wrote it; not salesy, no engineered lines
- Only include prices and terms actually said on the call; do not invent numbers or quote a price the buyer asked to hold off on

## 4. Save and share
- Create it with Gmail `create_draft` from priyanka@crackedgtm.ai. To: the main contact. Cc: other prospect attendees on the call and khaled@crackedgtm.ai when he was on the call. Subject "<Company> <> CrackedGTM".
- Only cc people whose address is confirmed in a thread, and only people who were on the call; if an invite to someone bounced, leave them off and say so.
- For edits, use `update_draft` on the same draft id when the draft has no attachment. `update_draft` drops attachments, so for a draft with a file, create a new draft with the file and delete the old one, leaving exactly one draft.
- In the reply, give the Gmail link and paste the full email text in a quote block so she can read it without opening Gmail.
- Never send. If she asks to send, confirm recipients first.
- When she pastes her own edited version and asks "good to send?", check it against this skill (accuracy to the call, link vs attachment wording, day in the opener, colons) and list only the fixes.

## 5. Keep this skill improving
Whenever Priyanka gives feedback on a follow-up (format, sections, tone, what to always or never include), or sends a version that differs from the draft, apply it to the current draft AND, in the same turn, propose an update to this skill with `propose_skills` (kind improvement, target cracked-gtm-follow-up) capturing the rule, updating the locked example if the format changed. Keep rules short, and keep one-off tweaks for a single deal in that draft only. The skill is backed up in the GitHub repo theofficialpinkie/claude-skills (skills/cracked-gtm-follow-up/SKILL.md); push the updated copy there too.