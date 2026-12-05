# Rewire Yourself

[简体中文](README.md) | **English**

An AI-guided life skills practice system that becomes increasingly personal over time.

It is easy to interpret recurring inner conflict, procrastination, or shame afterward as problems of willpower or character. These experiences often involve skills that no one has explicitly taught us, yet can be learned over time: making room for emotions, making reasoned decisions, turning a large plan into executable steps, handling stress, and setting relationship boundaries.

Rewire Yourself begins with a ready-to-use set of methods. Bring in something that is happening now and try a new response with an AI coach. The system then uses results from real life to gradually form your own Practices and personal experience library.

## How it works

### 1. Begin with skills you can learn

The system includes 10 original practices for emotions, decisions, planning, stress recovery, and relationship boundaries. Each practice offers an action you can try now, rather than an idea that only needs to be read and understood.

See the [Foundation Library](foundation/INDEX.md) for the complete set. You usually do not need to choose a practice yourself. The AI coach uses no more than the single practice most relevant to the current situation.

### 2. Practice in real situations

The practice happens in life. You can begin with an intense emotion, a recurring old pattern, a plan you cannot seem to start, or a relationship that needs a boundary.

The AI coach first checks for immediate danger, physical needs, available resources, and missing facts. It then offers one small response that you can reject, change, or stop. When you have enough, the conversation ends so that you can return to life.

### 3. Learn what works for you

After taking an action, you can tell the AI coach what you did and what happened in real life. The system uses that result to keep, simplify, or stop a practice. It creates a Personal Practice only when similar situations recur and reveal a stable personal difference.

```text
A real situation
  → try one small response
  → observe what happens in real life
  → keep, adjust, stop, or observe further
  → gradually form personal Practices and an experience library
```

Accumulating data is not the product's end goal. Its purpose is to learn what works for this person, so that general methods gradually become skills they can use. One success does not automatically become a rule, and the system does not record every conversation simply to build a complete profile.

The goal is to help you gain enough room to choose in important, recurring situations, so that your response fits the current facts, practical needs, and personal values and still feels broadly acceptable afterward. Even when an automatic reaction has already begun, it should become easier to stop escalation, recover, and return to life.

## Get started

```bash
git clone https://github.com/lynnete07/rewire-yourself.git
cd rewire-yourself
./scripts/init.sh
```

Open the directory in an AI agent that can read local project files, then send:

```text
I keep putting something off, and the longer I wait, the worse I feel. I do not know how to begin.
```

If you already have the folder locally, run `./scripts/init.sh`. Initialization does not access the network, install dependencies, or overwrite existing personal files.

You do not need to understand a psychological theory or organize your full life history before starting. Begin with what is happening now.

## Privacy

After initialization, personal information and usage records live in `contexts/`, which Git does not track. The public repository contains only fictional examples.

Local files do not necessarily mean local inference. A cloud AI agent may receive the content it reads. Use the service's privacy policy to decide whether to include sensitive information. In-the-moment support is not recorded by default, and you can say “do not record this” at any time.

See [Privacy and release boundaries](docs/privacy-and-release.md).

## Safety boundaries

Rewire Yourself is a life skills practice and reflection tool. It does not provide diagnosis, psychotherapy, or crisis intervention, and it does not replace medical, legal, financial, or other professional advice. Its practices do not guarantee that a particular neural pathway will change or that trauma will be healed.

If you or someone else is in immediate danger, prioritize leaving the danger, contacting a trusted person, and using local emergency or crisis support. Seek qualified professional support when a situation continues to worsen, substantially affects basic daily life, or involves self-harm, violence, coercion, severe insomnia, addiction, or similar risks.

## Why I made Rewire Yourself

While reading Steve Peters's *A Path through the Jungle*, I realized clearly for the first time that many problems that had left me caught in recurring inner conflict, procrastination, or shame involved skills that could be learned and practiced. No one had taught me how to make room for emotions, make reasoned decisions, plan, or carry a large plan through. People should not have to discover these skills only by chance or after years of struggle. I wanted to turn them into a system that other people could use immediately and gradually make their own.

I was diagnosed with ASD as an adult. The diagnosis explained some of the ways I differed from others and changed how I understood learning. Some social and life skills that other people may acquire implicitly while growing up need to be made explicit for me before I can understand and practice them. Learning these skills is not about erasing difference. It is about gaining more choices and relating better to society, other people, and myself.

This experience shaped the project's design, but Rewire Yourself does not require a diagnosis and is not limited to autistic people. It is for anyone who wants to turn implicit rules into explicit methods and practice them in real life.

The name Rewire Yourself draws hope from neuroplasticity: people do not have to repeat the responses they have already learned. New experiences combined with repeated practice can support new learning and gradually strengthen more helpful responses.

The project observes only changes that can be checked in everyday life: Did you gain another option? Did your response fit reality better? Could you stop escalation and return to life sooner? It does not present these changes as measurements of neural change or promises of a therapeutic outcome.

*A Path through the Jungle* was an important catalyst, but this project is not an official companion, summary, or substitute for the book. The public repository does not reproduce its text, proprietary models, or chapter structure. See [Origin and boundaries](docs/origin-and-boundaries.md).
