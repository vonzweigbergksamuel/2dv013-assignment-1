# Assignment: Infrastructure

Deploy:
```bash
export TF_VAR_key_name="<your-openstack-keypair-name>"
export TF_VAR_identity_file="<path-to-your-private-key.pem>"
bash ./deploy.sh
```

The script will:
- Provision infrastructure with Terraform
- Generate `deploy/ansible/inventory.ini`
- Configure servers with Ansible
- Print Terraform outputs (LB public IP, ports)

Tear down:
```bash
(cd deploy/terraform && terraform destroy -auto-approve)
```


