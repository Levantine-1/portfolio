

# NOTE: this was previously missing the "portfolio." prefix (creating a
# bare "prod.levantine.io" record instead) -- every sibling repo
# (thisper, processMining, DataGateway) correctly prefixes with its own
# service name here; portfolio's was the one outlier. Fixed to match.
resource "aws_route53_record" "configure_bastion_r53_record_levantine_io" {
  zone_id = data.aws_route53_zone.local_env_levantine_io.zone_id
  name    = "portfolio.${var.environment}.levantine.io"
  type    = "A"
  ttl     = 300
  records = [data.aws_instance.bastion_instance.public_ip]
}