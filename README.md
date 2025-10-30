# tf-module-sqs

SQS queue with DLQ and KMS encryption.

## Usage

```hcl
module "tasks_queue" {
  source = "./tf-module-sqs"

  queue_name            = "background-tasks"
  environment           = "production"
  kms_master_key_id     = module.kms.key_id
  create_dlq            = true
  max_receive_count     = 3
}
```
