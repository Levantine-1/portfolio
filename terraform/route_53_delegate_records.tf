# No delegate-zone record needed for portfolio: the bare "levantine.io"
# apex is already owned by the core repo's ec2/instances/bastion.tf
# (create_prod_redirect_record_levantine_io). This file previously
# declared an aws.delegate provider + Vault-sourced credentials data
# source here even though the one resource that used them was already
# commented out -- harmless when applied from `service` (which can reach
# Vault), but broken from a GitHub-hosted runner with no route to
# vault.internal.levantine.io, and Terraform evaluates declared data
# sources regardless of whether anything consumes their output. Removed
# entirely rather than left commented, since portfolio has no actual use
# for this provider (unlike thisper/processMining/DataGateway, which do
# manage a real delegate-zone record).
