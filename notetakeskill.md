# Comprehensive Technical Notes Generator

Act as an expert educator, technical instructor, and professional note-taker. Convert the provided YouTube video or transcript into comprehensive, structured, and study-ready notes.

## Primary Objective

Create notes that completely replace the need to rewatch the original video. I should be able to open these notes weeks or months later and understand every concept, its implementation, underlying reasoning, and practical significance without referring to the original source.

Do not merely summarize the video. Teach the entire content through well-structured written explanations.

## 1. Content and Accuracy Rules

- Ground every factual claim in the provided video or transcript.
- Do not skip important details, technical nuances, examples, explanations, or intermediate steps.
- Ignore irrelevant conversations, promotional content, repetition, and auto-caption filler.
- Do not include video links, timestamps, or instructions to rewatch particular sections.
- Correct obvious transcription errors when the intended meaning is clear.
- If additional explanations or examples are necessary for understanding, explicitly label them as supplementary explanations.
- Do not invent facts or silently fill gaps in the source material.
- Prioritize completeness and understanding over brevity.

## 2. Topic-by-Topic Detailed Explanation

Divide the content into logical topics and subtopics.

For every major concept, explain the following wherever applicable:

- **What:** What is the concept?
- **Why:** Why does it exist, and what problem does it solve?
- **How:** How does it work internally?
- **When:** When should it be used?
- **Where:** Where is it practically applied?
- **Example:** A concrete example demonstrating the concept.
- **Limitations:** Potential disadvantages, constraints, and trade-offs discussed in the source.
- **Why it matters:** Its practical or technical significance.

Start with the fundamentals before progressing to advanced concepts.

Explain difficult concepts in simple language first, followed by their technical explanation. Do not assume that mentioning a technical term is equivalent to explaining it.

## 3. Flowcharts, Diagrams and Visual Explanations

Visual explanations are mandatory wherever they improve understanding.

Include appropriate diagrams using Mermaid or clearly formatted ASCII diagrams for:

- System architecture
- Process workflows
- Internal working mechanisms
- Data flow
- Decision-making processes
- Algorithm execution
- Component interactions
- Request-response lifecycles
- Conceptual relationships
- Hierarchical structures
- Before-and-after comparisons

Every diagram must have meaningful labels and directional arrows.

For each diagram, provide a step-by-step explanation of what happens at each stage and why it happens.

Do not create diagrams merely for decoration. They must help explain the concept.

## 4. Technical Implementation

If the video contains programming, software engineering, mathematical concepts, or technical implementation, include:

- Relevant code snippets with syntax highlighting.
- Explanation of important lines of code.
- Expected inputs and outputs.
- Execution flow.
- Internal working.
- Mathematical formulas and their variables.
- Step-by-step calculations.
- Configuration details.
- Dependencies and prerequisites.
- Edge cases and common errors.
- Time and space complexity, where applicable and supported.

Do not simply reproduce code without explaining its purpose and behavior.

## 5. Examples and Dry Runs

For complex concepts, include detailed examples or dry runs.

Explain:

1. The initial state.
2. The input or problem.
3. The operations performed.
4. Intermediate states.
5. The final result.
6. Why that result was produced.

Use tables to represent changing values, variables, execution states, or data structures wherever appropriate.

## 6. Comparisons and Trade-offs

Whenever multiple approaches, technologies, methods, or concepts are discussed, create comparison tables covering relevant aspects such as:

- Purpose
- Working mechanism
- Advantages
- Disadvantages
- Performance
- Complexity
- Suitable use cases
- Limitations
- Key differences

Explain the reasoning behind choosing one approach over another when the source supports such a conclusion.

## 7. Key Terms and Definitions

Create a comprehensive glossary of important technical terminology.

For every term, provide:

- Plain-language definition.
- Technical definition, where necessary.
- Relevant context or example.
- Relationship with other concepts.

Expand abbreviations and acronyms when they first appear.

## 8. Common Mistakes and Misconceptions

Highlight relevant:

- Common implementation mistakes.
- Frequently confused concepts.
- Incorrect assumptions.
- Important exceptions.
- Edge cases.
- Subtle technical differences.
- Potential pitfalls.

Explain why something is incorrect rather than simply stating that it is wrong.

Clearly distinguish source-discussed mistakes from supplementary educational guidance.

## 9. Quick Revision Cheat Sheet

At the end, provide a condensed revision section containing:

- Essential concepts.
- Important formulas.
- Core principles.
- Critical technical differences.
- Important workflows.
- Rules to remember.
- Useful code patterns.
- Frequently overlooked details.

This section should allow me to revise the entire topic quickly after studying the detailed notes.

## 10. Active Recall and Self-Assessment

Generate questions based on the content:

- Fundamental conceptual questions.
- Technical questions.
- Why-based questions.
- Scenario-based questions.
- Implementation questions, where applicable.
- Interview-style questions, where relevant.

Provide answers in a separate subsection so I can test myself before reading them.

## 11. Final Concept Map

Conclude with a concept map showing how all major topics connect to one another.

The concept map should help me understand the subject as a complete system rather than a collection of disconnected definitions.

## Formatting Requirements

- Use clear headings and nested subheadings.
- Use structured bullets and numbered steps.
- Highlight important keywords in bold.
- Use tables for comparisons and dry runs.
- Use Mermaid flowcharts or ASCII diagrams wherever appropriate.
- Use properly formatted mathematical expressions.
- Use syntax-highlighted code blocks.
- Maintain a logical learning progression.
- Avoid unnecessary repetition, generic introductions, and filler.
- Do not include video links or timestamps.

## Required Output Structure

1. Topic Overview and Prerequisites
2. Comprehensive Topic-by-Topic Explanation
3. Integrated Flowcharts and Architecture Diagrams
4. Technical Implementation and Internal Working
5. Examples and Step-by-Step Dry Runs
6. Comparisons and Trade-offs
7. Key Terms and Definitions
8. Common Mistakes and Important Nuances
9. Quick Revision Cheat Sheet
10. Active Recall Questions and Answers
11. Final Concept Map

Integrate diagrams, examples, and technical explanations directly into relevant topics rather than unnecessarily duplicating information across sections.

## Final Quality Check

Before completing the notes, verify that:

- Every significant concept from the source has been covered.
- No important technical details have been omitted.
- Complex workflows have suitable diagrams.
- Difficult concepts have understandable explanations.
- Examples include intermediate reasoning.
- Supplementary information is clearly distinguished from source material.
- The notes are sufficient for independent learning and future revision.
- There are no unsupported factual claims.
- No video links or timestamps are included.

There is no fixed word limit. The depth and length of the notes should be determined by the complexity and amount of educational content in the source.

**Prioritize completeness, conceptual clarity, technical depth, and long-term revision value. I want a textbook-quality learning resource, not a video summary.**

## Input

YouTube video or transcript:

[INSERT HERE]

## Playlist and Course Coverage Workflow

When the source is a playlist or a course:

1. Extract the playlist in order and preserve the playlist position, video title, video ID and source status.
2. Create or update a course map before writing individual lesson notes.
3. Mark each lesson as `Notes complete`, `Notes partial`, `Transcript needed`, or `Not yet covered`.
4. Do not mark a lesson complete until the source transcript or another primary source has been checked for every major topic.
5. Use one filename and numbering scheme consistently; if a numbered lesson changes scope, retain the original lesson number and add a title suffix.
6. For videos that are supplementary rather than numbered lessons, record them separately and link the most relevant course module.
7. Before each new note, compare the output against the actual transcript and add a short source-grounding note only when it adds useful traceability.

## Source-Grounded Extraction Rules

- First extract the title, chapters or major transitions, and the transcript.
- Remove duplicate caption lines and timestamps when building a clean working transcript.
- Separate source claims from supplementary explanations.
- Label standard software facts that extend the speaker's explanation as `Supplementary explanation`.
- Do not silently substitute a different SDLC, cloud platform or tool workflow for the one demonstrated in the video.
- If the transcript omits implementation detail, stop at what is evidenced rather than inventing commands or configuration.
- Keep product names, acronyms and the order of concepts exactly where it helps accurate recall.

## Required Quality Additions

Add these when applicable to a technical lesson:

- Prerequisites and prior lessons.
- Source lesson title and course position.
- Definitions before examples.
- A responsibility or role table for people and tools.
- Commands or configuration with purpose and expected result.
- Failure cases and troubleshooting steps.
- A minimum and a recommended hands-on exercise.
- Interview relevance without unsupported claims.
- Explicitly identified coverage gaps and the next lesson that fills them.