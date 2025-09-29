#!/usr/bin/env bash
set -euo pipefail

# Ensure required Terraform variables are provided via environment or tfvars
if [[ -z "${TF_VAR_key_name:-}" ]]; then
  echo "Error: TF_VAR_key_name is not set. Export your OpenStack keypair name." >&2
  exit 1
fi
if [[ -z "${TF_VAR_identity_file:-}" ]]; then
  echo "Error: TF_VAR_identity_file is not set. Export the path to your SSH private key (.pem)." >&2
  exit 1
fi

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

pushd "$ROOT_DIR/deploy/terraform" >/dev/null
terraform init -upgrade -input=false
terraform apply -auto-approve -input=false
popd >/dev/null

# Run Ansible with the Terraform-generated inventory
ANSIBLE_DIR="$ROOT_DIR/deploy/ansible"
ansible-playbook -i "$ANSIBLE_DIR/inventory.ini" "$ANSIBLE_DIR/playbook.yml"

echo
echo "==== Outputs ===="
pushd "$ROOT_DIR/deploy/terraform" >/dev/null
terraform output
popd >/dev/null

echo
echo "Done. To tear down, run:"
echo "  (cd deploy/terraform && terraform destroy -auto-approve)"
