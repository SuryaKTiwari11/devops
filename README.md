# DevOps Learning Notes

Detailed, practical notes for learning DevOps, applying it at work, and explaining it in interviews. The goal is to understand the work well enough to do it without relying on an AI assistant.

The notes follow the [DevOps Zero to Hero playlist](https://www.youtube.com/playlist?list=PLdpzxOOAlwvIKMhk8WhzN1pYoJ1YU8Csa). The [course map](./DEVOPS-COURSE-MAP.md) tracks playlist positions, notes and progress.

## Repository layout

- [`notes/devops/`](./notes/devops/) — lesson notes
- [`notes/devops/supplementary/`](./notes/devops/supplementary/) — supplementary lesson notes
- [`scripts/`](./scripts/) — practical scripts
- [`notetakeskill.md`](./notetakeskill.md) — note-writing guide

## Lessons

| Lesson | Topic |
|---|---|
| [Day 1](./notes/devops/Day-01-DevOps.md) | DevOps fundamentals |
| [Day 2](./notes/devops/Day-02-SDLC.md) | Software development lifecycle (SDLC) |
| [Day 3](./notes/devops/Day-03-Virtual-Machines.md) | Virtual machines |
| [Day 4](./notes/devops/Day-04-AWS-Azure-Virtual-Machines.md) | Create virtual machines in AWS and Azure |
| [Day 5](./notes/devops/Day-05-EC2-and-AWS-CLI.md) | EC2, SSH and AWS CLI |
| [Day 6](./notes/devops/Day-06-Linux-and-Shell-Scripting.md) | Linux and shell basics |
| [Day 7](./notes/devops/Day-07-AWS-Resource-Tracking-with-Bash.md) | AWS resource inventory with Bash |

The [Windows MobaXterm guide](./notes/devops/supplementary/Supplement-06-Windows-MobaXterm.md) is supplementary; its playlist position is not a lesson number.

## How to study

1. Explain each concept in your own words.
2. Run the examples in a safe practice environment.
3. Try the recall and interview questions before reading the answers.
4. Practise describing the problem, approach, trade-offs, verification and result.
5. Revisit anything you cannot explain or do independently.

Examples distinguish source material from supplementary explanations. Check account, region, permissions and cost before running cloud commands.

## Practical script

The [AWS resource tracker](./scripts/aws_resource_tracker.sh) lists selected AWS resources and saves a local report. Read its lesson before running it.
