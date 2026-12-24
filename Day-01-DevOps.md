# Day 1 · Fundamentals of DevOps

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

## Supplementary dry run · A missing dependency

A checkout feature works locally. The test server lacks a library. A manual installation fixes that server, but the next server will fail in the same way. Add the library to the environment setup, prepare a fresh server and run the checkout test again. A passing test on the fresh machine gives evidence that the setup is reproducible.

**Trade-off.** A manual repair may be quicker for one machine. Automating setup takes initial effort and saves repeated work across machines. An incorrect script can repeat the same mistake everywhere, so verify the result.

## Terms and common mistakes

- **Infrastructure** means the computing, storage and network resources that support software. **Provisioning** makes those resources available.
- **Build** produces a package. **Deployment** installs a version into an environment. A successful build alone says little about whether users can reach it.
- **Supplementary distinction.** Continuous delivery allows a release decision. Continuous deployment automatically releases changes that pass the required checks.

## Quick revision

For an interview, explain the delivery problem first. Describe one manual handoff, how you automated it and how you checked the outcome. Naming tools alone leaves the problem and result unclear.

## How DevOps is broader than CI/CD

The source describes **CI/CD** as continuous integration and continuous delivery, but it does not treat CI/CD as the complete definition of DevOps. The four operational pillars used in the lesson are:

| Area | Lesson concept | Why it matters |
|---|---|---|
| Automation | Reduce repeated manual work | Releases and environment changes happen more consistently |
| Quality | Prevent defective delivery | Faster work is useful only if the result remains reliable |
| Monitoring | Report failures or abnormal behavior | Teams receive evidence from systems in operation |
| Continuous testing | Verify automation and application behavior | Testing prevents automation from becoming a fast path to defects |

This means a useful DevOps answer can combine **automation, quality, monitoring and continuous testing** rather than listing CI/CD tools alone.

## Active recall · Supplementary practice

1. **Why can delivery be slow when coding is fast?** Provisioning, testing and release requests can each sit in a queue.
2. **What does CI catch?** Changes that work separately can fail when combined.
3. **How would you check whether setup is repeatable?** Recreate the environment and run the same application checks there.

## Final concept map

Shared responsibility → repeatable setup and automated checks → earlier feedback → more dependable releases.
