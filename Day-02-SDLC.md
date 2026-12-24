# Day 2 · Improving the software development lifecycle with DevOps

> **Source** · DevOps Zero to Hero · Playlist position 2. English auto-captions checked. Practice and interview examples are supplementary.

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
| Maintenance (supplementary) | What breaks or needs improvement in use? | Fixes and new requirements |

## Who works through the cycle

The source uses an e-commerce example and identifies several responsibilities:

| Responsibility | Typical concern in the lesson |
|---|---|
| Product owner or business analyst | Gather feedback and requirements from customers and stakeholders |
| Architect | Translate requirements into a design |
| Developer | Write and build the implementation |
| Tester or quality assurance (QA) role | Verify behavior against requirements |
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

## Sample scenario · Supplementary dry run · A shopping cart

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

## Source · From a proposed children's catalogue to a release

A merchant suggests adding children's clothing to a store. The product owner and business analyst gather feedback. If customers have little interest, the team can reconsider before paying for development. If demand exists, document what the catalogue must do so designers and testers have a shared reference.

| Design document | Decision | Question for review |
|---|---|---|
| High-level design (HLD) | Choose the database and number of application copies, called replicas | Can the system handle seasonal traffic? |
| Low-level design (LLD) | Specify how a component implements its assigned behavior | What should the developer build inside this component? |

Developers take work items from Jira, a tool for tracking tasks, and submit changes to a shared repository. A pull request (PR) lets a peer review the proposed changes. After integration, teams build and test the application, verify it in staging and deploy the accepted version. Feedback can start another cycle.

**Waterfall** organizes work into successive phases. **Iterative development** revisits the work in cycles. **Agile** teams can plan small increments in short periods called sprints. Even a short sprint can end in a long release queue. The lesson focuses DevOps effort on building, testing and deploying, while asking engineers to understand the earlier decisions that give those steps meaning.

## Quick revision

Requirements define success. Design assigns responsibilities. Implementation creates the change. Testing compares actual and expected behavior. Deployment makes the change available. Maintenance feeds experience back into planning.

## Supplementary explanation · Independent practice

**Sample scenario** · Fictional exercise, not personal experience. Use a private worksheet with dummy data. Keep the original for comparison and discard the working copy to undo changes.

### Exercise · Review a catalogue change

1. Write a requirement that a shopper can open the children's category and see its items. Prepare a test catalogue with one children's item and one adult item.
2. Compare the requirement with the result in staging. Expect only the children's item. An empty result and a result containing both items are different failures.
3. For an empty result, check that the test data loaded. For both items, inspect the category filter. Attach expected and observed items to the work item, return the change for correction and rerun the same test before promotion. Keep test data separate from customer records.

**Weak answer** — “DevOps starts when someone deploys.”

**One-minute answer** — “The catalogue team needs fast feedback on changes. I would turn its agreed behavior into a repeatable test and run it against each proposed build. If the catalogue includes adult items, the test should block promotion and show the developer the unexpected result. Maintaining fixtures takes work, but the team can see whether the corrected build returns exactly the intended item before release.”

### Active recall

1. Why check demand before design?
2. Where would you record replica count? What follow-up belongs in component design?
3. Which check distinguishes a successful build from a correct catalogue?

### Answers

1. Early feedback can prevent investment in an unwanted feature.
2. Record capacity decisions in the HLD. Specify the component's selection logic in the LLD.
3. Compare the actual items with the agreed set. A successful build establishes that the package was produced.

## Final concept map

User need → requirement → design → implementation → verification → release → feedback → revised need.
