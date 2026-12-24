# Day 3 · Virtual machines, part 1

## Overview and prerequisites

An application needs somewhere to run. A physical server supplies processing power, memory and storage. A **virtual machine (VM)** gives a team a computer of its own from a share of those resources. Start with the idea that an operating system manages the hardware available to its programs.

## Why divide a server?

Imagine several teams asking for machines. Buying a physical server for each team leaves capacity idle whenever a team uses only a fraction of its machine. Putting everyone in the same operating system creates a different problem. One team's configuration changes can affect another team's application.

Virtualization lets several independent operating systems run on one physical host. Each team sees a machine with its own assigned resources and can manage its software separately. The organization can use spare capacity while keeping the environments separate.

## Architecture and internal working

~~~text
Team A → Application A → Guest operating system A → VM A ─┐
                                                           ├→ Hypervisor → Physical host
Team B → Application B → Guest operating system B → VM B ─┘
~~~

1. Each application asks its guest operating system for resources, just as it would on a dedicated computer.
2. The guest sees virtual processors, memory and disks. It manages the programs inside its VM.
3. The **hypervisor** manages access to the underlying hardware. It schedules work on physical processors and maintains boundaries between guests.
4. The host supplies the actual computing capacity. Both environments ultimately depend on that machine.

### From a server request to a usable VM

A team specifies the size and operating system it needs. The infrastructure provider finds capacity, creates the VM and starts the guest operating system. The team can then configure its application. Cloud services expose this process on demand. Amazon Elastic Compute Cloud (EC2) is an example of a service that offers virtual servers.

## Supplementary dry run · Can another VM fit?

Assume a host has 32 GiB of usable memory after system overhead. A gibibyte (GiB) is a unit of memory. In this exercise each reservation consumes its full stated amount.

| Request | Reserved after decision | Remaining | Reason |
|---|---:|---:|---|
| Start | 0 GiB | 32 GiB | No guests yet |
| Development requests 8 GiB | 8 GiB | 24 GiB | 32 − 8 = 24 |
| Testing requests 16 GiB | 24 GiB | 8 GiB | 24 − 16 = 8 |
| Another team requests 12 GiB | 24 GiB | 8 GiB | Request exceeds available memory by 4 GiB |

The last request needs another host or a smaller allocation. In this simplified model, free memory equals usable memory minus all accepted reservations. A real placement decision also considers processor, storage and other requirements.

## Physical and virtual machines compared

| Question | Dedicated physical server | Virtual machine |
|---|---|---|
| What does the team receive? | A hardware system | A guest computer backed by a host |
| How does the team expand? | Acquire or assign hardware | Create another guest if capacity permits |
| Where can capacity sit idle? | Inside a server assigned to one team | Across the shared host if guests are oversized |
| What is shared? | Applications may share one operating system | Guests share physical resources through the hypervisor |

## Source scenario and hypervisor tools

The source uses a server that can provide 4 GiB of memory and 4 processor units, while a single application requires that same 4 GiB/4 CPU capacity. If all capacity is assigned to that application on a single physical server, the remaining placement and growth options are limited.

Installing a hypervisor turns a physical server into a pool of logical virtual machines. The division is **logical, not a physical break of the server**. Examples named in the source include VMware and Oracle VirtualBox.

```text
Physical server
├── Hypervisor
│   ├── Virtual machine 1 → guest operating system + application
│   └── Virtual machine 2 → guest operating system + application
└── Other logical virtual machines
```

On a cloud platform, the user requests a virtual machine through a console or API. The cloud provider chooses suitable physical capacity and instructs a hypervisor to create the VM. The provider then supplies access details such as an IP address. The customer manages the guest environment, but does not normally control which physical rack or server hosts it.

## Glossary and common mistakes

- **Host** means the physical machine providing resources. **Guest** means the system running inside the virtual environment.
- **Isolation** allows separate operating systems and configurations. **Utilization** describes how much available capacity workloads actually use.
- **Supplementary nuance.** Reserved memory and active memory use are different measurements. A guest assigned 8 GiB may currently use far less.
- **Supplementary pitfall.** Separate guests can still lose service together if their common host fails. Check physical placement when reasoning about availability.

## Quick revision

Physical hardware supplies capacity. The hypervisor manages access. Each VM presents virtual hardware to its guest operating system. Applications run inside the guest. The main benefits are isolation and better use of existing resources.

## Active recall · Supplementary practice

1. **Why give two teams separate guests?** Each can manage its operating system and dependencies independently.
2. **Who allocates processor time among VMs?** The hypervisor schedules guest work on the host.
3. **Why did the final request fail?** Only 8 GiB remained and the team requested 12 GiB.
4. **How does this connect to DevOps?** Teams can provision an environment from available capacity without waiting for a new physical machine.

## Final concept map

Underused hardware → virtualization through a hypervisor → isolated guests → independently configured application environments.
