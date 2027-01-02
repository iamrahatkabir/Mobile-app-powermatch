# User Instructions Log

Rules the user gave during conversations. Follow all of them. Newest at bottom. Update/strike out if user changes a rule.

| # | Date | Instruction |
|---|------|-------------|
| 1 | 2026-12-07 | Use shadcn components (Flutter: `shadcn_ui`). Can change later. |
| 2 | 2026-12-07 | Keep answers short. |
| 3 | 2026-12-07 | Track every instruction and change in docs so new sessions don't re-read the code. |
| 4 | 2026-12-07 | Stack: Flutter, Android mobile app. |
| 5 | 2026-12-07 | ~~App opens on a Design catalog screen~~ — **replaced 2026-12-08: catalog removed, app opens on Home.** |
| 6 | 2026-12-07 | **Don't add anything beyond what the user asked** (no extra categories, screens, text, features). Ask instead. |
| 7 | 2026-12-07 | Stakeholders view the prototype via a public Vercel link (no APK). Desktop shows app in a phone frame. |
| 8 | 2026-12-07 | Only the `main` branch, no other branches. Explain things in plain, simple words (no jargon). |
| 9 | 2026-12-08 | Follow user's Figma screenshots exactly (colors, fonts, everything). Icons + other assets come from the **PowerMatch design system**. Brand color = PowerMatch design system brand color. Ask questions when unsure. |
| 10 | 2026-12-08 | **No Lucide icons.** Use PowerMatch design system icons (SVGs exported from Figma, `lib/components/pm_icon.dart`). |
| 11 | 2026-12-08 | Designs come as Figma links (file `Mobile App - PowerMatch`, key `EISqWoTWjoHId1yR1AstaD`). Build from Figma data, match exactly. |
| 12 | 2026-12-08 | Screens have multiple **states** (e.g. candidate with job / without job). Global **States switcher** (draggable, hideable, sits outside the phone on desktop) switches them. Every new state → add to that screen's enum in `lib/prototype/prototype_states.dart` (`UserState` = Home, `JobsState` = Jobs) + handle it in the screen. |
| 13 | 2026-12-08 | **Guided tutorial (walkthrough)** for applicants' first login: sample data only — said once on the welcome card; hint tooltips show only the hint (no label, step count or progress bar), **not skippable**, user can only tap what the tutorial points at. Top push notification with sound when the offer arrives. Keep it minimal & engaging. One "Walkthrough" link in the States switcher runs the whole thing. End screen "You're all set" — content to come from the user. |
| 14 | 2026-12-08 | **Guided tutorial v2** = copy of v1 to design on (switcher link 'Applicant first login · v2', flag `Walkthrough.v2`). v2 changes apply to v2 only; v1 stays as is. Both links stay. v2 = no overlay; user can tap Next on the tooltip OR tap the indicated target (rest of the screen blocked); Back, X to skip and explore alone; scrolling job details to the bottom moves to the next step by itself; tooltip style like the user's reference (gradient card, arrow, bold hint, Back/Next pills); welcome card: yellow gradient only (no other colors), no Skip button. |
| 15 | 2026-12-08 | Guided tutorial (v1 + v2) shows the real interview flow, not request → offer: after "Interview requested!" → push "interview invitation" → Notifications **View Interview** → Job details (Interview) Confirm Interview → "Ready for Your Invitation?" sheet Approve Schedule → "Interview completed!" card → offer push → View Offer → accept → hired (rest unchanged). Sample type = phone call; tooltip mentions in person / Google Meet. |
| 15 | 2026-12-08 | Popups/sheets from a Figma section go on the existing screen (opened by tapping), not as a separate state in the switcher. Don't make extra states for screen variants unless asked. |
| 16 | 2026-12-08 | No Flutter debug warnings (e.g. yellow/black 'overflowed' stripes) may show on screens — check and fix them before handing over. |
| 17 | 2026-12-08 | Guided tutorial (v1 + v2): after the PowerShop purchase ('Okay, got it') go to **Home** (candidate with job), point to the Spin banner → spin the wheel → won reward → Got it → then 'You're all set' (flow ends there). |
| 18 | 2026-12-08 | Guided tutorial: after the purchase, Home opens at the top — no auto-scroll or direct jump to the spin; the user scrolls Home down to the Spin banner by themselves (like the job details scroll step). |
| 19 | 2026-12-08 | Guided tutorial end: 'You're all set' Continue → Home **Applicant · No job** (not Jobs). |
| 20 | 2026-12-08 | Guided tutorial **v2**: quitting with X on the tooltip → Home **Applicant · No job**. |
| 21 | 2026-12-08 | Guided tutorial (v1 + v2): no 'scroll down' step on job details. The page opens and scrolls down by itself; user can scroll freely; the Request Interview tooltip stays visible. |
| 22 | 2026-12-09 | Guided tutorial (v1 + v2): no welcome card. After Sign In the tutorial starts right away on Jobs ('tap to open' the 96% job). |
| 23 | 2026-12-09 | Guided tutorial **v2** tooltips explain what the screen/feature is about — never 'tap this / do that'. The first v2 tooltip only says: 'This is a guided tutorial with sample data, not real jobs.' v1 texts unchanged. |
| 24 | 2026-12-09 | Guided tutorial (v1 + v2): after the purchase, Home scrolls down to the Spin banner by itself (replaces rule 18). On every page/sheet the user can scroll to read details, but can only tap the button the tutorial points at (plus the v2 tooltip). |
| 25 | 2026-12-09 | Hourly rate / salary is **290 DKK everywhere** (job cards, job details, offer, contract). Keep pay high in mock data to encourage applicants. |
| 26 | 2026-12-09 | Guided tutorial (v1 + v2): on popups with details (Ready for your invitation, Purchase confirmed, Spin, You won) the tooltip sits **above the popup**, never over it. |
| 27 | 2026-12-09 | Guided tutorial v1 uses the **same copy as v2** (describe the screen, not "tap this") and has the same **X to skip** (→ Home Applicant · No job). |
| 28 | 2026-12-09 | States switcher groups are collapsible; only **Final version** is open by default (was Walkthrough; changed by #34). |
| 29 | 2026-12-09 | Opening the app (and the public link) (changed by #35) lands on the **v5 guided tutorial** by default: Splash → Login → Sign In starts v5 (was v2; changed by #34). |
| 30 | 2026-12-09 | Tutorial **v3** = copy of v2 for new design work. v3-only changes go behind `Walkthrough.v3`; v1/v2 stay as they are. |
| 31 | 2026-12-09 | No sound at the end of the guided tutorial (no applause / celebration sounds). |
| 32 | 2026-12-09 | Tutorial **v4** = guide character **Patrick** (construction worker) outside the tooltip: big upper body peeking in from the left above his glass speech bubble, with his own first-person lines (`WalkStep.patrickSays`, not the v2/v3 copy); pose changes per step (`WalkStep.characterPose`). Character art: originals in `assets/images/character/`, app copies (480px) in `assets/images/character/app/`. |
| 33 | 2026-12-09 | Guided tutorial (v2–v5): only **Next, Back and X** are clickable; the highlighted target is not tappable. No blinking/pulsing highlight on targets. |
| 34 | 2026-12-23 | Tutorial **v5 is the final version**: own States category "Final version" (open) and the default on launch. v1–v4 stay in "Walkthrough" (collapsed); don't delete them. |
| 35 | 2026-12-30 | localhost:3001 opens on a **landing page with all designs by category** (like the web Design Lab): Final version, Walkthrough, Screens, Home user, Jobs, Offer details; click a card to open the design. |
| 36 | 2026-12-30 | **No states shown anywhere.** Only categories → designs; a design with several versions shows Version A, Version B… to switch between, a design with one shows no switcher. Replaces the States panel (#12, #28, #34 panel parts). |
| 37 | 2026-12-30 | **New users get no guided tutorial.** After login they land on the job matches page (Jobs for You), explore jobs and show interest; then the chat where the interest goes opens (same design as the walkthrough). Real jobs in the live app: no "sample data" notes, no instant made-up company reply. Lives in its own category **New user**; the tutorial designs stay. Next steps to come from the user. |
| 38 | 2026-12-30 | **Tutorial designs hidden**: no "Final version" or "Walkthrough" on the landing page (replaces those parts of #34, #35). Code stays; ?v=1…5 links still open them. |
| 39 | 2026-12-31 | **New user goal:** push new users to show interest in jobs right after login, so more of them get hired. Users create their profile on the **web** first (skills, city, distance, where they live), then download the app and log in, so the app already knows these. **"Interest" = asking for an interview.** Discuss the ideas with the user before designing. |
| 40 | 2026-12-31 | New user → Show interest in a job: **Version A** = the first design, stays as is. **Version B** = the push version (best match with reasons, Request Interview on every card, next jobs in the chat). |
| 41 | 2027-01-01 | New user Version B, less text: no "6 jobs match your profile" heading; best match card shows only **how many skills match** ("4 of your skills match"), no skill names, no "km from your home", no "Free. The company replies in chat." |
| 42 | 2027-01-01 | New user Version B job cards: salary on the left, city on the right. (Replaced by 59.) |
| 43 | 2027-01-01 | New user Version B: the best match section shows the **top 3 matches** (was 1). |
| 44 | 2027-01-01 | New user Version B: **Request Interview button only on the top 3 matches**, never on a match below **80%**. Other job cards have no button (replaces "on every card" in #40). |
| 45 | 2027-01-01 | New user Version B: the top 3 cards also show the **distance beside the city** ("Copenhagen, 6 km"), like the other cards. |
| 46 | 2027-01-01 | New user Version B: **no shadow on the top 3 cards**; clean and flat like the More matches cards. |
| 47 | 2027-01-01 | **Interview request limit: 5 waiting requests at a time** per user (not per day). Each request gives back only its own spot: when the company accepts or rejects it, or after **5 days** without an answer (counted from the day it was sent). Designed **in Version B directly**, no Version C. |
| 48 | 2027-01-01 | New user Version B: no "Free. The company replies in chat." on Job details either (removed everywhere). |
| 49 | 2027-01-01 | New user **Version C** = same as B, but the button on the top 3 cards is **View Details**; on Job details the **Request Interview button shakes, pauses, shakes…** to grab attention. |
| 50 | 2027-01-01 | New user Version C: the Request Interview button on Job details is **shiny, not shaky** (replaces the shake in #49). |
| 51 | 2027-01-01 | New user Version C: **keep the shake, no shine** on Request Interview (replaces #50; #49 applies again). |
| 52 | 2027-01-01 | New user Version C, Jobs for You: the **bottom navigation bar hides when scrolling down and shows when scrolling back up**. |
| 53 | 2027-01-01 | New user Version C: **no "4 of your skills match"** on the cards (Version B keeps it). |
| 54 | 2027-01-01 | New user **Version D** = same as C, but **no bottom navigation bar on Jobs for You at first**; it appears once the user has opened a job details page and gone back. |
| 55 | 2027-01-01 | New user **Version E** = same as C, but the **navigation bar is collapsed at the right** on Jobs for You. |
| 56 | 2027-01-01 | New user Versions B–E: the match label is **"96% Skills Match"** (was "96% Match") on the job cards, Job details and in the chat. |
| 57 | 2027-01-01 | New user Version E: **no new navigation bar design**. The existing bar stays as it was; it is only collapsed, opens on click and collapses on scroll. |
| 58 | 2027-01-01 | **Every version has its own URL** (`?design=show-interest-in-a-job&v=a`, `&v=b`, …); a refresh stays on that version, never back to the category page. |
| 59 | 2027-01-01 | Job cards in all versions: **city on the left, salary on the right** (as in the original design). |
| 60 | 2027-01-01 | New user Version F = copy of E; heading of the top 3: **"3 companies near you need your skills now"**. The number must match the cards below it; no fake urgency. |
| 61 | 2027-01-01 | Section titles on one screen look the same (size, color) and have no subtitle. Version F: "3 companies near you need your skills now" + **"More jobs near you"**. |
| 62 | 2027-01-01 | New user Version F, Job details and chat: **"No CV needed. You can cancel anytime."**, **what happens next** (Request → company replies within 5 days → interview) and **pay per month** (amount: see 65). |
| 63 | 2027-01-01 | Job details, top card (city + salary): always the **hourly pay** (290 DKK), not the monthly salary. |
| 64 | 2027-01-01 | Monthly salary is written **"46,500 DKK approx."**, without "before tax". The label mentions the hours: **"Monthly Salary (37 hours a week)"** (changed: first without hours). |
| 65 | 2027-01-01 | Monthly salary assumes **37 hours a week** (changed from 40): hourly rate × 37 × 52 ÷ 12, rounded to the nearest 100 (290 DKK → 46,500 DKK). |
| 66 | 2027-01-01 | Job details bottom bar (Version F): **button on top, "No CV needed. You can cancel anytime." under it**. |
| 67 | 2027-01-01 | New user Version F: **no suggested jobs in the interview request chat** ("More jobs that match you" removed). |
| 68 | 2027-01-01 | Version F: **never promise when a company replies** ("Usually within 7 days", no exact day). Only promise our own rule: a request comes back when a company replies, or after **7 days**. Later: notification when there is no reply after 7 days. |
| 69 | 2027-01-01 | "What happens next" side by side (Version F) feels broken: the text wraps over 3 lines. Keep each step's text on one line. A list (one row per step) was tried in Version G and rejected; G now uses icon tiles. |
| 70 | 2027-01-01 | "What happens next": the icon design (Version G) is approved. Version H shows it **zigzag on a winding line** that starts at the first step and curves to the next ones. |
| 71 | 2027-01-01 | "What happens next" in Version F = the **icon design** (Request → Reply → Interview, "Companies usually reply within 7 days"). Versions G and H deleted (replaces 69 and 70). |
| 72 | 2027-01-01 | Interview request chat: boxes with borders look cluttered. **What happens next and requests left: no borders, not highlighted** (Version G). |
| 73 | 2027-01-01 | Interview request chat (Version G): **secondary button with an arrow icon, "Explore more jobs"** (first tertiary, changed) under the requests left; opens Jobs for You. |
| 74 | 2027-01-01 | Interview request chat (Version G): **less text, cleaner**. One short line per part; don't repeat what Job details or Jobs for You already says (No CV, cancel anytime, how a request comes back). |
| 75 | 2027-01-01 | Interview request chat (Version G): "Explore more jobs" stays **last** in the chat. **Requests left is a toast** with one short line on when a request resets, not text in the chat. |
| 76 | 2027-01-01 | Old Version F (boxes in the chat) removed; **Version G is now Version F**. Rules 72 to 75 apply to Version F. |
| 77 | 2027-01-01 | Version F: **requests left only in the toast** in the chat, not on Jobs for You. |
| 78 | 2027-01-01 | Old Version E (only the collapsed bar) removed; **Version F is now Version E**. Rules for Version F (and G) apply to Version E. |
| 79 | 2027-01-01 | Version D: same chat as Version E, plus **3 jobs that match** (job at the left, View Details at the right), then "Explore more jobs" as a **tertiary** button. |
| 80 | 2027-01-01 | The requests left toast shows at the **very top of the screen, outside the chat** (Versions D and E). |
| 81 | 2027-01-01 | Version D chat: **more space (40px)** between the message, "What happens next" and "More jobs that match you", so it isn't cluttered. |
| 82 | 2027-01-01 | New user Versions B and C merged: **Version B** = old C with **Request Interview** on the top 3 cards. Old D is now **C**, old E is now **D** (rules above use the old letters). |
| 83 | 2027-01-01 | Version C: show the steps Request → Reply → Interview **above the Request Interview button**, not as a section in the Job details page. They stay after the request, with "Requested" ticked. |
| 84 | 2027-01-01 | Version C: after the request, a **very minimal animation** between Requested and Reply shows the **request moving to the reply** (three small dots lighting up one by one; a paper plane on a line was tried and dropped). Nothing funky. |
| 85 | 2027-01-02 | New user Version B: show **all required skills by name on the job cards**, so the user sees them without opening the job. Only the badges, **under the "96% Skills Match" strip, no title** (replaces "no skill names" in #41 for Version B). |
| 86 | 2027-01-02 | New user Version B: **same chat design as Version D** (what happens next, "Explore more jobs", requests left in a toast, 7 days). No jobs in the chat anymore. |
| 87 | 2027-01-02 | New user Version B after a request: **no "4 of 5 requests left" on Jobs for You**; the card button turns into **"Requested"** (the card stays in place); withdrawing only on **Job details**; Job details shows the **steps of Version C** above the button. |
| 88 | 2027-01-02 | New user **"Loading screen"**, named just that, **not "Version E"** (Figma 24872:34883): job matches may take days (2 to 7) or never appear. Wave/blink motion on the big circle. |
| 89 | 2027-01-02 | New user **"Incomplete profile"** (named just that): same design as Loading screen; tells users they get **no job matches until the profile is complete**; primary button to complete it. Next steps to come from user. |
| 90 | 2027-01-02 | Complete Profile opens the checklist **"A complete profile gets more job offers"** (Figma 24963:56114, chosen from 3 designs on that page) + reward popup for each step + done state. |
| 91 | 2027-01-02 | Incomplete profile: after all 5 checklist steps, the popup closes and the **Loading screen** appears while we look for matches. |
| 92 | 2027-01-02 | Profile checklist reward popup: **no Go to PowerShop button**. |
