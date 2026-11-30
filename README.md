# Dev Space

A private home on the web for a software team: its projects, environments, releases, runbooks and tickets, and Dev guide, an avatar that answers from them and helps with the day's work.

A Drupal CMS site template of the Avatar Space family. It works on its own,
and together with [Test Space](https://www.drupal.org/project/testspace) on one site.

## What it gives you

- **Projects**: the repository, the links (board, documentation, live site), and what the project is.
- **Releases**: project, version, status (planned, in testing, released), date, branch or tag, and what changed.
- **Environments**: project, type (local, development, staging, production), site URL, branch, the release on it, and how to start it.
- **Runbooks**: how to do something step by step, such as starting the staging site, deploying or rolling back.
- **Tickets**: project, status, release, who it is assigned to, what it relates to, links, and what is needed.
- **Team members**: role in the team, "about" (what to ask them), account.
- A **Topics** vocabulary the Dev guide offers to talk about, to start with six topics.
- **Pages** (the Webpage content type) for anything else the space wants to say, built with Display Builder, and a contact form.
- Tabs: **Dashboard** (the front page), **Projects**, **Releases**, **Tickets**, **Environments**, **Runbooks**, **Team**.
- **Example content** to start from: two projects, three releases, three environments, three runbooks, five tickets and six team members. Edit them, or delete them and add your own.
- The Dev guide's chat, docked on the left: things to ask first ("What changed in the last release?"), the topics, quick replies (Yes, No, Show me, Tell me more), and a menu to start a new chat or show the panel wide, floating or hidden. They are the chat block's *Conversation* settings.

## Roles

- **Project lead** (`projectlead`): everything, the topics and the pages included.
- **Developer** (`developer`): releases, environments, runbooks and tickets; edits the projects.
- **Dev tester** (`devtester`): tickets; sees everything the team sees.
- **Dev client** (`devclient`): sees the projects, releases and tickets, sends tickets and edits their own, and talks to the Dev guide. Does not see the team's people.

## Dashboards

Each role has its dashboard, built with [Web Dashboard](https://www.drupal.org/project/webdashboard), [Webpage](https://www.drupal.org/project/webpage)
and Display Builder. The front page is the dashboard of the person who is logged in, and people land on
it after they log in. Each list shows the most pressing items first, with a date, a person or a status, and a link to all of them. Change a dashboard in *Structure > Web Dashboards*.

Every dashboard opens with the space at a glance, the *Space cards* of
[Avatar Space](https://www.drupal.org/project/avatar_space): a card for each
part of the space, with its icon, what it is for and how many of them the
person may see, which opens the list.

- **Administrator**: The space at a glance, what they may add, Quick tasks, a welcome card.
- **Content editor**: The space at a glance, what they may add, a welcome card.
- **Project lead**: Open tickets, Test runs and defects, Environments, what they may add, Releases, a welcome card.
- **Developer**: My tickets, Releases, Test runs and defects, what they may add, Environments, a welcome card.
- **Dev tester**: Test runs and defects, Tickets I sent, Releases, what they may add, Environments, a welcome card.
- **Dev client**: My tickets, Releases, Projects, what they may add, a welcome card.

## Demo content

The template comes with a software team to try it with: two projects, releases, environments, runbooks and tickets. Its team is the same as Test Space's, and their accounts are the same, so both spaces can share a site.

Test users, with no password: log in as one with `drush uli NAME`, or set a
password first. Delete them, or block them, before the site goes live.

- Testers: `jonas.keller`, `priya.raman`
- Project lead: `maya.lindqvist`
- Client: `client.demo`
- Developers: `aiko.mori`, `lucia.ferro`, `tomas.beran`

## Avatar Agent

The space is built for the Avatar Agent of [AI Avatar](https://www.drupal.org/project/ai_avatar): people talk to the Dev guide, hands free, and it does the work
on the site with them. The guide listens without a button (*Hands free*, on in this template), says what it is about to do, and waits for a yes. What each role asks for, and what it is on the site:

| Role | Says | What it is |
| --- | --- | --- |
| Project lead | "Plan release 1.6 of the customer portal" | creates a **Release** for that **Project**, status Planned |
| Project lead | "Mark release 1.5 as released" | updates the **Release**: status Released, today as its date |
| Developer | "Draft a ticket from this failure" | creates a **Ticket** with the project and the release, *Related to* the test run or defect it comes from (with Test Space), and a link to the report |
| Developer | "Staging runs release/1.5 now" | updates the **Environment**: branch and release |
| Developer | "Open the staging site" / "How do I start staging?" | opens the **Environment**'s site URL, or reads its "How to start it" and its **Runbook** |
| Dev tester | "This fails on staging: write it down" | creates a **Ticket** for the project, status Open |
| Dev tester | "Move my ticket to In review" | updates the **Ticket**'s status |
| Dev client | "I need invoices as PDF" | creates a **Ticket** for their project |
| Everyone | "What changed in the last release?" | reads the latest **Release**'s "What changed" |

The tools that create and update content for the person, with a spoken yes
first, come with AI Avatar's action tools; until then the Dev guide answers,
explains and opens the page where the person does it.

## Connected spaces

Dev Space and [Test Space](https://www.drupal.org/project/testspace) install on the same site, in either order, and share **Project**, **Release** and **Team member**: the two templates ship the same configuration and example content for them, so the second one finds them there and adds only what is its own (test plans, test runs and defects). Then:

- a **Release**'s page lists its test runs and defects, under what changed;
- the Dev Space dashboards list the latest **test runs and defects** (on a site without Test Space, the list says so);
- a **Ticket** can name the test run or the defect it comes from, in *Related to*;
- each person gets the guide of their role: the Dev guide for the Dev Space roles, the Test guide for the Test Space roles. Give a person the roles of one space: two chat panels do not fit on one page. Administrators get the guide of the template applied last.

```bash
composer require drupal/devspace:1.0.x-dev drupal/testspace:1.0.x-dev
drush site:install drupal_cms_installer installer_site_template_form.add_ons=devspace
drush recipe ../recipes/testspace
drush pm:uninstall navigation
```

Applying a second template brings the Navigation sidebar back; the last line
removes it again, so the toolbar is at the top and the left of the page stays
free for the guide's chat.

The colors of the site are those of the template applied last. Organization
Space has a content type named `project` too, with other fields: do not apply
it to the same site.

## Privacy

Team members are private (Avatar Space): the team and the person themselves see a team member's profile, clients do not, and the Dev guide talks about the team's people only with the team. Never write a password, a key or a token in an environment or a runbook: the Dev guide reads them. The space is private: people who are not signed in are asked to sign in. Everyone logs in to use the space, its
avatar and its AI: the chat is shown only to the people of the space.

The guide is how the space works, so its chat loads without asking: the
template sets the chat's consent service (Klaro, "Deepchat") as required. What
people say to the guide goes to the AI provider the site chooses; say so in
the site's privacy policy, or set the service back to optional under
*Configuration > User interface > Klaro*.

## Install

With the Drupal CMS installer: choose **Dev Space** among the site templates.
Or with Drush, on a Drupal CMS codebase. Until its modules have stable releases, the
template comes from its development release, and Drupal CMS takes development
releases (`prefer-stable` keeps the rest stable):

```bash
composer config minimum-stability dev
composer require drupal/devspace:1.0.x-dev
drush site:install drupal_cms_installer installer_site_template_form.add_ons=devspace
```

The site opens in Gin, front and back, in the colors of Dev Space, with
the toolbar at the top and the Dev guide's chat docked on the left of every
page (on a phone, in the page).

## The Dev guide

The Dev guide is the face, voice and eyes of the Drupal AI chatbot (DeepChat
with the Avatar chat processor of [AI Avatar](https://www.drupal.org/project/ai_avatar)).
Its mind is the site's default Drupal AI chat model: choose a provider and a
model in *Configuration » AI » AI Settings* (or pick one on the avatar's page
at *Structure » Avatars*). It is a calm, precise colleague. **AI Ask**: it answers from the space's own content, so "What changed in the last release?" comes from the release's notes and "How do I start the staging site?" from the environment and its runbook, and it names what it answers from. **AI Help**: it drafts a ticket from a failure a person describes or shows it, explains how to start the staging site step by step, and opens the page a person needs. It never guesses a URL, a branch or a version, and never asks for a password, a key or a token.

- It speaks its answers, listens hands free or when the person holds
  the microphone button, and can see through a camera only when the person
  turns it on and presses *Look*; nothing is recorded.
- It can fly over the page and point at a menu link or a heading it talks
  about.
- It keeps short notes about the people it knows; they wait for review at
  *Content » Avatar memories* before it uses them, and they expire.

## AI providers

The guide's chat needs one chat provider of Drupal AI. The template brings
[Drupal CMS AI](https://www.drupal.org/project/drupal_cms_ai) (AI agents, the
AI dashboard, alt text, and the choice of amazee.ai, OpenAI or Anthropic as
the provider when the site is installed), and these with Composer, installed
or not, so pick one under *Extend* (or `drush en <module>`), add its key under
*Configuration > System > Keys*, and choose its models under
*Configuration > AI > AI Default Settings*:

- amazee.io (`ai_provider_amazeeio`), the Drupal CMS default
- Anthropic (`ai_provider_anthropic`)
- OpenAI (`ai_provider_openai`)
- Google Gemini (`gemini_provider`)
- Grok from xAI (`grok`)
- A command line tool on the server, such as Claude Code, Codex or Gemini CLI
  (`ai_provider_cli`), for a local or private site

## The guide's voice

The guide speaks with the ElevenLabs voice "Rajab Natshah - Tech Explainer"
(`elevenlabs`, a text to speech provider of Drupal AI), and moves its mouth
with it. Its key is the Key module's `elevenlabs` key, read from the
`ELEVENLABS_API_KEY` environment variable, so no key is kept in configuration;
it must be a key of the ElevenLabs account the voice belongs to. Without a
key, or when ElevenLabs fails, the guide speaks with the browser's voice.
Change the voice, or turn it off, under *Drupal AI voice* on the avatar's
settings.

## Requirements

Drupal CMS 2 (Drupal 11.4 or 12), [Drupal AI](https://www.drupal.org/project/ai),
[Avatar](https://www.drupal.org/project/avatar), [AI Avatar](https://www.drupal.org/project/ai_avatar),
[Avatar Space](https://www.drupal.org/project/avatar_space), [Web Dashboard](https://www.drupal.org/project/webdashboard)
and [Display Builder](https://www.drupal.org/project/display_builder).

## Tests

The webship-js suite in `tests/` checks that people log in to use the space,
that each role lands on its dashboard, that a release shows what changed, and that the chat answers (with the Echo
test model of Drupal AI, from `tests/recipes/devspace_test`). The CI pipeline builds
a fresh Drupal CMS with this template and runs it; to run it on a local site,
create an account for each role, set their passwords in the environment (see
`cucumber.js` and `tests/README.md`), then:

```bash
yarn install
LAUNCH_URL=https://example.ddev.site yarn test
```
