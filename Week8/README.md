# Week 8 – Production-Style AWS

## 1. Overview

This week focused on building and understanding production-style
cloud infrastructure using AWS and local Docker tools.

## 2. Architecture

The main application architecture:

Internet
   |
Application Load Balancer
   |
EC2 Instances
   |
Auto Scaling Group

The Application Load Balancer distributes incoming traffic
across healthy EC2 instances. Auto Scaling adjusts the number
of instances based on workload.

## 2.1 Architecture Diagram

flowchart TD
    A[Internet Users] --> B[Application Load Balancer]
    B --> C[EC2 Instance 1]
    B --> D[EC2 Instance 2]
    E[Auto Scaling Group] --> C
    E --> D

    C --> F[CloudWatch]
    D --> F
    F --> G[CloudWatch Alarms]
    G --> H[SNS Email Notifications]

## 2.2 Monitoring Flow

![Monitoring Flow](screenshots/mermaid-diagram.png)

## 3. AWS Services Practiced

- Application Load Balancer (ALB)
- Amazon EC2
- Launch Templates
- Auto Scaling Groups
- Amazon CloudWatch
- Amazon SNS

## 4. Monitoring Setup

### CloudWatch
- Monitored EC2 CPU utilization.
- Created CloudWatch alarms.
- Created log groups and log streams.
- Configured metric filters to detect application errors.

### SNS
- Created an SNS topic.
- Configured email subscription.
- Connected CloudWatch alarms to SNS notifications.
- Verified email notifications.

### Prometheus and Grafana
- Learned the role of Prometheus in collecting metrics.
- Ran Grafana locally using Docker.
- Configured the TestData data source.
- Created a dashboard with a Random Walk visualization.

Note: Grafana used simulated TestData. It was not connected
to a Prometheus server.

## 5. Break-and-Fix Exercise

Created CPU load on EC2 instances and configured
Auto Scaling with a target CPU utilization of 40%.

Verified that Auto Scaling increased the desired capacity
from one instance to two instances.

## 6. Cleanup

Deleted temporary AWS resources after completing the exercises,
including EC2 instances, Auto Scaling Groups, Launch Templates,
CloudWatch alarms, and SNS resources.

## 7. Key Learnings

- ALB distributes application traffic.
- Auto Scaling adjusts compute capacity.
- CloudWatch monitors metrics and logs.
- SNS delivers alarm notifications.
- Prometheus collects metrics.
- Grafana visualizes metrics through dashboards.

## 8. Screenshots

### Grafana Monitoring Dashboard

![Grafana Dashboard](screenshots/grafana-dashboard.png)
