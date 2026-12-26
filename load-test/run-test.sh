#!/bin/bash
# Usage: bash run-test.sh LABEL USERS DURATION
# Example: bash run-test.sh baseline 60 10m
LABEL=${1:-baseline}
USERS=${2:-60}
DURATION=${3:-10m}
SITE=${SITE:-http://web-alb-300030723.us-east-1.elb.amazonaws.com}
export AWS_DEFAULT_REGION=us-east-1

mkdir -p results
LOG="results/$LABEL.txt"
{
  echo "Test:     $LABEL, $USERS users, $DURATION"
  echo "Site:     $SITE"
  echo "Account:  $(aws sts get-caller-identity --query Account --output text)"
  echo "ALB:      $(aws elbv2 describe-load-balancers --names web-alb --query 'LoadBalancers[0].LoadBalancerArn' --output text)"
  echo "Database: $(aws rds describe-db-instances --query 'DBInstances[0].DBInstanceArn' --output text)"
  echo "Start:    $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
  k6 run --quiet --no-color --out csv="results/$LABEL-raw.csv.gz" \
     -e SITE="$SITE" -e USERS="$USERS" -e DURATION="$DURATION" load-test.js
  echo "End:      $(date -u '+%Y-%m-%d %H:%M:%S UTC')"
} 2>&1 | tee "$LOG"
