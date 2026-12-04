# Rewire Yourself

[简体中文](README.md) | **English**

An AI-guided life skills practice system that becomes personal through real-world use.

It helps you work with important, recurring situations that few people are systematically taught to handle: making room for emotions, making decisions grounded in reality, turning plans into action, recovering from stress, and setting relationship boundaries. You do not need to understand a psychological theory or organize your full life history before starting. Begin with what is happening now.

## Start in ten minutes

```bash
git clone https://github.com/lynnete07/rewire-yourself.git
cd rewire-yourself
./scripts/init.sh
./scripts/validate.sh
```

Open the directory in an AI agent that can read local project files, then send:

```text
Please read AGENTS.md first.
I am stuck because ______. Help me handle the immediate situation first, one next step at a time. Do not record this.
```

If you already have the folder locally, start with `./scripts/init.sh`. Initialization does not access the network, install dependencies, or overwrite existing personal files.

## Three things to remember

1. **When you need help now:** describe what is happening. In-the-moment support is not recorded by default.
2. **When you have a real result:** tell the agent what you did and what happened. Record it only when it can improve future action.
3. **When a similar situation repeats:** ask the agent to compare real results. Create a Personal Practice only when general methods are not enough.

The goal is to give you more room to choose in important, recurring situations. A useful response should fit the current facts, practical needs, and personal values, and still feel broadly acceptable afterward. Even when an automatic reaction has already begun, the system should make it easier to stop escalation, recover, and return to life.

## What it provides

- A ready-to-use Foundation Library with 10 original practices for emotions, decisions, planning, stress recovery, and relationship boundaries.
- An AI coaching entry point that addresses reality first and introduces one practice only when useful. You can reject, change, or stop any practice.
- A blank personal layer that develops only from preferences you confirm and results from real use.
- Clear stopping and escalation boundaries, so ordinary difficulties are not automatically treated as psychological problems and self-guided practice does not replace protection or professional support.

## How it becomes personal

```text
A real situation
  → one small response you can try now
  → what happens in real life
  → keep, simplify, stop, or observe further
  → create a Personal Practice only when a stable, distinct personal difference appears
```

One success does not automatically become a rule. The personal layer does not duplicate what a general practice already covers. A Personal Practice preserves differences that genuinely matter for you: recognizable triggers, actions you can carry out, stopping conditions, and a recovery path when an attempt fails.

## Why it is called Rewire Yourself

The name comes from the hope offered by neuroplasticity: people do not have to repeat the responses they have already learned, and new experiences combined with repeated practice can support new learning. The project turns that hope into observable questions: Did you gain another option? Did your response fit reality better? Could you stop escalation and return to life sooner? It does not claim to measure neural change or guarantee a therapeutic outcome.

## Five practice areas

| Area | Practice question |
| --- | --- |
| Emotions | When a reaction is intense, how can you regain some room to choose? |
| Decisions | How can you distinguish facts, unknowns, needs, values, and costs? |
| Planning | How can you move a large or unclear task toward one visible result? |
| Stress recovery | How can you reduce load early, stop escalation, and return to life? |
| Relationship boundaries | How can you make a clear request and carry out a protective action you control? |

See the [Foundation Library](foundation/INDEX.md) for the complete set. You usually do not need to choose a practice yourself. The agent reads only the one most relevant to the current situation.

## Privacy

After initialization, personal information and usage records live in `contexts/`, which Git ignores. The repository is designed to remain publishable when it contains only fictional examples.

Local files do not necessarily mean local inference. A cloud AI agent may receive the content it reads. Use the service's privacy policy to decide how much detail to provide. You can say “do not record this” at any time, and you do not need to provide a diagnosis, full history, or long-term goals to begin.

See [Privacy and release boundaries](docs/privacy-and-release.md).

## Scope and safety boundaries

Rewire Yourself is a life skills practice and reflection tool. It does not provide diagnosis, psychotherapy, or crisis intervention, and it does not replace medical, legal, financial, or other professional advice. Its practices do not guarantee that a particular neural pathway will change or that trauma will be healed.

If you or someone else is in immediate danger, prioritize leaving the danger, contacting a trusted person, and using local emergency or crisis support. Seek qualified professional support when a situation continues to worsen, substantially affects basic daily life, or involves self-harm, violence, coercion, severe insomnia, addiction, or similar risks.

## Origin

The project began with a simple realization: many recurring responses associated with inner conflict and shame contain life skills that can be learned, practiced, observed, and adjusted. Reading Steve Peters's *A Path through the Jungle* was an important catalyst, but this project is not an official companion, summary, or substitute for the book. The public repository does not reproduce its text, proprietary models, or chapter structure. See [Origin and boundaries](docs/origin-and-boundaries.md).

## For AI agents

The project entry point is [AGENTS.md](AGENTS.md). It works with Codex, Claude Code, Cursor, OpenCode, and other agents that can read local files. Because file discovery differs across products, explicitly ask the agent to read `AGENTS.md` first.

## Development and validation

```bash
./scripts/validate.sh
```

See the [PRD](docs/prd.md) for product scope, [test documentation](docs/test.md) for behavioral tests, and [evidence and limitations](docs/evidence-and-limitations.md) for public claims and source boundaries. The MIT License applies to original content and code in this repository; third-party product and book names remain the property of their respective owners.
