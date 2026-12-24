# Day 2 · Improving the software development lifecycle with DevOps

## Overview and prerequisites

The **software development lifecycle (SDLC)** describes how a need becomes working software. Recall the difference between building a package and deploying it. This lesson asks where a team can shorten the time between making a change and finding out whether it works.

## Follow a requirement through the lifecycle

| Phase | Question to answer | Output used by the next phase |
|---|---|---|
| Planning | What problem deserves work? | Scope and priorities |
| Requirements analysis | What must users be able to do? | Testable expectations |
| Design | How will the parts interact? | Architecture and component responsibilities |
| Implementation | How do we express the design in code? | Source changes |
| Testing | Does the change satisfy the requirements? | Results and defects |
| Deployment | How will users get the verified version? | Running release |
| Maintenance | What breaks or needs improvement in use? | Fixes and new requirements |

## Who works through the cycle

The source uses an e-commerce example and identifies several responsibilities:

| Responsibility | Typical concern in the lesson |
|---|---|
| Product owner or business analyst | Gather feedback and requirements from customers and stakeholders |
| Architect | Translate requirements into a design |
| Developer | Write and build the implementation |
| Tester or QA role | Verify behavior against requirements |
| DevOps or release role | Automate movement between environments and support deployment |

These roles are responsibilities rather than rigid job assignments. In smaller teams, one person may cover more than one role.

A requirement describes observable behavior. Design translates it into decisions about components and their interactions. A high-level design shows the major services and their connections. A low-level design explains how an individual component handles its work. Testers need the original requirement to decide whether the implementation is correct.

## Where DevOps fits

~~~text
Plan → Analyse → Design → Code → Build → Test → Deploy → Observe
                           ↑               │                │
                           └── Defect ─────┘                │
New planning decisions ←──────────── User feedback ─────────┘
~~~

1. Planning and analysis establish the expected result. Design gives developers an implementation plan.
2. Each submitted change can trigger a build and tests. A failed check returns evidence to the developer before release.
3. A validated package moves into the target environment. Observations from actual use inform the next planning cycle.

**Why automate the middle?** If developers finish several changes before anyone tests them, a failure implicates the entire batch. Checking smaller changes sooner narrows the investigation. Repeatable deployment also reduces the number of manual operations between a passing test and a running release.

## Supplementary dry run · A shopping cart

Suppose customers want to change quantities in their cart. The requirement specifies that two items costing ₹150 each should total ₹300.

| Step | Intermediate state | Decision |
|---|---|---|
| Design | Cart sends quantity to the pricing component | Test quantity changes |
| Implement | Screen shows two items but still displays ₹150 | Build succeeds because the code is valid |
| Test | Expected ₹300, observed ₹150 | Stop release and inspect calculation |
| Fix | Recalculate price whenever quantity changes | Repeat the build and test |
| Deploy | Test returns ₹300 | Release and check the live cart |

The test caught a business error because the team specified the expected value before implementation. A build alone could never establish that the price was correct.

## Comparisons and trade-offs

| Approach | Benefit | Cost |
|---|---|---|
| Sequential waterfall phases | Clear handoffs for stable requirements | Late changes can require revisiting earlier work |
| Agile iterations | Users can evaluate smaller increments sooner | Teams must revisit priorities regularly |
| Repeated manual checks | People can explore unexpected behavior | Repetition adds delay |
| Automated checks | Fast feedback on defined cases | Someone must maintain the tests |

Agile concerns how teams plan and iterate. DevOps connects development and operation of the software across those iterations. Choose tools by identifying the delay or failure they should address.

## Glossary and common mistakes

- **Artifact** means the output of a build, such as a packaged application. A **pipeline** is the sequence of jobs that builds, checks and delivers it.
- **Production** is the environment serving real users. A test environment lets the team evaluate changes before exposing users to them.
- **Supplementary pitfall.** A passing test for quantity one would miss the cart bug. Include a case where the expected result changes.

## Quick revision

Requirements define success. Design assigns responsibilities. Implementation creates the change. Testing compares actual and expected behavior. Deployment makes the change available. Maintenance feeds experience back into planning.

## Active recall · Supplementary practice

1. **Where should a wrong total be detected?** In a test that checks a known quantity and expected price.
2. **Why can a team using Agile still release slowly?** Each iteration may still wait for manual builds or deployments.
3. **What should guide tool selection?** Identify the bottleneck and check whether the tool reduces it.

## Final concept map

User need → requirement → design → implementation → verification → release → feedback → revised need.
