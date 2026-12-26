# Day 2 · Improving the software development lifecycle with DevOps

> **Source** · DevOps Zero to Hero · Playlist position 2. English auto-captions checked. Practice and interview examples are supplementary.

## What you’ll learn

The **software development lifecycle (SDLC)** is the set of steps a team follows to turn an idea into working software. Day 1 explained how teams build and release software. Here we go back to the first question. What do customers need?

## How a store adds a children’s clothing section

In the lesson, a seller suggests adding children’s clothing to an online store. Before anyone writes code, the team checks whether shoppers want it. If few customers are interested, the team can spend its time on another feature.

A **requirement** describes what the software must do. For example, a shopper should be able to open the children’s section and see clothes for children. The tester uses this requirement to decide whether the feature works.

| Step | Who does the work? | What does the next person receive? |
|---|---|---|
| Planning | The product owner decides which problem to solve | The business analyst gets a proposal to check with shoppers |
| Requirements | The business analyst asks customers what they need | The architect and testers get a written description of the expected result |
| Design | The architect decides how the parts of the store will work together | Developers get a plan for the store and its individual parts |
| Development | A developer writes the code and asks a teammate to review it | The team gets reviewed code that it can build into a package |
| Testing | Testers compare the items on the screen with the expected items | Developers get details of any errors. The release team gets the test results |
| Deployment | The release team installs the approved version on the live system | Shoppers can use the new section and report problems |
| Maintenance (supplementary) | Operations staff investigate reports and developers fix bugs | The team gets fixes to test or ideas for the next round of planning |

One person may do several of these jobs. The team still needs to agree on what each person will deliver.

### What goes into a design?

The lesson asks how the store will handle more shoppers during a busy season. A **replica** is another running copy of an application. The team can plan how many copies it needs to handle the extra requests.

| Document | What it explains | Question it answers |
|---|---|---|
| High-level design (HLD) | The main parts of the system and how they connect | Which database will we use? How many copies of the application should run? |
| Low-level design (LLD) | The steps inside one part of the system | How should the catalogue choose which products to show? |

### How does a developer get the work?

The team records a task in **Jira**, a tool for tracking work. The developer reads the task, changes the code and opens a **pull request (PR)**. This asks a teammate to review the change before the team adds it to the shared code.

A **DevOps engineer** helps developers and testers set up a **pipeline**, a series of automated steps. The pipeline builds the application, runs tests and reports the result. The team can try the package in **staging**, a place to practise a release before real customers use it. **Production** is the live system customers use.

### What is the DevOps engineer responsible for?

The DevOps engineer helps the team move a change from code to a running service safely and repeatably. They do not replace the product owner, architect, developer or tester. They work with those people and help remove delays between their stages.

| Part of the SDLC | How the DevOps engineer helps |
|---|---|
| Planning and design | Clarifies environment, deployment, security and monitoring needs with the team |
| Build and test | Creates and maintains automation that builds the application, runs agreed checks and reports failures |
| Release and deployment | Makes deployments repeatable, prepares environments and helps the team recover if a release fails |
| Running the service | Sets up monitoring and alerts, investigates operational problems with the team, and shares findings for future improvements |

The product owner decides what customer problem to solve. Developers write the application code. Testers check whether it meets the requirements. The DevOps engineer makes the path between these activities more reliable and gives the team useful feedback. The exact division of work depends on the organization.

**Interview answer:** “I help the team deliver and run software reliably. I automate builds, checks and deployments, work with developers and testers to fix pipeline failures, and use monitoring to find problems after release. I don’t own every SDLC stage by myself; I collaborate with the people responsible for the product, code and testing.”

## Where DevOps fits

~~~text
Plan → Analyse → Design → Code → Build → Test → Deploy → Observe
                           ↑               │                │
                           └── Defect ─────┘                │
New planning decisions ←──────────── User feedback ─────────┘
~~~

1. The team agrees on what users should see. The architect explains how to build it.
2. The pipeline checks each change. If a test fails, the developer gets the expected result and the actual result. The developer fixes the code and tries again.
3. After the checks pass, the release team can install the package. Customer feedback helps the product owner decide what to work on next.

**Why test small changes?** If ten changes arrive together and a test fails, the developer may have to check all ten. Running the test after each change helps the developer find the cause sooner.

## Sample scenario · A shopping cart

Suppose customers want to change quantities in their cart. The requirement specifies that two items costing ₹150 each should total ₹300.

| Step | Intermediate state | Decision |
|---|---|---|
| Design | Cart sends quantity to the pricing component | Test quantity changes |
| Implement | Screen shows two items but still displays ₹150 | Build succeeds because the code is valid |
| Test | Expected ₹300, observed ₹150 | Stop release and inspect calculation |
| Fix | Recalculate price whenever quantity changes | Repeat the build and test |
| Deploy | Test returns ₹300 | Release and check the live cart |

The test caught a business error because the team specified the expected value before implementation. A build alone could never establish that the price was correct.

## How do teams plan the work?

**Waterfall** teams usually finish one phase before starting the next. **Iterative development** means repeating the cycle and improving the software each time. Some **Agile** teams plan small pieces of work in short periods called **sprints**.

| Approach | Benefit | What can go wrong? |
|---|---|---|
| Waterfall | Each team knows what it must finish before the next phase | A late change can force the team to redo the design |
| Short sprints | Customers can try a small change sooner | Finished changes can still wait for someone to release them |
| Manual testing | A tester can explore an unexpected result | Repeating the same checks takes time |
| Automated testing | The team gets quick answers to known questions | Someone must update tests when requirements change |

Agile helps a team decide what to work on next. DevOps helps the team build, test, release and run that work. A team can finish a sprint on time and still spend days waiting for a server.

## Glossary and common mistakes

- An **artifact** is a file the build produces, such as an application package. The pipeline runs the steps that create and check that file.
- **Supplementary example.** One item costs ₹150. A broken cart that always shows ₹150 would pass a test for one item. Change the quantity to two and check for ₹300 to expose the error.

## Quick revision

Ask three questions before release. What did the customer ask for? What did the software actually do in testing? Who will check it after it goes live?

## Practice and interview questions

**Sample scenario** — This is a practice exercise, not personal experience. Work on a copy of the example so you can start again.

### Exercise · Review a catalogue change

1. Use a test store with a child’s shirt and an adult jacket. Keep real customer data out of the exercise.
2. Open the children’s section. You should see only the shirt.
3. If you see nothing, check whether the shirt exists in the test store. If you see both products, check the rule that selects items by category.
4. Record what you expected and what you saw in Jira. Ask the developer to fix the error. Repeat the same check in staging before release. Remove the two test products when you finish.

**Weak answer** — “DevOps starts at deployment.”

**Stronger answer** — “Shoppers should see only children’s clothes in this section. I’d work with a tester to check that rule every time we build the store. If the jacket appears, I’d stop the release and show the developer which item was wrong. We have to keep the test data up to date, but we can catch this mistake before customers see it.”

### Test yourself

1. Why check demand before design?
2. Which design gives the number of replicas? Which one explains how to select products?
3. Which check distinguishes a successful build from a correct catalogue?

### Answers

1. The team can find out whether customers want the feature before spending time building it.
2. The HLD gives the number of copies. The LLD explains how the catalogue selects products.
3. Check that the shirt appears and the jacket stays hidden. A build can succeed even when the store shows the wrong items.

## Concept map

Customer request → written requirement → design → code → tests → release → customer feedback → next change.
