# Day 5 · Connect to EC2 and use the AWS command line

DevOps Zero to Hero · Playlist position 7 · Source: English captions for cN4pt5KQ9eA

## What you’ll learn

Start with the Ubuntu virtual machine (VM) from [Day 4](./Day-04-AWS-Azure-Virtual-Machines.md). You’ll sign in to the VM, check a file from two sessions and list cloud storage from your laptop. Windows users can follow the [MobaXterm guide](./supplementary/Supplement-06-Windows-MobaXterm.md) for the sign-in steps.

**Amazon Web Services (AWS)** runs the cloud services. **Elastic Compute Cloud (EC2)** is its service for renting servers. A **terminal** is a window where you type commands. Before you type, ask which computer or service should carry out the command.

## Two different kinds of access

| Question | Sign in to Ubuntu | Manage AWS resources |
|---|---|---|
| What do I want to do? | Create a file inside one server | Ask AWS which servers or storage buckets I have |
| What tool do I use? | Secure Shell (SSH), an encrypted remote login method | AWS Command Line Interface (CLI), a program that sends requests to AWS |
| What proves my identity? | For this direct login, a username and a matching private key | AWS credentials, which tell AWS who is making the request |
| Who checks my access? | The server’s SSH service | AWS checks what the signed-in user or role can do |

~~~text
Laptop → SSH → Ubuntu server → create a file inside the server
Laptop → AWS CLI → AWS service → return a list of cloud resources
~~~

In the first path, the laptop sends commands to the server after you sign in. In the second, the CLI calls an **application programming interface (API)**, a set of rules for sending requests to a service. You can list cloud resources while the Ubuntu machine is off.

## Lab 1 · Connect from a browser

1. Sign in to the AWS console. Select the same region and instance ID you recorded on Day 4. Check that the machine is running.
2. Choose **Connect → EC2 Instance Connect**. This method opens a terminal in the browser. Check that the username is **ubuntu** for the Ubuntu image in this exercise. Choose **Connect**.
3. In the browser terminal, run the two commands below. The instructor uses a file named Abhishek.

~~~bash
touch Abhishek
ls
~~~

**touch** creates an empty file if the name is new. **ls** lists the names in your current folder. Look for **Abhishek** in the list. An empty reply from touch is normal.

**Supplementary check.** Use a new practice folder if you already have a file with that name. Browser access needs the right AWS permissions, network rules and support on the image. A browser session can close while you are away. Reconnect and check your files before repeating the work.

## Lab 2 · Connect from your own terminal

The lesson uses a Mac terminal and discusses Windows tools such as PuTTY and MobaXterm. The following commands assume a Linux or macOS terminal with OpenSSH installed. Run them **on your laptop**. On Windows, use the linked guide to select the key.

The server’s **Internet Protocol (IP) address** tells SSH where to connect. The username tells it which account to use. The **private key** proves that you hold the matching key for that account. In this lesson the key file uses the **Privacy-Enhanced Mail (PEM)** format.

**Sample scenario.** The filenames and address below are practice values, not personal experience. Replace the path and the example address with your own values. The lesson first tries to sign in without naming the key, then fixes a file permission problem.

~~~bash
chmod 600 ~/Downloads/test.pem
ssh -i ~/Downloads/test.pem ubuntu@192.0.2.10
~~~

- **chmod** changes file permissions. The first digit, 6, lets the owner read and write the key. The two zeros deny access to the file’s group and other users. SSH may ignore a key that other people can read.
- **-i** selects the identity file, your private key. The tilde means your local home folder. The part before **@** is the remote user. The part after it is the server address.
- **Supplementary check.** Before accepting a new host key, compare its fingerprint with the trusted value for your instance. The fingerprint helps you recognize the server.

Once the remote prompt appears, try the second file from the lesson.

~~~bash
ls
touch Abhishek2
ls
~~~

The first listing should contain **Abhishek** if you opened the same folder as before. The second should include **Abhishek2** as well. Return to the browser and run **ls** again. Seeing both names helps you check that both sessions reach the same files.

**Supplementary verification and cleanup.** Run **whoami**, **hostname** and **pwd** in both sessions. Compare the username, machine name and current folder. Remove only files you created for this lab. Type **exit** to return to your laptop before starting the AWS commands.

## Lab 3 · Set up the AWS CLI

The instructor installs the CLI for the laptop’s operating system. Use the [AWS installation instructions](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) for your computer. Open a new local terminal and check the installation.

~~~bash
aws --version
~~~

A line beginning with **aws-cli/** tells you the program is available. If the terminal says it cannot find aws, check the installation and reopen the terminal. You have not contacted your AWS account yet.

### How the lesson sets up access

The instructor opens **Security credentials**, creates an access key and uses the following command on the laptop.

~~~bash
aws configure
~~~

| Prompt | Meaning |
|---|---|
| AWS Access Key ID | Identifies the access key |
| AWS Secret Access Key | Secret used to sign requests. Keep it private |
| Default region name | The lesson uses **us-east-1**. Choose the region that contains your lab |
| Default output format | **json** means JavaScript Object Notation, a way to represent data as named fields and values |

The lesson uses a long-lived key. The instructor’s first attempt to list storage fails because the earlier key had been deleted. Entering the current credentials fixes the request. Reinstalling the CLI would leave the old credentials in place.

### Supplementary explanation · Practise with temporary access

If your training account provides AWS Identity and Access Management (IAM) Identity Center, ask the administrator for the sign-in details and permitted role. A **profile** is a named set of settings. **Single sign-on (SSO)** lets you sign in through your organization and get temporary credentials.

~~~bash
aws configure sso --profile course
aws sso login --profile course
aws sts get-caller-identity --profile course
~~~

The first command saves the profile. Follow the prompts and choose the assigned account and role. The second signs you in. The third asks the **Security Token Service (STS)** which identity you are using. Check that the returned account and role match your training account. A successful identity check proves who you are. Each service still checks your permissions.

Use only the access method your lab provides. If you use the default profile from the lesson, omit **--profile course** below. Keep secrets out of code, chat and screenshots. The EC2 .pem file belongs to the SSH login.

[Configure IAM Identity Center for the AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/cli-configure-sso.html)

## Lab 4 · Check the same buckets in two places

**Amazon Simple Storage Service (S3)** stores files as objects. A **bucket** is a container for those objects. In the lesson, the instructor sees three buckets on the website. The goal is to see the same names from the terminal.

~~~bash
aws s3 ls
~~~

The lesson uses the default profile. If you set up the named profile, use **aws s3 ls --profile course** instead. The command lists the buckets your account can list. Compare the names with the console. Your count may be different. An empty list can be correct if your account has no buckets.

### What went wrong with the bucket creation example?

The instructor tries **mb**, short for make bucket, but the command lacks a required argument. The lesson does not show a successful creation. The command needs a destination that starts with **s3://**.

**Supplementary sample scenario.** This is a syntax exercise, not personal experience. If your lab allows creation, replace the example name with an unused name. Standard general-purpose bucket names must be unique across accounts in the same AWS partition, a group of AWS regions. Use the same profile throughout.

~~~bash
aws s3 mb s3://replace-with-your-unique-lab-name --profile course
aws s3 ls --profile course
aws s3 rb s3://replace-with-your-unique-lab-name --profile course
~~~

The first command requests a bucket. Look for **make_bucket** and the name. The second checks that it appears. The last removes the empty practice bucket. Run it only for the bucket you just created. If you see **BucketAlreadyExists**, choose another name. If you see **AccessDenied**, check the role with the administrator. [AWS make-bucket reference](https://docs.aws.amazon.com/cli/latest/reference/s3/mb.html)

## How to create an instance without clicking through the console

The instructor looks up **run-instances** in the EC2 command reference. The lesson leaves the actual launch as homework. The example below shows how to prepare that request.

### Supplementary sample scenario · Check a launch request

This is a practice example, not personal experience. Use a Bash terminal with your course profile. Replace all example values with IDs from the same region. A **subnet** is part of a network where the server gets its address. A **security group** controls network access.

~~~bash
aws ec2 run-instances \
  --image-id ami-EXAMPLE \
  --instance-type REPLACE_WITH_SIZE \
  --key-name REPLACE_WITH_KEY_NAME \
  --security-group-ids sg-EXAMPLE \
  --subnet-id subnet-EXAMPLE \
  --count 1 \
  --profile course \
  --dry-run
~~~

1. Select the **Amazon Machine Image (AMI)** ID for Ubuntu. Choose a compatible size. The backslash joins the next line to the same command.
2. Supply the **key name registered in AWS**. The local file path belongs to the SSH command. Check that the subnet and security group belong to the same network.
3. Keep **--count 1** to request one machine. **--dry-run** checks permission without starting a billable instance.
4. **DryRunOperation** means the permission check passed. **UnauthorizedOperation** means AWS refused the action. A dry run cannot prove the machine will start or that the application will work.
5. For an approved real launch, review costs and remove only the final dry-run option and the preceding line’s trailing backslash. Save the returned instance ID. Confirm the health checks and repeat the login test.

[EC2 run-instances reference](https://docs.aws.amazon.com/cli/latest/reference/ec2/run-instances.html)

### CloudFormation or Boto3?

**AWS CloudFormation** reads a template, a file that describes the resources you want. A **stack** is the group of resources CloudFormation manages together. The lesson calls the file a CloudFormation template (CFT).

1. The instructor finds an EC2 sample in the AWS Labs template examples.
2. Open **CloudFormation → Create stack**. Select an existing template or a sample. You can upload a local file or provide its S3 location.
3. The instructor stops at the template selection stage. Review the resources, permissions and price before submitting any stack.
4. **Supplementary check.** For an approved exercise, check the stack’s **Events** if creation fails. Find the first resource that failed and read the reason. After success, look for **CREATE_COMPLETE** and check the instance ID under **Resources**. Delete the practice stack when finished and check for retained resources.

**Boto3** is a Python library for calling AWS services. It can read the settings saved by the CLI. The lesson points to the Python documentation and leaves coding for later. Choose a CLI command for one quick check, a template for related infrastructure, or Boto3 when a program must make decisions based on the response.

## Troubleshooting and cleanup · Supplementary practice

| Symptom | What it tells you | First action |
|---|---|---|
| SSH times out | The laptop could not complete the connection | Check the current public address and access to port 22 |
| Permission denied (publickey) | The server rejected the login | Check the Ubuntu username and matching key |
| Unprotected private key file | The local client considers the file too easy for others to read | On Linux or macOS, check the permissions with ls -l and apply chmod 600 |
| CLI reports expired credentials | The session has ended | Sign in again with the same profile |
| CLI lists unexpected resources | You may be using a different account or region | Check the caller identity and selected region before making changes |

**Stop** a lab instance if you need it again. Storage charges may continue. After restarting, check its address again. **Terminate** the instance when you are done with its data. The instructor shows stopping first. AWS also allows direct termination. If CloudFormation created the practice resources, clean them up through the stack. Remove any temporary access keys you created for this lab once you no longer need them.

## Quick revision and interviews

**Short answer.** SSH lets me work inside a server. The AWS CLI lets me ask AWS to manage resources.

**Weak answer.** “I have the key, so I have access.”

**Stronger answer.** “If a developer can sign in to Ubuntu but can’t list buckets, I’d check which AWS account and role the CLI uses. The server key only handles the Ubuntu login. I’d renew an expired session or ask for the required permission. I’d compare the bucket names with the console before reporting that access works.”

### Test yourself

1. Why might a browser login work while your laptop times out?
2. What does chmod 600 protect? How would you check the result?
3. Which value goes into --key-name? Which goes after ssh -i?
4. A dry run returns DryRunOperation. Where is the new instance?
5. Which tool would you use to recreate a group of related resources? Where would you look if one fails?

### Answers

1. The two connections can come from different addresses. Check which source the network rule allows.
2. It limits the key file to its owner. The permission text should start with **-rw-------** for a regular file.
3. Use the registered name for launch and the local private key path for login.
4. No instance was created. AWS checked the caller’s permission.
5. CloudFormation can manage the group as a stack. Read its Events and find the first failed resource.

## Concept map

Day 4 server → SSH login → file check inside Ubuntu. Local terminal → AWS credentials → service API → bucket list or instance request → verify result → clean up.

**Next:** [Day 6 · Linux and shell commands](./Day-06-Linux-and-Shell-Scripting.md).
