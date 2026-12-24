# Day 3 · Virtual machines, part 1

> **Source** · DevOps Zero to Hero · Playlist position 4. English auto-captions checked. Practice and interview examples are supplementary.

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

## Sample scenario · Supplementary dry run · Can another VM fit?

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

The lesson gives a host with 100 gigabytes (GB) of memory and 100 processor cores. The application uses 4 GB and four central processing unit (CPU) cores. In this simplified allocation, 96 GB and 96 cores remain available. These numbers illustrate spare capacity. Actual processor activity would require measurement.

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

## Source · Requesting a machine from a cloud provider

The instructor compares wasted server capacity to a large property occupied by one family. Separate homes let more families use the land independently. On a server, the hypervisor creates logical boundaries while the hardware stays intact.

1. A user in Hyderabad selects the Mumbai region in Amazon Web Services (AWS). A region identifies the geographic area where the provider will run the workload.
2. The user requests an Elastic Compute Cloud (EC2) instance, the AWS term here for a rented virtual server. The request can come through the web console or a script.
3. In the lesson's simplified model, the provider finds a host with capacity in that region. Its virtualization layer creates the requested guest.
4. The user receives connection information such as an Internet Protocol (IP) address. The provider owns the physical machine. The customer pays for access to the provisioned resources.

The engineering task becomes repeatable when several teams request similar machines. A script can submit those requests consistently. This lesson explains the request flow. The following lesson covers creation.

## Quick revision

Physical hardware supplies capacity. The hypervisor manages access. Each VM presents virtual hardware to its guest operating system. Applications run inside the guest. The main benefits are isolation and better use of existing resources.

## Supplementary explanation · Independent practice

**Sample scenario** · Fictional exercise, not personal experience. Use a private worksheet with dummy data. Keep the original for comparison and discard the working copy to undo changes.

### Exercise · Diagnose a placement failure

1. Draw two columns for memory and processor cores. Start each at 100 and deduct four from each for the first guest. Assume fixed reservations and ignore host overhead.
2. A second request needs 8 GB and 98 cores. Memory would leave 88 GB, but the processor request exceeds the remaining 96 cores by two. Reject the request and keep both balances at 96.
3. Try 8 GB and eight cores instead. Both balances become 88. Undo that reservation and verify both return to 96. Check both columns before committing any change.
4. If an instance already exists, inspect its state and region before diagnosing access. Keep credentials private. An address identifies the destination and the caller still needs permission to connect.

**Weak answer** — “A virtual machine is a smaller server.”

**One-minute answer** — “One small application can leave most of a physical server unused. A hypervisor lets independent guests share the host. In the lesson, a workload needs four of a hundred cores and four of a hundred gigabytes. I would check both remaining resources before placing another guest. Sharing improves utilization, but a request can still exceed one resource. The revised request fits and leaves 88 cores and 88 GB in the exercise.”

### Active recall

1. What does the guest see? Who supplies the real capacity?
2. Why can a machine request fail despite spare memory?
3. How would you distinguish failed creation from failed access?

### Answers

1. A guest sees virtual hardware. The physical host supplies resources through the hypervisor.
2. The requested processor count can exceed available capacity.
3. Check the provider's instance record in the requested region. A running guest shifts the investigation toward connection details and permissions.

## Final concept map

Underused hardware → virtualization through a hypervisor → isolated guests → independently configured application environments.
