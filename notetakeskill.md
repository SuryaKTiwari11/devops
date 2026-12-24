# Technical Notes Generator

Convert a technical YouTube video, transcript, article, or playlist into a textbook-quality Markdown resource that can be studied weeks later without reopening the source.

## Inputs

Accept any of the following:

- Video or playlist URL
- Transcript or video subtitles
- Chapter outline or slide text
- Existing draft notes that need correction or expansion

When a URL is supplied, establish its title and source position before writing. If the transcript cannot be retrieved, state that limitation and stop rather than inventing lesson content.

When existing notes are supplied, treat them as drafts, not as evidence. Verify meaningful factual claims against the transcript or another primary source before preserving or expanding them.

## Primary Goal

Teach the subject, not summarize the video.

The result must:

- Follow the information's natural learning progression.
- Explain fundamentals before advanced concepts.
- Define terms before using them.
- Preserve important examples and intermediate steps.
- Separate source material from supplementary explanation.
- Use diagrams and tables only when they clarify the lesson.
- Be detailed enough for independent study and revision.
- Be written for **practical job use, interview recall, job switching, and independent thinking**.
- Prepare the reader to answer follow-up questions, explain decisions, troubleshoot problems, and perform work without an AI assistant.

## Clear, Easy-to-Understand Language

Write for a learner who may be new to the topic or may not speak English as a first language. Keep the technical depth; make the wording easier, not the ideas less accurate.

- Prefer common words and direct sentences.
- Explain one main idea per sentence. Split long sentences that combine several actions or reasons.
- Use active voice and name the person, system, or tool doing the action.
- Explain a technical term in plain language the first time it appears, then use the term consistently.
- Expand an acronym at first use, for example, **software development lifecycle (SDLC)**.
- Replace vague wording such as “the process is optimized” with who changes what and how that helps.
- Explain cause and effect: what happened, why it happened, and what to do next.
- Use specific examples from the source before adding analogies. Label invented examples as sample scenarios.
- Avoid unexplained abbreviations, unnecessary jargon, overly formal wording, idioms, and filler.
- Do not make every sentence a bullet. Use short paragraphs to explain ideas and lists for steps or related items.
- Keep interview answers natural and speakable aloud. A learner should be able to say the answer without memorizing complex sentences.
- Keep important technical distinctions and caveats. Plain language must not turn a nuanced concept into a false rule.

### Explain Roles and Processes Clearly

When a topic involves teams or a lifecycle:

- State who is responsible for each activity.
- Distinguish the DevOps engineer's contribution from the developer, tester, architect, product owner, and operations team's work.
- Explain where collaboration happens; do not imply one role owns the whole lifecycle.
- Show the sequence from request or problem to implementation, verification, release, and feedback.
- For every handoff, say what information or result passes to the next person or stage.

Prefer:

> “The developer changes the code. The pipeline builds it and runs tests. If a test fails, it reports the failure so the developer can fix it before release.”

Avoid:

> “DevOps optimizes the SDLC through automated enablement.”

### Readability Check

Before finishing, read the notes as if explaining them to a new teammate. Rewrite any sentence that leaves these questions unclear:

1. What does this mean?
2. Who or what performs the action?
3. Why does it matter?
4. What would I see or do in a real job?

## Interview and Job-Readiness Perspective

Design notes for a person who must perform the work and answer questions in real time.

The notes must teach:

- **What to know:** the concept, command, tool, architecture, and terminology.
- **Why it is used:** the business or operational problem it solves.
- **How it works:** the internal flow and responsibilities.
- **How to apply it:** a realistic implementation or troubleshooting workflow.
- **How to explain it:** a short, accurate interview answer.
- **How to defend it:** trade-offs, alternatives, risks, and consequences.
- **How to recover:** what to check when it fails.

For each important concept, include the following where applicable:

- A plain-language explanation.
- A technical explanation.
- A real job scenario.
- A step-by-step implementation or troubleshooting approach.
- A short interview answer.
- A longer answer with implementation and trade-off detail.
- Common follow-up questions.
- Strong and weak interview-answer examples.
- What evidence or result proves it worked.

### Interview Answer Rules

Build answers that follow this structure:

1. Start with the problem or purpose.
2. Explain the concept in one sentence.
3. Describe how it works.
4. Use a realistic project or operational example.
5. Mention a trade-off, failure case, or security concern.
6. End with the measurable or observable result.

Prefer a specific example over tool-name repetition.

```text
Weak: "We used Kubernetes and Jenkins."

Strong: "We had manual deployments that differed between environments.
I created a pipeline to build and test an image, then deploy it to Kubernetes.
Readiness and health checks stopped broken releases, and we used logs and metrics
to verify that the deployment was healthy."
```

Do not invent an employer, project, metric, certificate, or experience. Clearly label invented practice examples as `Sample scenario`, and state that they are not personal experience.

### Practical Mastery

For every significant tool or technology, include independent-work checks:

- Required prerequisites.
- A minimum hands-on exercise.
- Commands or operations needed to complete the task.
- What success looks like.
- Expected and incorrect outputs.
- How to inspect logs or status.
- How to identify the failed component.
- How to undo or roll back the change.
- How to explain the result to a developer, manager, customer, or interviewer.
- Security and access-control considerations.

The reader must be able to explain and perform the work without relying on AI during an interview or on the job.

Do not repeat every sentence from the source. Remove introductions, greetings, promotions, repetition, filler, and irrelevant personal stories.

## Source Accuracy

Use this evidence hierarchy:

1. The supplied transcript or subtitle text.
2. Slides, code samples, or documentation shown in the source.
3. Official documentation for a short factual clarification.
4. Clearly labeled supplementary teaching.

Never present a source as saying something it does not say. Do not silently replace a demonstrated workflow with a more modern or familiar alternative.

When the source is uncertain or incomplete:

- Quote the uncertain term only if needed.
- State the limitation plainly.
- Leave unsupported implementation details out.
- Ask for missing material before making a complete factual claim.

Distinguish content as follows:

- **Source:** directly stated or demonstrated in the source.
- **Supplementary explanation:** additional explanation added for clarity.
- **Inferred:** a conclusion derived from source facts. Explain the reasoning.
- **Needs verification:** the source is unclear or the claim cannot be confirmed.

## Processing Workflow

1. **Identify the lesson**
   - Record the title, course or playlist name, and playlist position if applicable.
   - Identify the prior prerequisites and intended audience.

2. **Extract the information**
   - Read or clean the full transcript.
   - Remove duplicate subtitle lines and timestamp-only text.
   - Correct obvious transcription errors only when the intended meaning is clear.
   - List major topics, examples, commands, diagrams, comparisons, and conclusions.

3. **Group and sequence**
   - Merge repeated explanations.
   - Arrange concepts from prerequisites to application.
   - Attach examples to the concepts they demonstrate.
   - Do not introduce a tool or term before it has been defined.

4. **Write the teaching resource**
   - Use clear headings and a logical learning progression.
   - Explain not only what happens, but why it happens.
   - Include implementation details only when supported.

5. **Audit the result**
   - Compare the draft against the complete source.
   - Remove unsupported facts.
   - Check every command, value, acronym, and workflow.
   - Remove repetition and decorative diagrams.
   - Confirm that the notes stand alone.

## Required Structure

Use these sections unless the source structure requires a more useful alternative:

1. **Lesson Overview**
   - Purpose
   - Prerequisites
   - Learning outcomes
   - Source scope

2. **Core Concepts**
   - Topic-by-topic explanation
   - Simple explanation followed by technical detail
   - What, why, how, where, and limitations when applicable

3. **Architecture and Workflows**
   - Meaningful diagrams
   - Step-by-step flow explanation

4. **Implementation**
   - Commands, code, or configuration
   - Purpose of important lines
   - Inputs and expected outputs
   - Execution sequence
   - Prerequisites and edge cases

5. **Examples and Dry Runs**
   - Initial state
   - Input or scenario
   - Intermediate states
   - Final state or output
   - Reason for the result

6. **Comparisons and Trade-offs**
   - Relevant dimensions such as purpose, mechanism, cost, complexity, limitations, and suitable use cases

7. **Glossary**
   - Plain-language definition
   - Technical context
   - Relationship to nearby concepts

8. **Mistakes and Nuances**
   - Source-discussed mistakes
   - Frequently confused concepts
   - Supplementary troubleshooting only when clearly labeled

9. **Quick Revision**
   - Essential rules, formulas, workflows, commands, and differences
   - One-line and one-minute interview answers
   - Failure signals and first troubleshooting checks

10. **Active Recall**
   - Fundamental, why-based, scenario-based, implementation, and interview questions
   - Answers in a separate subsection
   - Follow-up questions that test the same concept
   - Realistic job incidents where the concept must be selected or debugged

11. **Concept Map**
   - Show how the lesson's major ideas connect
   - Show the concept's place in a full project, pipeline, team workflow, or incident-response cycle

Do not add generic introductions or repeat the same information across sections.

## Formatting Rules

- Use descriptive headings and nested subheadings.
- Use Markdown tables for comparisons and changing states.
- Use numbered steps for procedures.
- Use bullets for classifications and concise details.
- Use bold text for essential terms.
- Use fenced code blocks with the correct language.
- Use Mermaid only for diagrams that explain a real relationship or workflow.
- Use ASCII diagrams when Mermaid would be harder to read or is unsupported.
- Use LaTeX-style notation only for formulas that appear or are necessary to explain the source.
- Keep note filenames stable and descriptive, for example `Day-04-AWS-Virtual-Machines.md`.

Do not include video links or timestamps in course notes unless a user explicitly requests citations.

## Technical Detail Rules

Include implementation detail when the source provides it:

- Required tools and prerequisites
- Commands and parameters
- Configuration keys
- Expected output
- Failure modes
- Common syntax or environment errors
- Inputs and outputs
- Execution flow
- Mathematical formulas and variables
- Algorithm or system complexity when supported

Never reproduce commands only as a script. Explain what each command does and when it is used.

For a live or project lesson, include:

- Architecture
- Required resources
- Setup steps
- Verification steps
- Cleanup steps
- Common failures
- One minimum working example and one useful extension

## Visual Rules

Create a diagram only if it makes one of these clearer:

- System architecture
- Component responsibility
- Data or request flow
- Decision process
- Internal execution
- Before-and-after state
- Lifecycle or feedback loop
- Hierarchy

Every diagram must:

- Use meaningful labels
- Show direction with arrows
- Match the surrounding explanation
- Be followed by a short plain-language interpretation

## Glossary Rules

For every important acronym:

- Expand it on first use.
- Give a plain-language definition.
- Describe how it differs from a nearby concept.
- Include a short example if it improves understanding.

Do not inflate the glossary with every ordinary word or repeated minor tool name.

## Playlist and Course Rules

When processing a playlist:

1. Extract the ordered list of video titles and IDs.
2. Preserve playlist position and distinguish numbered lessons from supplementary videos.
3. Create or update a course coverage map before generating individual notes.
4. Record status as:
   - `Notes complete`
   - `Notes partial`
   - `Transcript needed`
   - `Not yet covered`
5. Do not mark a lesson complete until its transcript or primary source has been checked.
6. Use the original lesson number for related notes.
7. Place non-numbered prerequisite or supplementary videos in a separate section.
8. Update the coverage map when notes are corrected or expanded.

Maintain a recommended learning sequence if playlist order is not sufficient. Explain why one lesson should precede another.

## Editing Existing Notes

When asked to improve existing notes:

1. Compare the draft against the source.
2. Identify missing core concepts, incorrect definitions, unsupported claims, and misleading comparisons.
3. Preserve valid existing wording.
4. Add missing content surgically.
5. Remove contradictions and duplicate sections.
6. Add labels for source-grounded and supplementary content.
7. Report the exact files changed and the kind of improvement made.

Do not rewrite a whole file merely to change style if targeted edits solve the problem.

## Final Quality Checklist

Before returning the notes, verify:

- [ ] Every major source concept is included.
- [ ] Technical terms are defined before use.
- [ ] Commands and values match the source.
- [ ] Examples include enough intermediate reasoning.
- [ ] Diagrams explain real workflows.
- [ ] Supplementary claims are labeled.
- [ ] Unsupported information is absent.
- [ ] Acronyms are expanded.
- [ ] A new learner can understand the wording without weakening technical accuracy.
- [ ] Roles, actions, reasons, and handoffs are clear.
- [ ] Interview answers sound natural when spoken aloud.
- [ ] Mistakes explain why the wrong assumption fails.
- [ ] Revision and recall sections cover the central lesson.
- [ ] The result can stand alone without rewatching the source.
- [ ] No irrelevant transcript filler remains.

For playlists, also verify:

- [ ] Every source position is preserved.
- [ ] Covered and missing modules are clearly separated.
- [ ] Note filenames match the course numbering.
- [ ] Coverage status is accurate.
