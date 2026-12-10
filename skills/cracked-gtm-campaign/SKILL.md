---
name: "cracked-gtm-campaign"
description: "Use when Priyanka types \"cracked gtm campaign\", asks for Cracked GTM HeyReach updates, an ICP refresh, or the next Cracked GTM outbound campaign to book meetings for Cracked itself."
---

# Cracked GTM campaign machine

Goal: a packed calendar of qualified meetings for Cracked GTM. Rank every decision by meetings booked > positive replies > replies > accepts. Every campaign should beat the last on accept rate and reply rate of accepted.

This is for Cracked GTM's OWN pipeline. Client campaigns (Kalpa, Goodshelf, Dynamite) have their own skills and workspaces.

```
0 Load hub doc -> 1 HeyReach results -> 2 Win/loss patterns -> 3 Recommend next campaign
   [GATE 1: build this list?]
4 Build list -> 5 Dedupe -> 6 Score against ICP
   [GATE 2: approve list]
7 Copy (change ONE thing vs the winner)
   [GATE 3: launch?]
8 Launch -> 9 Update hub doc
```

## 0. Load context
- Read the hub doc "Cracked GTM Campaign Hub" (Claude Docs, https://claude.ai/artifact/UHePu6jHmS7uLGo6XZZZ8p) with the Claude Docs read tool. It holds the ICP, signal strategies, REPLICATE/AVOID playbook, campaign log and open items. Never ask Priyanka to repeat ICP info that is in the doc.
- If it can't be read, use the fallback facts at the bottom and say so.

## 1. HeyReach results
- Workspace Crackedgtm (id 165815) via mcp__HeyReach_MCP_Server__. Senders 256834 Priyanka, 257322 Khaled.
- Prefer SQL over the API (the stats API rate-limits fast): Graphed schema heyreach_zjaex4. Tables repeat snapshot rows, so ALWAYS dedupe per (campaign_id, profile url) with max() before counting. Working query pattern:
  - per lead: max(lead_connection_status IN ('ConnectionSent','ConnectionAccepted')) sent, max(lead_connection_status='ConnectionAccepted') accepted, max(lead_message_status='MessageReply') replied
  - then sum per campaign, join campaigns grouped by id with any(name). Avoid aliasing an inner column the same name as the outer aggregate.
- Replies: inbox_messages where sender = 'CORRESPONDENT', joined to inbox_conversations. Khaled's inbox is mostly non-campaign noise, so only count replies from leads in a Cracked campaign.
- Show one table: campaign, sender, list, sent, accept %, reply % of accepted, positive replies, meetings (from the doc log). Then sort new replies into interested / not now / wants in-house hire / not a fit / noise, and flag any unanswered interested reply.
- List paused campaigns with leads stuck mid-sequence and recommend resume or kill.

## 2. Win/loss patterns
- Compare campaigns on list source, segment, sender, opener, length, proof used, CTA, gift or in-person angle.
- 50+ connection requests before a pattern counts; else label early signal.
- Output REPLICATE and AVOID lists and merge into the doc (newer evidence wins).

## 3. Recommend next campaign
One recommendation, one alternative max: segment, why, exact targeting, sources, the ONE variable being tested, and the number that counts as a win (beat the best accept and reply rate in the log).
Segments in priority order unless the doc's open items say otherwise:
1. ICP founders with a live hiring signal (first GTM, founding growth, founding AE role)
2. ICP founders who raised after their accelerator in the last 6 months
3. ICP founders who pivoted or relaunched in the last 12 months
4. City campaigns tied to where Priyanka is physically (in-person coffee angle)
5. VCs and platform leads (portfolio referral angle)
6. Separate segment, separate copy: Series A+ and European companies like Morphean (zero-to-one for bigger companies). Never mix with the founder ICP.

GATE 1: AskUserQuestion "Build this list?" Build it (Recommended) / Change targeting / Skip.

## 4. Build the list
- Clay mcp__Clay__search-companies for companies (location, size 1 to 10, founded in last 3 years, description contains accelerator names), then mcp__Clay__search-contacts with founder titles, limit 1 to 2 by clay_company_id. Run Clay calls in pairs (concurrency limit).
- VC lists: search-contacts on fund domains with titles Partner, Principal, Investor, Head of Platform, Portfolio Operations, location filter. Drop LPs, mentors, advisors, fellows. Platform and portfolio-ops people are the best referral targets.
- Signal sources (see the doc): YC jobs board and workatastartup for GTM hires; YC launches and funding news for post-YC rounds; YC directory renames and Product Hunt relaunches for pivots; founder-sales coach testimonial pages for the sales-coach signal.
- Women and underrepresented founders: ONLY from self-identified, opt-in sources (YC opt-in founder lists, portfolios of Fearless Fund, All Raise, Female Founders Fund, Ada Ventures, Backed, Precursor, Pipeline Angels, TiE, diaspora press the founder chose to do). Never infer ethnicity or gender from names or photos, never store it per lead, and never mention it in copy.
- One person per company in founder campaigns (pick the CEO) so a company never gets two DMs.
- Save every list as CSV (segment, first, last, company, title, linkedin_url, signal, score) and send it with SendUserFile.

## 5. Dedupe
- Exclude anyone in campaign_leads, inbox_conversations or network_connections in Graphed (match on the /in/slug, lowercased).
- Exclude anyone in Priyanka's warm network who should get a personal DM instead (for example Ben Norton at Ada Ventures) and list them separately.
- Launch flags: excludeContactedFromOtherCampaigns, excludeHasOtherAccConversations, both blacklists true.

## 6. Score against the ICP
Use the doc's must-haves, boosters and disqualifiers. Show average score, count per band, and every lead under 50 with the reason. Drop disqualified leads before Gate 2.

GATE 2: AskUserQuestion "Approve this list?" Approve (Recommended) / Approve and keep low scores / Let me edit.
Then create_empty_list "<Segment> (<Mon D>)" and add_leads_to_list_v2 in batches of 100.

## 7. Copy
Priyanka's rules (all hard):
- Her voice, mostly lowercase, short, casual first name, no em dashes, no colons, no hype, no hard sell, one question.
- CTA shape she wants: "hey {FIRST_NAME}, i run growth for 4 yc companies right now and have sold into buyers similar to <their buyer> ... how's gtm going for you?" Mention selling to their buyer only if true (GTM/sales/marketing leaders, compliance, HR via ecosystems, ecommerce through Khaled).
- Never name clients in copy without their OK (Prashant at Kalpa does not want Kalpa named publicly).
- Keep the winning copy. Change exactly ONE element vs the best performer in the log and say what it is.
- Sequence that works: profile view, BLANK connection request, message 1 about 6 hours after accept, soft follow-up 2 days later ("no pressure at all, happy to just send over a few q1 gtm ideas if that's easier"), final 2 days later.
- Positioning line: "the gtm hire before your gtm hire".
- Show each message next to the previous winner with a one-line reason.

GATE 3: AskUserQuestion "Launch?" Launch now (Recommended) / Save as draft / Change copy.

## 8. Launch
create_campaign_v2 (workspace 165815) with the list, sequence in v2 shape (copy node structure from get_campaign_sequence_v2 of the best campaign), sender per segment (Priyanka for founders and VCs by default; Khaled for ecommerce and CMO-selling founders), schedule in the target city's time zone Mon to Fri 08:00 to 18:00. ~40 connection requests per day per sender. Then start_campaign. Report campaign id and expected finish.

## 9. Update the hub doc
Add the campaign log row (date, id, sender, list, size, variable tested), update REPLICATE/AVOID, update open items, and set the last-run date. Replace stale learnings instead of piling on. Ask Priyanka for meetings booked since the last run and log them.

## Daily report
Every launched campaign must be covered by a daily report. A scheduled task named "Cracked GTM daily campaign report" (5:43am Pacific, every day) reports on every IN_PROGRESS Crackedgtm campaign plus any that finished in the last 3 days, so new campaigns are picked up automatically. After launching, check the scheduled task list: if it is missing or disabled, recreate it with the same scope (per-campaign 24h and all-time sent, accepted, accept %, replies, reply % of accepted, waiting, estimated finish; new replies sorted into interested / not now / not a fit / referral; ACTION NEEDED for interested replies she hasn't answered, each with a suggested reply in her voice that is never sent). Tell Priyanka in one line that the new campaign will show up in tomorrow's report.

## Scheduled runs
Do steps 0 to 3 only, then SendUserMessage with the results table, unanswered interested replies and the recommendation, ending with "reply 'build it' to start the list". Never build, upload or launch unattended.

## Fallback facts
- Customers: Kalpa Labs (YC F25), Structured Labs/Waldium (YC S23), Wildcard/Goodshelf (YC W25), Handled (YC S24), Dynamite/ion design (YC W24). All YC, all raised after YC, technical founders, 1 to 5 people, 4 of 5 pivoted, 3 of 5 sell to ecommerce.
- Pricing context: $10K/mo standard, $3.33K/mo plus commission lower tier. Don't put pricing in outreach.
- Best results so far: YC Founders v3 (Priyanka) 40% accept; Khaled Thanksgiving Q1 35% reply of accepted.