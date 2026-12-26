#!/usr/bin/env bash
# Author: Surya Kant Tiwari
# Date: 2026-12-26
# Version: 1.1
# Purpose: Create a local inventory of selected AWS resources.
# Resources: S3 buckets, EC2 instances, Lambda functions, and IAM users.
# This script only reads AWS information. It does not create or change resources.
# Run from the repository root: ./scripts/aws_resource_tracker.sh
# Before running: sign in to the intended AWS profile and check its account.

# Stop when a command fails during normal execution, catch unset variables, and
# fail if any command in a pipeline fails. This helps avoid partial reports.
set -euo pipefail

# Make report files private to the current user on Linux.
umask 077

# Find the folder containing this script.
# BASH_SOURCE[0] is this script's filename; dirname removes the filename.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# The script is inside scripts/, so its parent folder is the repository root.
# This works even if you run the script from another folder.
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"

# AWS_PROFILE selects which saved AWS login to use.
# If none was selected, use the standard "default" profile.
PROFILE="${AWS_PROFILE:-default}"

# Prefer a region given when running the script. If absent, check
# AWS_DEFAULT_REGION. If both are empty, read the region from the profile below.
REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-}}"

# REPORT_DIR can override where reports are saved. Otherwise use repo/reports.
REPORT_DIR="${REPORT_DIR:-${REPO_ROOT}/reports}"

# Check that the required programs are installed and available in PATH.
# aws sends requests to AWS; jq reads the JSON returned by AWS.
for dependency in aws jq; do
    if ! command -v "$dependency" >/dev/null 2>&1; then
        # >&2 prints the error to the terminal's error output.
        printf 'Required command not found: %s\n' "$dependency" >&2
        # Exit code 127 means a required command could not be found.
        exit 127
    fi
done

# If no region was supplied in the environment, get it from the AWS profile.
if [[ -z "$REGION" ]]; then
    REGION="$(aws configure get region --profile "$PROFILE")"
fi

# EC2 and Lambda resources are tied to a region, so require one before querying.
if [[ -z "$REGION" ]]; then
    printf 'No AWS region configured. Set AWS_REGION or configure the "%s" profile.\n' "$PROFILE" >&2
    exit 2
fi

# Create the report folder if it does not already exist.
mkdir -p -- "$REPORT_DIR"

# Add the UTC time and this script's process ID to make the filename unique.
timestamp="$(date -u '+%Y%m%dT%H%M%SZ')"
report_file="${REPORT_DIR}/aws-resource-report-${timestamp}-$$.txt"

# Write to a temporary file first. If a command fails, remove this incomplete
# file instead of leaving a report that looks complete.
temporary_report="$(mktemp "${REPORT_DIR}/.aws-resource-report.XXXXXX")"
trap 'rm -f -- "$temporary_report"' EXIT

# Everything printed inside these braces is written to the temporary report.
# AWS error messages still go to the terminal, so failures remain visible.
{
    # printf writes the report title and the settings used for this run.
    printf 'AWS resource inventory\n'
    printf 'Generated (UTC): %s\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
    printf 'Profile: %s\nRegion: %s\n' "$PROFILE" "$REGION"

    # Ask AWS to confirm which account and user/role this profile represents.
    printf '\n=== AWS identity ===\n'
    aws sts get-caller-identity \
        --profile "$PROFILE" \
        --region "$REGION" \
        --query '{Account:Account, Arn:Arn}' \
        --output json

    # List the S3 buckets visible to this AWS profile.
    printf '\n=== S3 buckets ===\n'
    s3_buckets="$(aws s3 ls --profile "$PROFILE" --region "$REGION")"
    # AWS prints no lines when there are no buckets, so show a clear message.
    printf '%s\n' "${s3_buckets:-No S3 buckets found.}"

    # Ask AWS for EC2 details as JSON, then send that JSON to jq.
    # The AWS response nests Instances inside Reservations.
    printf '\n=== EC2 instances ===\n'
    aws ec2 describe-instances \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        # jq reads AWS's JSON. []? walks through lists safely when they are empty.
        # "as $instances" saves the instance list; the filter prints selected fields.
        jq -r '
            [.Reservations[]?.Instances[]?] as $instances
            | if ($instances | length) == 0 then
                "No EC2 instances found."
              else
                $instances[]
                | "Instance ID: \(.InstanceId)\n  State: \(.State.Name)\n  Type: \(.InstanceType)\n  Launch time: \(.LaunchTime)\n"
              end
        '

    # List Lambda functions in the selected region and show useful fields.
    printf '\n=== Lambda functions ===\n'
    aws lambda list-functions \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        # .Functions[] visits each function. // supplies a fallback if Runtime is null.
        jq -r '
            if (.Functions | length) == 0 then
                "No Lambda functions found."
            else
                .Functions[]
                | "Function: \(.FunctionName)\n  Runtime: \(.Runtime // "container image")\n  Last modified: \(.LastModified)\n"
            end
        '

    # List IAM users. IAM users belong to the account, not a single region.
    printf '\n=== IAM users ===\n'
    aws iam list-users \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        # .Users[] visits each IAM user and prints only the selected fields.
        jq -r '
            if (.Users | length) == 0 then
                "No IAM users found."
            else
                .Users[]
                | "User: \(.UserName)\n  Created: \(.CreateDate)\n"
            end
        '
} > "$temporary_report"

# Rename the complete temporary report to its final name.
# This runs only if every AWS request and JSON formatting step succeeded.
mv -- "$temporary_report" "$report_file"

# Tell the user where to open the finished report.
printf 'Report saved to: %s\n' "$report_file"
