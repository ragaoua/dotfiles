alias tf=terraform
alias tfi="terraform init"
alias tfa="terraform apply"
alias tfp="terraform plan"

if [ -n "$BASH_VERSION" ]; then
  complete -C terraform tf
fi
