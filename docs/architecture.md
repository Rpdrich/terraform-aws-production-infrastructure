# AWS Terraform Infrastructure Architecture

## Overview

Modular AWS infrastructure deployed using Terraform across isolated Dev, QA and Prod environments.

## Architecture Diagram

```mermaid
flowchart TB
    S3[Amazon S3 Remote State]
    DEV[Dev State]
    QA[QA State]
    PROD[Prod State]

    DEV --> S3
    QA --> S3
    PROD --> S3

    subgraph AWS["AWS ap-south-1"]
        VPC[VPC]
        IGW[Internet Gateway]
        PUBLIC[Public Subnet]
        PRIVATE[Private Subnet]
        SG[Web Security Group]
        EC2[Amazon Linux 2023 EC2]
        NGINX[Nginx Web Server]

        VPC --> PUBLIC
        VPC --> PRIVATE
        PUBLIC --> IGW
        PUBLIC --> EC2
        SG --> EC2
        EC2 --> NGINX
    end