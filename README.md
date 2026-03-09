# Інструкція з розгортання інфраструктури (Terraform)

### Створіть у директорії `terraform/` файл `terraform.tfvars` та заповніть його власними даними:
```
cloudflare_api_token = "Your_token"
cloudflare_zone_id   = "Your_ZONE_ID"
```

### Щоб розгорнути, виконайте ці команди
```
terraform init
terraform plan
terraform apply
```

### Щоб видалити всі ресурси
```
terraform destroy
```
