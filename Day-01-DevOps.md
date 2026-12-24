# Day 1 · Fundamentals of DevOps

> **Source** · DevOps Zero to Hero · Playlist position 1. English auto-captions checked. Practice and interview examples are supplementary.

## What you’ll learn

A developer finishes a feature on a laptop. Customers still see the old version. What needs to happen before they can use the new feature?

**DevOps** is a way for development and operations teams to work together. They share responsibility for getting changes to users quickly and keeping the software reliable. You can follow this lesson without knowing any tools.

## Who does what during a release?

A **release** makes a version of the software available to users. Here is how the teams in the lesson share the work.

1. The **developer** saves the changed code in a shared project folder called a **repository**. It keeps a history of changes so the team can find the exact version to test.
2. The **build and release engineer** takes that version and turns it into a package the team can install. This step is the **build**.
3. The **quality assurance (QA) team** tests the package. If a feature fails, the tester sends the developer the steps to repeat the problem and explains what should have happened.
4. The **systems administrator** prepares the server, a computer that runs the application. The release team installs the tested package there. Installing a version is called **deployment**.
5. The **operations team** checks that customers can use the application. If something goes wrong, the team shares the error details with the developer.

A small fix can take days if each person has to wait for the next team. A DevOps engineer works with these teams to find the delays and automate steps they repeat.

## What helps teams deliver changes safely?

| Practice | What the team does | Why it helps |
|---|---|---|
| Automation | Write a script that repeats setup steps | Each server gets the same setup |
| Code quality | Review changes and check the code for errors | Developers can fix problems before release |
| Continuous testing | Run tests every time the code changes | The team can see which change broke a feature |
| Continuous monitoring | Watch the running application for errors | The team can spot problems that affect customers |

### How do teams check changes before release?

With **continuous integration (CI)**, developers combine their changes often. An automated sequence of steps called a **pipeline** builds and tests the combined code. With **continuous delivery (CD)**, the team keeps a tested version ready to release. The team can still decide when to release it.

A pipeline can test an application, but it cannot tell you how customers are using it unless you also collect information from the running service. That is why monitoring matters after deployment.

### How the pieces work together

~~~text
Code change → Build → Automated checks
                            ├─ Fail → Report error → Developer fixes code → Rebuild
                            └─ Pass → Release package → Deploy to prepared server
~~~

1. The build creates a package from the developer’s code. The pipeline runs tests on that version.
2. If a test fails, the developer reads the error report, fixes the problem and starts a new build.
3. If the tests pass, the release team checks that the server has the right settings and libraries. The team can then install the package.

## Sample scenario · A missing dependency

A checkout page works on a developer’s laptop but fails on the test server. The error says a library is missing. A **dependency** is something the application needs to run. Here, the dependency is a library, a collection of code the checkout page uses.

1. Compare the libraries on the laptop and the test server. Identify the missing library and its version.
2. Add that version to the setup script. Installing it by hand would fix only the current server.
3. Run the script on a fresh test server. Try checkout again. If the order goes through, the team has shown that the script can set up a second machine correctly.

Writing the script takes time. Test it before using it on more servers because a mistake in the script can affect every server.

## Terms and common mistakes

- **Infrastructure** means the computing, storage and network resources that support software. **Provisioning** makes those resources available.
- **Build** produces a package. **Deployment** installs a version into an environment. A successful build alone says little about whether users can reach it.
- **Supplementary distinction.** Continuous delivery allows a release decision. Continuous deployment automatically releases changes that pass the required checks.

## What does a DevOps engineer do each day?

The engineer checks failed jobs, fixes setup scripts and talks to developers about slow releases. Before choosing a new tool, ask which step causes the delay. After the change, check whether that step still makes people wait.

### Interview preparation

If you are new to DevOps, describe a practice task and what you checked. If you have worked in other roles, say how long you worked in each role. Explain what you did yourself and where teammates helped.

## Quick revision

A build creates a package. Tests check its behavior. Deployment puts it on a server. Monitoring shows what happens when people use it.

## Practice and interview questions

**Sample scenario** — This is a practice exercise, not personal experience. Work on a copy of the example so you can start again.

### Exercise · Read a release record

| Release | Build | Tests | Deployment | Can users complete checkout? |
|---|---|---|---|---|
| A | Passed | Failed | Skipped | Unknown |
| B | Passed | Passed | Finished | No |

1. Find the first failure in each row. For A, send the developer the failed test and its expected result. Keep A out of production, the system real customers use.
2. For B, read the application logs, which record events and errors. Compare the settings with the last working version.
3. Ask an authorized operator to follow the team’s recovery steps. If the team restores the previous version, repeat checkout. Tell the manager which action failed and whether customers can now place orders.

**Weak answer** — “I use automation tools.”

**Stronger answer** — “Customers couldn’t check out even though the deployment finished. I’d pause the release and check the logs. If we needed to restore the previous version, I’d ask the release team to do that. Then I’d place a test order. That extra check takes time, but it tells us whether checkout works again.”

### Test yourself

1. What does continuous integration check?
2. Why test the automation itself?
3. Which failure should the developer investigate first in A? What should the manager hear about B?

### Answers

1. Whether combined changes build and pass the configured checks.
2. A faulty setup script can introduce the same defect on every machine.
3. For A, check the first failed test. For B, tell the manager that checkout failed and whether a test order worked after recovery.

## Concept map

Shared responsibility → repeatable setup and automated checks → earlier feedback → more dependable releases.
