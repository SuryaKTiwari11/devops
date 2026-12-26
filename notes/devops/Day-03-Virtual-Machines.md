# Day 3 · Virtual machines, part 1

> **Source** · DevOps Zero to Hero · Playlist position 4. English auto-captions checked. Practice and interview examples are supplementary.

## What you’ll learn

A **physical server** is a real computer. Its processor runs instructions, its memory holds data while programs run, and its storage keeps files. A **virtual machine (VM)** is a computer created by software. It uses part of a physical server’s resources and runs its own operating system.

## Why share a server?

In the lesson, a company buys servers for several teams. One application needs just four cores of the central processing unit (CPU) and four gigabytes (GB) of memory. A core is a part of the processor that can run instructions.

| Resource | What the server has | What the application needs | What remains in this example |
|---|---:|---:|---:|
| Memory | 100 GB | 4 GB | 100 − 4 = 96 GB |
| Processor cores | 100 | 4 | 100 − 4 = 96 |

If the team keeps the entire server for this application, other teams cannot use the spare capacity. If everyone installs software in the same operating system, one team’s changes may break another team’s application.

**Virtualization** lets teams share the hardware while keeping their operating systems separate. The instructor compares this to building separate homes on one large piece of land. Each family has its own space.

## How can two teams use one machine?

The physical server is the **host**. Each VM runs its own **guest operating system**, the software that manages programs inside the VM. A **hypervisor** is the software that controls how the VMs share the host.

~~~text
Team A → VM A (application + guest operating system) ─┐
                                                     ├→ Hypervisor → Physical server
Team B → VM B (application + guest operating system) ─┘
~~~

1. An application asks its guest operating system for memory or time on a processor.
2. The guest sees virtual processors, memory and disks. It uses these to run its programs.
3. The hypervisor decides when each VM can use a physical processor. It also keeps each VM’s memory separate.
4. The physical server does the work. Both VMs depend on that server.

The lesson mentions VMware and Oracle VirtualBox. You can install VirtualBox on a laptop to practise creating a VM.

## How does a cloud provider create a VM?

In the lesson, a user in Hyderabad wants to rent a server in Mumbai.

1. The user opens the Amazon Web Services (AWS) website and selects Mumbai. A **region** is the geographic area where the provider runs the requested machine.
2. The user chooses the size and operating system for an Amazon Elastic Compute Cloud (EC2) **instance**. In this example, an instance is a rented VM.
3. In the lesson’s simplified model, AWS finds a physical server in Mumbai with enough resources. The hypervisor creates the VM and starts its operating system.
4. AWS provides connection details, such as an Internet Protocol (IP) address. The address tells the user where to connect. The user still needs permission to sign in.

AWS owns the hardware. The customer pays to use the VM. A DevOps engineer can send the same request through a script when several teams need similar machines. Day 4 covers the steps for creating one.

## Supplementary explanation · How to read the numbers

The first example assumes each team sets aside a fixed amount of memory and a fixed number of cores. We ignore the resources the hypervisor itself needs. A VM can have four cores assigned to it while its programs are idle. To find out how busy the cores are, check their actual use.

## Sample scenario · Can another VM fit?

Assume a host has 32 GiB of usable memory after system overhead. A gibibyte (GiB) is a unit of memory. In this exercise each reservation consumes its full stated amount.

| Request | Reserved after decision | Remaining | Reason |
|---|---:|---:|---|
| Start | 0 GiB | 32 GiB | No guests yet |
| Development requests 8 GiB | 8 GiB | 24 GiB | 32 − 8 = 24 |
| Testing requests 16 GiB | 24 GiB | 8 GiB | 24 − 16 = 8 |
| Another team requests 12 GiB | 24 GiB | 8 GiB | Request exceeds available memory by 4 GiB |

The last request needs another host or a smaller allocation. In this simplified model, free memory equals usable memory minus all accepted reservations. A real placement decision also considers processor, storage and other requirements.

## Dedicated server or virtual machine?

| Question | Dedicated server | Virtual machine |
|---|---|---|
| What does the team control? | The entire physical computer | Its own operating system and applications |
| What if another team needs a separate machine? | The company must find or buy another server | The administrator can create a VM if the host has enough resources |
| What can go wrong? | A small application may leave most of the server idle | Several VMs can stop together if their host fails |

## Glossary and common mistakes

- **Isolation** means teams can change their own operating systems separately. Two isolated VMs can still depend on the same physical server.
- **Utilization** means how much of a resource a program actually uses. A team might reserve 8 GiB of memory and use only 3 GiB right now. The reserved amount tells you what the team has set aside.
- **Supplementary troubleshooting.** If two services must survive a single hardware failure, check whether their VMs run on different physical servers.

## Quick revision

The host provides the hardware. The hypervisor shares it among VMs. Each VM runs its own operating system. Check both memory and processor needs before adding a VM.

## Practice and interview questions

**Sample scenario** — This is a practice exercise, not personal experience. Work on a copy of the example so you can start again.

### Exercise · Diagnose a placement failure

Start with the lesson’s server after the first VM. It has 96 GB and 96 cores left. Use the same fixed limits as before. Try each request on paper.

| Step | Memory left | Cores left | Decision |
|---|---:|---:|---|
| Request 8 GB and 98 cores | 96 GB | 96 | Reject it. The request needs two more cores than the host has free |
| Request 8 GB and 8 cores instead | 96 − 8 = 88 GB | 96 − 8 = 88 | Accept it. Both requirements fit |
| Cancel the second reservation | 88 + 8 = 96 GB | 88 + 8 = 96 | Both numbers return to the starting values |

The first request failed, so the team reserved nothing. That is why the second calculation starts at 96. Ask the developer whether eight cores will meet the application’s needs before choosing the smaller size. If the application really needs 98 cores, look for a different host.

### What if the team cannot connect?

1. Check the selected region. A VM in Mumbai may be missing from a list for another region.
2. Look for the instance and check its state. If creation failed, read the error before trying again.
3. If the VM is running, check the address, network access and sign-in permissions. Keep passwords and private keys out of support tickets.

**Weak answer** — “A VM is a small server.”

**Stronger answer** — “One application needs only four cores, so giving it a whole 100-core server leaves most of the processor capacity unused. A hypervisor lets several VMs share the machine. I’d check both memory and cores before adding another VM. The request for 98 cores fails because only 96 are free. If the team can use eight cores and 8 GB instead, the host has 88 cores and 88 GB left.”

### Test yourself

1. What does the guest see? Who supplies the real capacity?
2. Why can a machine request fail despite spare memory?
3. How would you distinguish failed creation from failed access?

### Answers

1. A guest sees virtual hardware. The physical host supplies resources through the hypervisor.
2. The requested processor count can exceed available capacity.
3. Look for the VM in the region you chose. If it is running, check the address and your permission to connect.

## Concept map

One physical server → hypervisor shares hardware → each VM runs its own operating system → teams manage their applications separately.
