# Day 4 · How to create virtual machines in AWS and Azure

DevOps Zero to Hero · Playlist position 5 · Source: English captions for NJkMe9cdYEQ

## What you’ll learn

[Day 3](./Day-03-Virtual-Machines.md) explained how several virtual machines (VMs) share one computer. Today you’ll request a VM, check whether it started and decide when to automate the request. You can study the steps without a cloud account. To practise, use an account where you have permission to create and remove resources.

The lesson shows a launch in Amazon Web Services (AWS). It also opens Microsoft Azure and explains where to start. The instructor stops before completing a paid Azure deployment.

## What are you asking the provider for?

When a developer asks for a test server, first find out what must run on it. A Windows application and a Linux application may need different machines. Ask how much memory and processing power the application needs and who will sign in.

| What you choose | What it controls | Lesson example |
|---|---|---|
| Image | The starting copy of the operating system and its software | Ubuntu, a version of Linux |
| Size or instance type | How much processing power and memory the VM gets | A small machine with one virtual processor and 1 GB (gigabyte) of memory |
| Key pair | How the server can check who is signing in | A public key on the VM and a matching private key on your laptop |
| Name | How you recognize the machine in the list | test |

AWS calls a rented virtual server an **Elastic Compute Cloud (EC2) instance**. Azure calls it a **virtual machine**. Both let you request a machine through a website, also called a console or portal.

## Create one Ubuntu instance in AWS

1. Sign in to the AWS console. Choose the **region**, the geographic area where you want the server to run. Write it down so you can find the machine later.
2. Open **EC2 → Instances → Launch instance**. Enter the name **test**. Select Ubuntu. The lesson also shows Amazon Linux, Windows and Red Hat as choices.
3. Choose an instance type. The instructor looks for a size marked as eligible for the free tier. The larger example has two processors and 8 GB of memory.
4. Choose **Create new key pair**. Give it a name you will recognize. The instructor selects **RSA**, a public-key method named after Rivest, Shamir and Adleman, and **Privacy-Enhanced Mail (PEM)**, the file format used here to store the private key.
5. Save the downloaded .pem file privately. Record its filename next to the instance name in your own notes. Keep the key contents out of screenshots and messages.
6. Before launching, review the access and cost checks below. Then choose **Launch instance** once. Return to the instance list and wait for the machine to start.
7. Find the **instance ID**, the identifier AWS assigns to that particular server. Match it to the launch result. Check that the state is **Running** and that the status checks pass. Record the address you will use on Day 5.

### Supplementary explanation · Access, charges and cleanup

A **security group** controls which network connections can reach the instance. For the direct connection in Day 5, allow **Secure Shell (SSH)**, an encrypted way to sign in remotely, from your own Internet Protocol (IP) address on port 22. A port tells the server which service should receive the connection. Browser access can require a separate rule.

Check the price shown for your account before you launch. Free offers have limits. Storage and public addresses can add cost. The lesson’s account offers and sizes may differ from yours.

When you finish the labs, select only the practice instance by ID. Choose **Instance state → Terminate** if you no longer need its data. Confirm the state changes to **Terminated**. Check for disks and addresses you still pay for. Keep a machine for Day 5 only if you accept its running costs.

[Amazon EC2 beginner guide](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EC2_GetStarted.html)

## How does Azure compare?

Open the Azure portal and find **Virtual machines → Create**. The instructor points out that the same basic choices apply. The account in the lesson had already used its free offer.

**Supplementary explanation.** In an Azure practice account, choose a subscription, which determines who pays. Use a separate **resource group**, a named collection of related resources. Choose a region, Ubuntu image, size, administrator username and SSH key. Review the estimated price and network access before you choose **Create**. After deployment, open the VM and check its state. Use the username you chose. When finished, check the group contents and delete the group only if everything in it belongs to this exercise. [Microsoft’s Linux VM quickstart](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/quick-create-portal)

## Why automate a request?

One person can fill out a form for one machine. If a team asks for a hundred machines, a person can easily pick the wrong size or skip a setting. A script gives the team a way to reuse the same choices.

An **application programming interface (API)** is a set of rules that lets one program ask another program to do something. A cloud service defines which details it accepts and what the caller has permission to do.

~~~text
Developer asks for a server
   → Engineer checks the size, image and access needs
   → Console or script sends a request to the EC2 API
      ├─ Invalid details or no permission → AWS returns an error
      └─ Accepted → AWS returns an instance ID → Engineer checks the state
~~~

The engineer first checks the request, then sends it. AWS checks the request format and the caller’s permissions. If AWS accepts it, the engineer uses the ID to check progress. The developer needs the correct address and an approved way to sign in.

Use the API for the service you need. EC2 manages instances. **Amazon Simple Storage Service (S3)** stores files as objects. **Amazon Elastic Block Store (EBS)** provides disks that instances can use.

## Which tool should you choose?

| Tool | What you give it | When it helps |
|---|---|---|
| Web console | Choices on a form | Learn the settings or make a one-time request |
| AWS Command Line Interface (CLI) | A command with options | Repeat a task from a terminal |
| Direct API call | A request that follows the service’s rules | Control exactly what the program sends, with more work to handle errors |
| Boto3 | Python code that calls AWS functions | Use a program to make decisions before it requests a server |
| AWS CloudFormation template (CFT) | A file describing the resources you want | Create related AWS resources together |
| AWS Cloud Development Kit (CDK) | Code that produces CloudFormation templates | Use a familiar programming language to describe AWS resources |
| Terraform | Files describing resources for each provider | Use a common workflow across AWS, Azure and private systems |

The lesson also mentions Azure Resource Manager templates for Azure. Ask where the team runs its software and which features it needs. A provider’s own tool may support a new feature earlier. With Terraform, you can reuse the workflow across providers, but you still have to describe the resources each provider offers.

## Sample scenario · A request seems to have failed

This is supplementary practice, not personal experience. A developer asks for one test machine. You click Launch and the page closes.

1. Check the account and region before clicking again. Look for the name and compare the launch time and instance ID.
2. If the state is **Pending**, wait and check again. Sending another request could create a second billable machine.
3. If AWS reports a permission error, give the account administrator the action that failed and the region. Ask for only the access needed.
4. If the machine is running, send the developer its ID and connection instructions. Ask them to confirm they can sign in. A running machine can still reject a login.

## Quick revision and interview practice

**Short answer.** Provisioning means making a resource available. For a VM, I choose the image, size and access settings, then check that the machine starts.

**Weak answer.** “I’d use Terraform for everything.”

**Stronger answer.** “For one test server, I’d use the console to check the settings. If several teams need the same setup, I’d put those choices in a script or template. I’d test one request first because the wrong size could cost money on every machine. I’d check the instance ID, wait for the health checks and ask the developer to try signing in.”

### Test yourself

1. What does the image decide? What does the size decide?
2. Why can a correctly written request still fail?
3. Why keep the private key after launch? What should you share with the developer?
4. When might a team choose a provider’s own tool over Terraform?

### Answers

1. The image supplies the starting software. The size sets the computing resources.
2. The caller may lack permission to create a machine.
3. Your SSH program uses the key to prove your identity. Share the server details and arrange separate approved access for the developer.
4. The team may need a new service feature that its current Terraform provider cannot use yet.

## Concept map

Developer’s request → choose image, size and access → send request → check instance ID and health → verify login → remove unused resources.

**Next:** [Windows connection guide](./supplementary/Supplement-06-Windows-MobaXterm.md) or [Day 5](./Day-05-EC2-and-AWS-CLI.md).
