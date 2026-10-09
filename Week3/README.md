# Week 3: AWS Networking Fundamentals

## Overview

During Week 3 of my self-paced cloud internship, I learned the basics of AWS networking and practised creating a custom Virtual Private Cloud (VPC).

I learned about IP addressing, CIDR blocks, subnets, route tables, Internet Gateways, Security Groups, Network ACLs, DNS, network ports, and bastion hosts.

## Day 1: IP Addressing and CIDR

**Topics learned:**

* IPv4 addresses and CIDR notation
* Network addresses and broadcast addresses
* Calculating IP ranges and subnet sizes

**Practice examples:**

* `10.0.0.0/26` contains 64 total IPv4 addresses.
* `192.168.10.0/27` contains 32 total IPv4 addresses.
* `172.16.0.0/28` contains 16 total IPv4 addresses.

I practised calculating the network address, usable host range, and broadcast address.

## Day 2: Public and Private Subnets

**Topics learned:**

* Differences between public and private subnets
* Internet Gateway (IGW)
* NAT Gateway and its purpose

A public subnet can have a route to an Internet Gateway. A private subnet does not have a direct route to the Internet Gateway.

A NAT Gateway can provide outbound internet connectivity to resources in a private subnet. I learned the concept but did not create a NAT Gateway because it can incur additional charges.

## Day 3: Creating a Custom VPC

I created the following AWS networking resources:

| Resource            | Name                        | CIDR / Configuration                 |
| ------------------- | --------------------------- | ------------------------------------ |
| VPC                 | `week3-day3-vpc`            | `10.0.0.0/16`                        |
| Public subnet       | `week3-day3-public-subnet`  | `10.0.1.0/24`                        |
| Private subnet      | `week3-day3-private-subnet` | `10.0.2.0/24`                        |
| Internet Gateway    | `week3-day3-igw`            | Attached to the VPC                  |
| Public route table  | `week3-day3-public-rt`      | Local route and default route to IGW |
| Private route table | `week3-day3-private-rt`     | Local route only                     |

The public route table has the following routes:

* `10.0.0.0/16` → local
* `0.0.0.0/0` → Internet Gateway

The private route table has only the local route:

* `10.0.0.0/16` → local

I associated each route table with its corresponding subnet.

## Day 4: DNS and Network Ports

I learned that DNS translates domain names into IP addresses.

Common ports I studied:

| Service | Port | Purpose                |
| ------- | ---: | ---------------------- |
| SSH     |   22 | Remote server access   |
| DNS     |   53 | Domain name resolution |
| HTTP    |   80 | Web traffic            |
| HTTPS   |  443 | Encrypted web traffic  |

I also verified the public and private route table configurations in the AWS Console.

## Day 5: Security Group Troubleshooting

I temporarily removed the SSH inbound rule from my existing EC2 instance's Security Group.

My SSH connection then timed out. I restored the SSH rule with port 22 allowed from My IP, and I was able to connect again.

**What I learned:**

* Security Groups control allowed traffic to AWS resources.
* SSH requires port 22 to be allowed by the applicable network security rules.
* A connection timeout can occur when network access is blocked.

## Day 6: Bastion Host and Private EC2

I launched two temporary Amazon Linux EC2 instances inside my custom VPC.

* **Bastion EC2:** launched in the public subnet with a public IP.
* **Private EC2:** launched in the private subnet without a public IP.

I configured the Security Groups so that:

* SSH to the bastion was allowed from My IP.
* SSH to the private EC2 was allowed from the bastion Security Group.

I successfully connected to the bastion and then used SSH through the bastion to access the private EC2 instance.

After completing the practice, I terminated both temporary EC2 instances and deleted their two associated EBS volumes to reduce ongoing costs.

## Day 7: Review

I reviewed the networking concepts and documented the VPC architecture.

### Network Architecture

```text
Internet
   |
Internet Gateway
   |
Public Subnet: 10.0.1.0/24
   |
Bastion EC2 (public IP)
   |
   | SSH through bastion
   |
Private Subnet: 10.0.2.0/24
   |
Private EC2 (private IP only)
```

The diagram represents the architecture used during practice. The two temporary EC2 instances have been terminated.

## Key Learnings

* I learned how CIDR blocks define IP address ranges.
* I created a VPC with public and private subnets.
* I configured route tables and attached an Internet Gateway.
* I learned the difference between Security Groups and Network ACLs.
* I practised troubleshooting SSH connectivity.
* I connected to a private EC2 instance through a bastion host.
* I learned to clean up temporary AWS resources to help control costs.

## Cost Awareness

I avoided creating a NAT Gateway because it can incur additional charges. After completing the bastion-host exercise, I terminated the two temporary EC2 instances and deleted their associated EBS volumes.

My existing Week 2 EC2 instance was stopped, not terminated. Its EBS volume was retained to preserve my earlier Linux practice work.

## Conclusion

Week 3 helped me understand how AWS networking components work together. I gained hands-on experience with VPCs, subnets, route tables, Security Groups, Internet Gateways, and secure access to private EC2 instances.

These concepts provide a foundation for learning more about AWS networking and cloud security.
