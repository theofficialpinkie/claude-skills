# Claude Skills

Priyanka's custom Claude skills, backed up automatically.

| Skill | What it does |
|---|---|
| cracked-gtm-proposal | Client proposals, GTM plans and pricing from sales call transcripts |
| cracked-gtm-campaign | Cracked GTM HeyReach outbound campaigns and ICP refresh |
| cracked-gtm-follow-up | Post-call follow-up emails drafted into Gmail from the call transcript |

## How syncing works

A scheduled Claude task runs `sync.sh` every hour. It pulls the latest version of each skill listed in `skills.txt` from Claude, and if anything changed, commits and pushes it here. Commit messages name the skills that changed.

To back up another skill, add its name to `skills.txt`.
