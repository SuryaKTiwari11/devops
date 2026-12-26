# Day 7 · Track AWS resources with a Bash script

**Playlist position:** 12. Positions 9–11 are separate Linux and shell-scripting lessons.

> **Source:** DevOps Zero to Hero, “Live AWS Project using Shell Scripting for DevOps.” The lesson's English captions were checked. The working script and safety improvements are supplementary.

## What you’ll learn

You will use the AWS Command Line Interface (CLI) from a Bash script to create a readable inventory of AWS resources. You will check S3 buckets, EC2 instances, Lambda functions and IAM users, save the output to a report, and understand how a cron job can run the script on a schedule.

The original file was named `aws_configure.sh`, but it does not configure AWS. It reports resources. The improved script has the clearer name [`aws_resource_tracker.sh`](../../scripts/aws_resource_tracker.sh).

## Why teams make a resource report

Cloud providers charge for some resources while they exist, even if nobody is using them. For example, a team might leave an EC2 instance or an unattached disk behind after a test.

The lesson's script gathers information that can help a team review its cloud resources. In a real organization, that information may feed a dashboard rather than be emailed to a manager.

**Important:** This script creates an **inventory**, not a cost report. It does not measure actual usage, identify every unused resource, or calculate a bill. Use AWS billing and cost tools for cost analysis.

## How the report works

```text
AWS CLI credentials and selected region
                 ↓
        Verify AWS identity
                 ↓
 List S3, EC2, Lambda, and IAM data
                 ↓
        Format selected fields
                 ↓
 Save a private, timestamped report
```

The script makes read-only list and describe requests. It does not create, change, or delete AWS resources. If a request fails, the script exits and prints the AWS error rather than producing a report that looks complete.

## Before you run it

You need:

- Bash, such as Ubuntu in WSL or a Linux server.
- AWS CLI version 2. If it is not installed, follow [Day 5's AWS CLI setup](./Day-05-EC2-and-AWS-CLI.md).
- `jq`, a command-line tool for reading JSON.
- An AWS profile with permission to read the four resource lists.
- A region for the EC2 and Lambda requests.

On Ubuntu, if your administrator allows package installation, install `jq` and verify it:

```bash
sudo apt update
sudo apt install jq
jq --version
```

The commands below use `devops-lab` as a sample profile name. Use a profile and AWS account you are authorized to access.

### Set up AWS access safely

The course demonstrates `aws configure`, which asks for an access key ID, secret access key, default region and output format. Those credentials are saved on the local computer. Never paste a secret key into a script, note, Git repository or chat.

For an organization that uses AWS IAM Identity Center, use a named SSO profile instead:

```bash
aws configure sso --profile devops-lab
aws sso login --profile devops-lab
```

Follow the prompts from your administrator. For a training account that specifically provides access keys, you can use `aws configure --profile devops-lab`; do not use a key you do not own or have permission to use.

Check which identity the CLI will use before collecting any data:

```bash
aws sts get-caller-identity --profile devops-lab
aws configure get region --profile devops-lab
```

Check that the account and role are the expected ones. If the profile has no region, choose the region that contains the resources you want to review.

**Supplementary security note:** For an automatically scheduled script on an AWS server, use an approved instance role or workload identity rather than saving a long-lived user key on the server. SSO sessions expire and are not a reliable unattended cron credential.

## Read the script before running it

From the repository root, inspect the script:

```bash
sed -n '1,220p' scripts/aws_resource_tracker.sh
```

The script sets `-euo pipefail`:

| Option | What it does |
|---|---|
| `-e` | Stops when a command fails in this script's normal command flow |
| `-u` | Reports use of an unset variable instead of treating it as empty |
| `pipefail` | Makes a pipeline fail if an earlier command in it fails |

This matters for the EC2 request piped into `jq`. Without `pipefail`, `jq` might exit successfully even if AWS failed to return the JSON.

The script also uses `umask 077`. That makes the report readable only by its owner on normal Linux filesystems. AWS resource names and account details are still sensitive operational information, so keep the report private.

### Trace mode is not error handling

- `set -x` prints commands as Bash runs them. This is useful for debugging but can expose sensitive command arguments in logs.
- `set +x` turns command tracing off.
- `set -e` is about command failures; it does not print each command.

Do not use `chmod 777`. It gives every local user permission to change or run the file. To make the script executable for its owner, use `chmod u+x`.

## Practical lab · Generate your first report

Run this only after checking that the selected identity is the right one:

```bash
export AWS_PROFILE=devops-lab
export AWS_REGION=us-east-1
chmod u+x scripts/aws_resource_tracker.sh
./scripts/aws_resource_tracker.sh
```

Replace `us-east-1` with your lab region. The script uses `AWS_PROFILE` and `AWS_REGION`, creates a `reports/` folder if needed, and prints the path of the generated report.

Read the newest report:

```bash
ls -lt reports/
cat reports/aws-resource-report-*.txt
```

If you have multiple reports, open the exact filename printed by the script rather than relying on the wildcard.

### What each AWS request does

| Report section | AWS CLI request | Information shown |
|---|---|---|
| Identity | `sts get-caller-identity` | Account and role or user ARN |
| S3 | `s3 ls` | Bucket names and creation dates |
| EC2 | `ec2 describe-instances` | Instance ID, state, size and launch time |
| Lambda | `lambda list-functions` | Function name, runtime and last-modified time |
| IAM | `iam list-users` | IAM usernames and creation dates |

The `--profile` option selects credentials. The script supplies a region to AWS CLI requests so they use the configured endpoint consistently. EC2 and Lambda resources are regional. The IAM user list is account-level; selecting a region does not filter it to that region.

### How `jq` selects EC2 fields

AWS returns EC2 data as nested JSON. A response contains a list of `Reservations`, and each reservation contains a list of `Instances`. The script selects the fields it needs:

```bash
aws ec2 describe-instances --profile "$AWS_PROFILE" --region "$AWS_REGION" --output json |
  jq -r '
    [.Reservations[]?.Instances[]?] as $instances
    | if ($instances | length) == 0 then
        "No EC2 instances found."
      else
        $instances[]
        | "Instance ID: \(.InstanceId)\n  State: \(.State.Name)\n  Type: \(.InstanceType)\n  Launch time: \(.LaunchTime)\n"
      end
  '
```

JSON field names are case-sensitive. The AWS response uses `Reservations`, `Instances` and `InstanceId`, not lowercase `reservations` or `instanceid`. `[]?` safely handles a missing or empty list. `jq -r` prints readable text instead of JSON-quoted strings.

The AWS CLI can also filter many results itself with `--query` (JMESPath), as shown in earlier notes. Use `jq` when you want to transform JSON after receiving it; use `--query` when a service response can be reduced directly by the CLI.

## Understand common results and failures

| Result | Meaning | What to check |
|---|---|---|
| “No EC2 instances found” | The selected account and region returned no instances | Confirm account and region; an empty inventory can be correct |
| `Unable to locate credentials` | The CLI cannot find credentials for the selected profile | Sign in with SSO or configure the authorized profile |
| `ExpiredToken` | The temporary session expired | Log in again with the same SSO profile |
| `AccessDenied` | The identity is known but lacks a required read permission | Ask the account administrator for the minimum required access |
| AWS returns EC2 data but not the expected machines | The request may be using the wrong region | Check the region used by the console and the script |
| `jq: command not found` | `jq` is missing | Install it using your Linux distribution's package manager, if permitted |
| A section is missing or the report was not saved | One of the required commands failed | Read the error printed in the terminal; the script removes its incomplete temporary report |

The resource list requests need `s3:ListAllMyBuckets`, `ec2:DescribeInstances`, `lambda:ListFunctions`, and `iam:ListUsers`. An administrator should grant only the access needed for your role. The STS identity check normally does not need a separate allow permission. `iam list-users` lists IAM users; it does not list people who sign in through IAM Identity Center.

## Schedule the report with cron

A **cron job** asks a Linux scheduler to run a command at a chosen time. The lesson uses a daily report as the example. First run the script by hand and confirm the output. Scheduling a broken script only makes it fail repeatedly.

If the machine is expected to be available, open the user's crontab:

```bash
crontab -e
```

Example: run at 6:00 PM each day using a server role or another approved non-interactive identity:

```cron
0 18 * * * AWS_PROFILE=devops-lab AWS_REGION=us-east-1 /absolute/path/to/repository/scripts/aws_resource_tracker.sh >> /absolute/path/to/repository/reports/cron.log 2>&1
```

Replace the example paths and region. Cron has a smaller environment than an interactive terminal, so use absolute paths. `0 18 * * *` means minute 0, hour 18, every day of the month, every month, every day of the week. The time is the machine's local time.

Check the schedule with `crontab -l`. Check both the timestamped report and `cron.log` after the scheduled time. A laptop that is asleep, a stopped WSL instance or an expired SSO session can prevent the report from running. Use a managed scheduler and an approved workload identity when the report is operationally important.

Do not put access keys in the crontab. It is also possible for cron to run with a different profile or region than your terminal, so verify the report's identity and region.

## Concepts and trade-offs

| Approach | Good for | Limitation |
|---|---|---|
| Bash + AWS CLI | A small scheduled inventory on a Linux machine | Needs CLI credentials, dependencies and a running host |
| Python with Boto3 | More complex rules, formats or integrations | Requires Python code and package maintenance |
| Lambda or a managed reporting service | A centrally operated scheduled workflow | Needs deployment, permissions and monitoring |
| AWS billing and cost tools | Actual charges and cost trends | Not a substitute for a resource inventory |

The source presents Bash as one valid way to automate the task, not the only or best tool for every organization.

## Interview practice

**Weak answer:** “I made a script to check AWS.”

**Stronger answer:** “I wrote a Bash script that uses the AWS CLI to inventory S3 buckets, EC2 instances, Lambda functions and IAM users. It selects the account profile and region explicitly, formats EC2 JSON with `jq`, and saves a private timestamped report. The script is read-only, so it helps review resources but does not prove actual cost or usage. For unattended runs, I would use an approved role and monitor the scheduled job.”

Be ready for these follow-up questions:

1. How do you make sure the report is for the correct AWS account?
2. What is the difference between an inventory and a cost report?
3. Why use `pipefail` with `jq`?
4. Why should a cron job use an instance role instead of a long-lived key?
5. What would you check if EC2 output is empty?

## Test yourself

1. What are the four resource categories in this report?
2. Which part of the command selects the AWS identity? Which part selects the EC2 region?
3. What does `set -x` do, and why should it not be confused with `set -e`?
4. Why does the script use `umask 077`?
5. If a bucket list succeeds but `iam list-users` returns `AccessDenied`, should the report be presented as complete?
6. What must be true for a cron job to run successfully?

### Answers

1. S3 buckets, EC2 instances, Lambda functions and IAM users.
2. `--profile` selects the AWS CLI profile. `--region` selects the region for EC2.
3. `set -x` prints commands; `set -e` stops on unhandled command failures in normal flow.
4. The report contains account and resource information, so the default file permissions should restrict access to its owner.
5. No. The script stops and removes its partial report so the failure is visible.
6. The host must be running, the script and dependencies must be available, cron must have the correct profile and region, and its credentials must be valid.

## Concept map

Authorized AWS identity + selected region → AWS CLI read requests → JSON response → `jq` selects useful fields → private report file → cron runs the checked script → engineer reviews inventory and investigates waste.
