#!/usr/bin/env bash
set -euo pipefail
umask 077

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd -- "${SCRIPT_DIR}/.." && pwd)"
PROFILE="${AWS_PROFILE:-default}"
REGION="${AWS_REGION:-${AWS_DEFAULT_REGION:-}}"
REPORT_DIR="${REPORT_DIR:-${REPO_ROOT}/reports}"

for dependency in aws jq; do
    if ! command -v "$dependency" >/dev/null 2>&1; then
        printf 'Required command not found: %s\n' "$dependency" >&2
        exit 127
    fi
done

if [[ -z "$REGION" ]]; then
    REGION="$(aws configure get region --profile "$PROFILE")"
fi

if [[ -z "$REGION" ]]; then
    printf 'No AWS region configured. Set AWS_REGION or configure the "%s" profile.\n' "$PROFILE" >&2
    exit 2
fi

mkdir -p -- "$REPORT_DIR"
timestamp="$(date -u '+%Y%m%dT%H%M%SZ')"
report_file="${REPORT_DIR}/aws-resource-report-${timestamp}-$$.txt"
temporary_report="$(mktemp "${REPORT_DIR}/.aws-resource-report.XXXXXX")"
trap 'rm -f -- "$temporary_report"' EXIT

{
    printf 'AWS resource inventory\n'
    printf 'Generated (UTC): %s\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
    printf 'Profile: %s\nRegion: %s\n' "$PROFILE" "$REGION"

    printf '\n=== AWS identity ===\n'
    aws sts get-caller-identity \
        --profile "$PROFILE" \
        --region "$REGION" \
        --query '{Account:Account, Arn:Arn}' \
        --output json

    printf '\n=== S3 buckets ===\n'
    s3_buckets="$(aws s3 ls --profile "$PROFILE" --region "$REGION")"
    printf '%s\n' "${s3_buckets:-No S3 buckets found.}"

    printf '\n=== EC2 instances ===\n'
    aws ec2 describe-instances \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        jq -r '
            [.Reservations[]?.Instances[]?] as $instances
            | if ($instances | length) == 0 then
                "No EC2 instances found."
              else
                $instances[]
                | "Instance ID: \(.InstanceId)\n  State: \(.State.Name)\n  Type: \(.InstanceType)\n  Launch time: \(.LaunchTime)\n"
              end
        '

    printf '\n=== Lambda functions ===\n'
    aws lambda list-functions \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        jq -r '
            if (.Functions | length) == 0 then
                "No Lambda functions found."
            else
                .Functions[]
                | "Function: \(.FunctionName)\n  Runtime: \(.Runtime // "container image")\n  Last modified: \(.LastModified)\n"
            end
        '

    printf '\n=== IAM users ===\n'
    aws iam list-users \
        --profile "$PROFILE" \
        --region "$REGION" \
        --output json |
        jq -r '
            if (.Users | length) == 0 then
                "No IAM users found."
            else
                .Users[]
                | "User: \(.UserName)\n  Created: \(.CreateDate)\n"
            end
        '
} > "$temporary_report"

mv -- "$temporary_report" "$report_file"
printf 'Report saved to: %s\n' "$report_file"
