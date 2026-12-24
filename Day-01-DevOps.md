# Day 1 · Fundamentals of DevOps

> **Source** · DevOps Zero to Hero · Playlist position 1. English auto-captions checked. Practice and interview examples are supplementary.

## Overview and prerequisites

Start with the difference between writing a feature and delivering it. A developer can finish a feature on a laptop while customers still use yesterday's version. **DevOps brings development and operations together to make the journey from code to working software faster and more reliable.** No prior tooling experience is required.

## Where delivery slows down

Developers implement changes. Operations teams provide machines and keep applications running. Quality assurance (QA) teams check whether the software behaves as expected. When each group waits for a separate request, a short change can spend most of its time in queues.

Imagine a developer asking for a server. An administrator checks capacity and prepares the machine. Someone installs dependencies, another person copies the application, and a tester checks the result. If the environment differs from the developer's machine, the teams must trace the difference and repeat part of the work.

## Four ways to improve delivery

| Practice | What changes | Why it helps |
|---|---|---|
| Automation | Encode repeatable steps in scripts or jobs | Each release follows the same procedure |
| Infrastructure management | Prepare and configure the resources the application needs | Teams can reproduce a working environment |
| Continuous integration (CI) | Merge changes frequently and check the combined code | Developers discover incompatible changes early |
| Continuous delivery (CD) | Keep validated changes ready for release | Teams can release a tested version when needed |

### How the pieces work together

~~~text
Code change → Build → Automated checks
                            ├─ Fail → Report error → Developer fixes code → Rebuild
                            └─ Pass → Release package → Deploy to prepared server
~~~

1. A build turns source files into a usable package. A check examines that version.
2. A failure gives the developer a specific problem to investigate. The corrected version goes through the checks again.
3. A passing package can be deployed once the destination has the required resources and configuration. Preparing infrastructure and building software solve different parts of delivery.

## Sample scenario · Supplementary dry run · A missing dependency

A checkout feature works locally. The test server lacks a library. A manual installation fixes that server, but the next server will fail in the same way. Add the library to the environment setup, prepare a fresh server and run the checkout test again. A passing test on the fresh machine gives evidence that the setup is reproducible.

**Trade-off.** A manual repair may be quicker for one machine. Automating setup takes initial effort and saves repeated work across machines. An incorrect script can repeat the same mistake everywhere, so verify the result.

## Terms and common mistakes

- **Infrastructure** means the computing, storage and network resources that support software. **Provisioning** makes those resources available.
- **Build** produces a package. **Deployment** installs a version into an environment. A successful build alone says little about whether users can reach it.
- **Supplementary distinction.** Continuous delivery allows a release decision. Continuous deployment automatically releases changes that pass the required checks.

## Source · Trace the handoffs and explain your role

A developer checks code into a shared version-control repository. A build and release engineer retrieves it, produces a binary (a runnable build output) and makes it available for testing. Testers exercise that version. A systems administrator prepares the destination. The release then moves through environments such as staging, where teams rehearse the release, and production, where customers use it.

Each handoff can introduce a wait. If a security fix is urgent, waiting for someone to prepare a machine matters as much as the time spent coding. Automating a faulty step also reproduces the fault faster. The lesson pairs automation with code quality, continuous testing and continuous monitoring. Testing checks expected behavior. Monitoring tells the team what happens after the software starts running.

### Interview preparation

The instructor recommends distinguishing total professional experience from time spent doing DevOps work. A beginner can describe a learning exercise and explain what they actually verified. An experienced candidate can describe current responsibilities, a specific delivery problem and their own contribution. Be ready to explain each tool you mention and how you work with developers.

**Daily work** includes finding manual steps, maintaining existing automation, investigating failed jobs and evaluating whether a new tool would improve delivery. Ask which delay it removes and how the team would recognize success.

## Quick revision

For an interview, explain the delivery problem first. Describe one manual handoff, how you automated it and how you checked the outcome. Naming tools alone leaves the problem and result unclear.

## How DevOps is broader than continuous integration and continuous delivery (CI/CD)

The source describes **CI/CD** as continuous integration and continuous delivery, but it does not treat CI/CD as the complete definition of DevOps. The four operational pillars used in the lesson are:

| Area | Lesson concept | Why it matters |
|---|---|---|
| Automation | Reduce repeated manual work | Releases and environment changes happen more consistently |
| Quality | Prevent defective delivery | Faster work is useful only if the result remains reliable |
| Monitoring | Report failures or abnormal behavior | Teams receive evidence from systems in operation |
| Continuous testing | Verify automation and application behavior | Testing prevents automation from becoming a fast path to defects |

This means a useful DevOps answer can combine **automation, quality, monitoring and continuous testing** rather than listing CI/CD tools alone.

## Supplementary explanation · Independent practice

**Sample scenario** · Fictional exercise, not personal experience. Use a private worksheet with dummy data. Keep the original for comparison and discard the working copy to undo changes.

### Exercise · Read a release record

1. Copy this job history into a worksheet. Build A passed, tests A failed, deployment A skipped. Build B passed, tests B passed, deployment B succeeded, application check B failed.
2. Mark the first failure in each run. For A, inspect the test report. For B, compare application logs and configuration with the last healthy version.
3. Hold A. For B, use the approved recovery procedure to restore the last healthy package and repeat the application check. Record whether users can complete the affected action. Keep release access limited to authorized operators.

**Weak answer** — “I use automation tools.”

**One-minute answer** — “A release can pass its build and still leave customers unable to use the service. I would automate repeatable steps, test the package before promotion and check the running application afterward. In run B the release job finished, but the application check failed. I would stop further rollout, restore the previous healthy version and repeat the check. The extra checks take time, but they give the team evidence that service has recovered.”

### Active recall

1. What does continuous integration check?
2. Why test the automation itself?
3. Which failure should the developer investigate first in A? What should the manager hear about B?

### Answers

1. Whether combined changes build and pass the configured checks.
2. A faulty setup script can introduce the same defect on every machine.
3. Share the first failing test and its expected result. Report the affected user action, recovery status and latest verification result to the manager.

## Final concept map

Shared responsibility → repeatable setup and automated checks → earlier feedback → more dependable releases.
