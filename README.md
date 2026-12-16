# Alfred: make your AI build, test and ship like a senior team

**Alfred is the free, open-source AI from [Wednesday Solutions](https://www.wednesday.is/?utm_source=github&utm_medium=alfred-repo) that makes Claude Code, Codex, Cursor and 60+ other coding agents build, test and ship like a senior team.** Wednesday used Alfred to take its own products, Off Grid AI, Chime and Right Suite, to high six figures in revenue, 300,000+ users and 40,000+ organic visitors a month in the last five months. Install it and your AI works the way ours does.

[![Off Grid AI, grown with Alfred: 250,000+ organic downloads on 7 platforms](assets/built-with-these-skills.png)](https://www.wednesday.is/mcp/?utm_source=github&utm_medium=alfred-repo)

## What Alfred does

Vibe coding gets you a demo in an afternoon. Then your AI breaks things that already worked, every screen looks like every other AI app, and you're asked to approve 50 changed files you can't read.

Each playbook is a short file your agent reads before it starts, so it tests every change in your real app and checks it before you see anything. They're free, MIT licensed, and work in Claude Code, Codex, Cursor and 60+ other agents.

- [Review like a senior engineer, without reading code](review)
- [Your AI stops breaking things that already worked](testing)
- [Change old code without breaking it](codebase)

![How it works: you ask for a change, your agent maps everything it touches, makes it, checks it, and hands you one page with only the calls that need you](assets/how-it-works.png)

## Free and paid

Alfred is open core. The 15 playbooks in this repo are free forever and yours to keep. Alfred Pro gets you every paid playbook across product, engineering, marketing, growth and games, as files in the private [`pro`](pro) submodule and run for you by connected Alfred. It's [$19.99, paid once and yours for life](https://www.wednesday.is/alfred/?utm_source=github&utm_medium=alfred-repo#pro), at the Christmas price until 31 Dec. After that, new buyers pay $199 a month.

| | This repo | Alfred, connected | [Alfred Pro: $19.99 once at the Christmas price (normally $199 a month)](https://www.wednesday.is/alfred/?utm_source=github&utm_medium=alfred-repo#pro) |
| --- | --- | --- | --- |
| The 15 playbooks below, as files you own | Free | Free | Included |
| Every Pro playbook listed with what it does | | Free | Included |
| Every Pro playbook, as files in the private [`pro`](pro) submodule and run for you | | | Included |
| Whole jobs from one line, like fixing the bug that keeps coming back or getting your first paying customers | | | Included |

Once you have Pro, the install script below picks up the `pro` submodule for you, and so do `git clone --recursive` and `git submodule update --init`. Without it, everything here still installs and works.

[Get Alfred Pro for $19.99 once →](https://www.wednesday.is/alfred/?utm_source=github&utm_medium=alfred-repo#pro) · [Connect Alfred free →](https://www.wednesday.is/mcp/?utm_source=github&utm_medium=alfred-repo) · [Want Wednesday's team on it? See the plans →](https://www.wednesday.is/pricing/?utm_source=github&utm_medium=alfred-repo)

## Connect Alfred in a minute

**Claude Code.** Run this, then type `/mcp`, pick `alfred` and sign in with Google.

```bash
claude mcp add --transport http alfred https://www.wednesday.is/api/mcp
```

**Claude.** Settings, then Connectors, then Add custom connector. Paste `https://www.wednesday.is/api/mcp`, click Connect and sign in.

**Cursor.** Add this to your MCP settings, then click Login next to alfred.

```json
{ "mcpServers": { "alfred": { "url": "https://www.wednesday.is/api/mcp" } } }
```

**Codex.** Run this and sign in when the browser opens.

```bash
codex mcp add alfred --url https://www.wednesday.is/api/mcp && codex mcp login alfred
```

## Jobs connected Alfred runs for you

Paste the line from any of these pages into your AI and Alfred does the whole job.

**Build: build the product**

| When | What you get |
| --- | --- |
| [When every fix breaks something else](https://www.wednesday.is/mcp/every-fix-breaks-something/?utm_source=github&utm_medium=alfred-repo) | Fix it once, then ship every change clean. |
| [When the demo works and the product doesn't](https://www.wednesday.is/mcp/stuck-at-80-percent/?utm_source=github&utm_medium=alfred-repo) | Take your app from a demo to a product people use every day. |
| [When AI credits go on fixing what it broke](https://www.wednesday.is/mcp/spend-less-ai-credits/?utm_source=github&utm_medium=alfred-repo) | Get more built with every credit you spend. |
| [When the app gets too big for the AI to follow](https://www.wednesday.is/mcp/app-too-big-for-ai/?utm_source=github&utm_medium=alfred-repo) | Keep shipping features as your app keeps growing. |
| [When your app looks like every other AI app](https://www.wednesday.is/mcp/make-your-app-look-premium/?utm_source=github&utm_medium=alfred-repo) | Make your app look like something people pay for. |
| [Turning your app idea into a plan](https://www.wednesday.is/mcp/plan-your-app-before-you-build/?utm_source=github&utm_medium=alfred-repo) | Know exactly what to build first, before a line of code. |
| [Shipping every week with a small team](https://www.wednesday.is/mcp/ship-every-week/?utm_source=github&utm_medium=alfred-repo) | Ship something your customers notice every single week. |
| [Adding AI features to your app](https://www.wednesday.is/mcp/add-ai-to-your-app/?utm_source=github&utm_medium=alfred-repo) | Ship the AI feature your users will pay more for. |
| [When you can't tell if the AI's code is right](https://www.wednesday.is/mcp/review-ai-code-before-it-ships/?utm_source=github&utm_medium=alfred-repo) | Ship AI-written code you can trust, every time. |
| [When the tests pass but the app still looks wrong](https://www.wednesday.is/mcp/test-your-app-like-a-customer/?utm_source=github&utm_medium=alfred-repo) | Know your app works the way a customer will use it. |
| [When your site breaks on mobile](https://www.wednesday.is/mcp/make-your-site-work-on-phones/?utm_source=github&utm_medium=alfred-repo) | Make every screen look right on every phone. |
| [Which AI app builder to use for your product](https://www.wednesday.is/mcp/choose-how-to-build-your-app/?utm_source=github&utm_medium=alfred-repo) | Pick the way to build your product that will still fit at a thousand customers. |
| [When an outside API slows down or breaks your app](https://www.wednesday.is/mcp/outside-services-that-hold-up/?utm_source=github&utm_medium=alfred-repo) | Build on outside services without them holding your app back. |

**Ship: get it live and keep it live**

| When | What you get |
| --- | --- |
| [When it works in the builder and breaks on deploy](https://www.wednesday.is/mcp/deploy-your-app-without-breaking/?utm_source=github&utm_medium=alfred-repo) | Go live on your own domain with everything working. |
| [When logins and paid plans break for real users](https://www.wednesday.is/mcp/sign-ups-and-paid-plans-that-work/?utm_source=github&utm_medium=alfred-repo) | Sign-ups and paid plans that work for your thousandth user. |
| [Keeping your app running after launch](https://www.wednesday.is/mcp/keep-your-app-running-after-launch/?utm_source=github&utm_medium=alfred-repo) | Know the minute anything breaks, and roll back in one click. |
| [Moving your app off a builder platform](https://www.wednesday.is/mcp/own-your-code-and-database/?utm_source=github&utm_medium=alfred-repo) | Own your code and your database, with every user still signed in. |
| [When the App Store rejects your payments](https://www.wednesday.is/mcp/app-store-payments-approved/?utm_source=github&utm_medium=alfred-repo) | Get approved with payments that work on every device. |
| [When your app gets slow as users arrive](https://www.wednesday.is/mcp/make-your-app-fast/?utm_source=github&utm_medium=alfred-repo) | Keep your app fast as thousands of people use it. |
| [Turning your web app into a phone app](https://www.wednesday.is/mcp/turn-your-web-app-into-a-mobile-app/?utm_source=github&utm_medium=alfred-repo) | Put your web app in the App Store and on Google Play. |
| [Handing your AI-built app to a developer](https://www.wednesday.is/mcp/hand-your-app-to-a-developer/?utm_source=github&utm_medium=alfred-repo) | Hand your app to any developer with the whole picture written down. |
| [When hosting bills grow faster than revenue](https://www.wednesday.is/mcp/hosting-that-grows-with-revenue/?utm_source=github&utm_medium=alfred-repo) | Run your app on hosting that grows with your revenue. |
| [When you can't get to your own project](https://www.wednesday.is/mcp/never-lose-your-work/?utm_source=github&utm_medium=alfred-repo) | Keep every version of your app where only you control it. |
| [How many users your AI-built app can handle](https://www.wednesday.is/mcp/scale-your-app-to-more-users/?utm_source=github&utm_medium=alfred-repo) | Grow from a hundred users to a hundred thousand on the same app. |

**Secure: make it safe for real users**

| When | What you get |
| --- | --- |
| [When your API keys are in your code](https://www.wednesday.is/mcp/api-keys-in-your-code/?utm_source=github&utm_medium=alfred-repo) | Keep every key on the server, and catch the next one automatically. |
| [When anyone can read your users' data](https://www.wednesday.is/mcp/lock-down-your-database/?utm_source=github&utm_medium=alfred-repo) | Every user sees their own data, and the proof is on screen. |
| [Is my AI-built app ready to launch?](https://www.wednesday.is/mcp/check-your-app-before-launch/?utm_source=github&utm_medium=alfred-repo) | Launch knowing your app is ready for real users. |
| [When a big client asks about security and stability](https://www.wednesday.is/mcp/get-ready-for-a-big-customer/?utm_source=github&utm_medium=alfred-repo) | Say yes when a big client asks how your app is built. |

**Grow: turn it into a business**

| When | What you get |
| --- | --- |
| [When Google and ChatGPT can't find your product](https://www.wednesday.is/mcp/get-found-on-google-and-chatgpt/?utm_source=github&utm_medium=alfred-repo) | Get your product named on Google and in AI answers. |
| [Getting your first users after launch](https://www.wednesday.is/mcp/get-your-first-users/?utm_source=github&utm_medium=alfred-repo) | Get your first users from the places your buyers already look. |
| [When visitors come and don't sign up](https://www.wednesday.is/mcp/landing-page-that-sells/?utm_source=github&utm_medium=alfred-repo) | Turn more of your visitors into paying customers. |
| [When people don't get what your product does](https://www.wednesday.is/mcp/explain-your-product-in-one-line/?utm_source=github&utm_medium=alfred-repo) | Say what your product does in one line people repeat. |
| [When people use it but nobody pays](https://www.wednesday.is/mcp/get-your-first-paying-customers/?utm_source=github&utm_medium=alfred-repo) | Turn the people using your product into paying customers. |
| [When you can't tell real growth from a lucky spike](https://www.wednesday.is/mcp/know-what-is-really-growing/?utm_source=github&utm_medium=alfred-repo) | Know which of your numbers are real growth. |

## Install the free playbooks as files

Paste this into your agent:

```text
Install Alfred from github.com/wednesday-solutions/alfred
```

Or run it yourself:

```bash
npx skills add wednesday-solutions/alfred
```

Then connect Alfred itself, free, so your agent gets the other 176 playbooks (first customers, Google and ChatGPT, pricing, launch):

```bash
claude mcp add --transport http alfred https://www.wednesday.is/api/mcp
```

Claude, ChatGPT, Cursor and Codex: [one-minute setup with videos](https://www.wednesday.is/alfred/?utm_source=github&utm_medium=alfred-readme-install#add).

<details>
<summary>Other ways: Claude Code plugin, Codex plugin, no Node</summary>

**Claude Code**
```bash
claude plugin marketplace add wednesday-solutions/alfred
for s in alfred-review alfred-testing alfred-codebase alfred-by-wednesday; do claude plugin install $s@alfred; done
```

**Codex**
```bash
codex plugin marketplace add wednesday-solutions/alfred
for s in alfred-review alfred-testing alfred-codebase; do codex plugin add $s@alfred; done
```

Each set is its own plugin, so you can drop any you don't want. `alfred-by-wednesday` connects Alfred itself (all 191 playbooks and the `/alfred` command); type `/mcp`, pick `alfred` and sign in once. Skills call each other across sets, so installing all 3 is the safe choice.

**Any agent, no Node**
```bash
curl -fsSL https://raw.githubusercontent.com/wednesday-solutions/alfred/main/install.sh | bash
```
It links every skill into each agent it finds on your machine. Run it again to update.

</details>

## Try these first

**[test-like-a-user](testing/skills/test-like-a-user): tests that catch what your users would hit.** It opens the real screen, taps the real button and checks what you'd see. No mocks of your own code, so a green test means it really works.

> *"/test-like-a-user the checkout flow"*

**[see-what-a-change-breaks](codebase/skills/see-what-a-change-breaks): know what a change breaks before you make it.** It finds everything that depends on the file or function you're about to touch, scores the risk, and stops for your yes when it's high.

> *"/see-what-a-change-breaks before I change the auth middleware"*

**[safe-to-merge](review/skills/safe-to-merge): pull requests that are actually ready.** It audits the diff, answers every review comment, fixes behind the checks and re-reviews until nothing blocking is left.

> *"/safe-to-merge this PR"*

## All 15 skills

### [Review like a senior engineer, without reading code](review)

Your AI changes 50 files and you can't tell what broke. Every change gets a pass or fail against one clear bar, and every review comment gets answered and fixed before it merges.

![How review like a senior engineer, without reading code works](assets/sets/review-how-it-works.png)

| Skill | What you get |
| --- | --- |
| [**safe-to-merge**](review/skills/safe-to-merge) | Your pull request gets every review comment answered and fixed until it's safe to merge. |
| [**code-check**](review/skills/code-check) | A pass or fail on every change before it ships, against one clear bar. |
| [**never-twice**](review/skills/never-twice) | Every review teaches your AI, so the same mistake never comes back. |

### [Your AI stops breaking things that already worked](testing)

You fix one bug and two old features break. Every change gets tested by tapping through your app like a real user, with no mocks hiding the breakage.

![How your ai stops breaking things that already worked works](assets/sets/testing-how-it-works.png)

| Skill | What you get |
| --- | --- |
| [**test-like-a-user**](testing/skills/test-like-a-user) | Tests that open the real screen, tap the real button and check what you'd see. No mocks of your own code. |
| [**bug-trap**](testing/skills/bug-trap) | Every bug gets a test that fails first, so it can't sneak back in. |
| [**dont-break-it**](testing/skills/dont-break-it) | Your AI changes, checks and saves code so nothing half-done ships. |
| [**fix-it-for-real**](testing/skills/fix-it-for-real) | It fixes the cause, not the symptom, and reuses what someone already solved. |
| [**click-everything**](testing/skills/click-everything) | It clicks through every page of your web app and fixes what breaks. |

### [Change old code without breaking it](codebase)

You inherit a codebase nobody fully understands, and every change is a guess. Your AI maps it first, shows you what each change will break, and adds tests before it touches anything risky.

| Skill | What you get |
| --- | --- |
| [**learn-this-codebase**](codebase/skills/learn-this-codebase) | Ask anything about a codebase you've never seen, and get answers with the file and line. |
| [**see-what-a-change-breaks**](codebase/skills/see-what-a-change-breaks) | See everything a change will break before it's made. Risky edits wait for your yes. |
| [**tests-for-old-code**](codebase/skills/tests-for-old-code) | Tests for code that never had any, each one run and passing before you see it. |
| [**audit-a-module**](codebase/skills/audit-a-module) | Find out whether to refactor, rewrite or leave a module alone, on one screen. |
| [**stay-in-the-lines**](codebase/skills/stay-in-the-lines) | Your architecture stays the way you drew it, because every change gets checked against your rules. |
| [**plan-from-scratch**](codebase/skills/plan-from-scratch) | Starting fresh? An architect, a product lead and a security lead plan it, and show you where they disagree. |
| [**deploy-without-fear**](codebase/skills/deploy-without-fear) | Deploy on any day. It checks before and after, and tells you the moment to roll back. |

## Get all 15

```bash
npx skills add wednesday-solutions/alfred
```

Or paste "Install Alfred from github.com/wednesday-solutions/alfred" into your agent.

Then connect Alfred itself, free, so your agent gets the other 176 playbooks (first customers, Google and ChatGPT, pricing, launch):

```bash
claude mcp add --transport http alfred https://www.wednesday.is/api/mcp
```

Claude, ChatGPT, Cursor and Codex: [one-minute setup with videos](https://www.wednesday.is/alfred/?utm_source=github&utm_medium=alfred-readme-install#add).

## Good to know

- Each skill is a folder with a `SKILL.md`, plain Markdown your agent reads when your request matches it. Nothing runs until you ask.
- Review pages publish as Claude Artifacts when you have them, and as a local HTML page when you don't.
- Skills mention each other by name. Install the whole set to get everything working together.
- MIT licensed. Third-party files keep their own licenses (see `NOTICE` files).

Made by [Wednesday Solutions](https://www.wednesday.is/?utm_source=github&utm_medium=alfred-repo), the AI-native product studio that runs its own products on Alfred. Star the repo to get new playbooks as they ship. Comparing your options? [The best ways to build and grow your app with AI in 2026](https://github.com/wednesday-solutions/awesome-ai-product-studios).
