resource "aws_key_pair" "deployer" {
  key_name   = "deployer-key"
  public_key = file(var.ssh_pub_key_path)
}

resource "aws_instance" "web" {
  ami                    = var.ami_id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name    = "web_server"
    Project = "GrandCrypto"
  }
}

resource "aws_instance" "app" {
  ami                    = var.ami_id
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.deployer.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name    = "app"
    Project = "GrandCrypto"
  }
}

resource "aws_route53_zone" "sub_zone" {
  name = "aws.g3zk.pp.ua"
}

resource "cloudflare_record" "aws_subdomain_ns" {
  count   = 4
  zone_id = var.cloudflare_zone_id
  name    = "aws"
  type    = "NS"
  value   = aws_route53_zone.sub_zone.name_servers[count.index]
  ttl     = 3600
}

resource "aws_route53_record" "web_record" {
  zone_id = aws_route53_zone.sub_zone.zone_id
  name    = "web.aws.g3zk.pp.ua"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.web.public_ip]
}

resource "aws_route53_record" "app_record" {
  zone_id = aws_route53_zone.sub_zone.zone_id
  name    = "app.aws.g3zk.pp.ua"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.app.public_ip]
}