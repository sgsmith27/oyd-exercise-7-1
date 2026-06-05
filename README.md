# Exercise 7.1 — Build a Reusable Queue Module

Curso: Optimizaciones y Desempeño — Cloud Deployment Automation

## Objetivo

Construir un módulo reusable de Terraform para crear una cola principal de Amazon SQS junto con su Dead-Letter Queue.

---

## Arquitectura

```text
Main Queue: orders
│
└── Redrive Policy
    ├── maxReceiveCount = 3
    └── deadLetterTargetArn = orders-dlq

Dead-Letter Queue: orders-dlq
└── message_retention_seconds = 86400
```
---

## Comandos utilizados
```bash
cd infra
terraform init
terraform plan -var-file=envs/dev/dev.tfvars
terraform apply -var-file=envs/dev/dev.tfvars
terraform output
```

Para destruir
```bash
terraform destroy -var-file=envs/dev/dev.tfvars
```
---

## Evidence
```text
dlq_arn = "arn:aws:sqs:us-east-1:577133972654:orders-dlq"
dlq_url = "https://sqs.us-east-1.amazonaws.com/577133972654/orders-dlq"
queue_arn = "arn:aws:sqs:us-east-1:577133972654:orders"
queue_url = "https://sqs.us-east-1.amazonaws.com/577133972654/orders"
```
### AWS Console
![AWS Console ](/evidence/aws_sqs.PNG)

---

## Conceptos aplicados
+ Terraform modules
+ Amazon SQS
+ Dead-Letter Queue
+ Redrive policy
+ jsonencode
+ Terraform outputs 
---

## Autor
Sergio Geovany García Smith

Carnet 25008130