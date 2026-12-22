# Cloudflare DNS —— 全量声明源（generated from live inventory 2026-12-22）。

resource "cloudflare_dns_record" "cognee_linkseek_net_cn_a" {
  comment                 = "cognee-ui access entry (cloudflare-os)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "cognee.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "le_linkseek_net_cn_a" {
  comment                 = "opencode-le instance (traefik ali-sz)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "le.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_0" {
  content                 = "192.0.2.1"
  data                    = null
  include_shadow_metadata = false
  name                    = "linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_1" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "litellm.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_19" {
  comment                 = "omnara self-hosted (infra #926 machines pool; docker-images #358)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "omnara.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_20" {
  comment                 = "omnara s3 via traefik le-prod (docker-images #360)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "omnara-s3.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_2" {
  content                 = "192.0.2.1"
  data                    = null
  include_shadow_metadata = false
  name                    = "sdk.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "A"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "policy_linkseek_net_cn_aaaa" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "policy.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_3" {
  comment                 = "od:cfp:cdb2adbfcc7e:a3dde0f286e5"
  content                 = "od-project-11f47c98-eb6.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "3003.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_4" {
  comment                 = "od:cfp:cdcd0750f421:6558869227a3"
  content                 = "od-benchmark-e3b7805b-292.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "benchmark.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_5" {
  content                 = "cfos-demo.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "cfos.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_6" {
  comment                 = "od:cfp:f58c3033991c:f228ae7c7598"
  content                 = "od-project-0d665757-112.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "coperation.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_7" {
  comment                 = "od:cfp:d8db0b3ce8a8:2d22276d1ebe"
  content                 = "od-new-generation-default-scenario-4addeba9-261.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "design.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "docker_linkseek_net_cn_cname" {
  content                 = "cf-docker-proxy.delicate-dawn-probe.workers.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "docker.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_8" {
  content                 = "ffc3e65b-b970-44ca-ad8b-866b643d515d.cfargotunnel.com"
  data                    = null
  include_shadow_metadata = false
  name                    = "eap-api.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_9" {
  content                 = "eap-frontend.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "eap.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "ghcr_linkseek_net_cn_cname" {
  content                 = "cf-docker-proxy.delicate-dawn-probe.workers.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "ghcr.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "gh_linkseek_net_cn_cname" {
  content                 = "gh-proxy.delicate-dawn-probe.workers.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "gh.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_13" {
  comment                 = "pilot worker route #706"
  content                 = "pilot-consumer.workers.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "pilot-api.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_14" {
  comment                 = "pilot frontend #706"
  content                 = "pilot-consumer.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "pilot.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_15" {
  content                 = "fc0b47fa-3339-4985-a2ba-d85574e34ace.cfargotunnel.com"
  data                    = null
  include_shadow_metadata = false
  name                    = "ssh-21-test.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_16" {
  comment                 = "od:cfp:b010f58f5a45:e736500335f3"
  content                 = "od-project-5377d351-fe5.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "tianlong.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "pi_linkseek_net_cn_aaaa" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "pi.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_17" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "pi-lite.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "linkseek_net_cn_18" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "www.linkseek.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "4cdd8779bc924de8f682abf0a765f51c"
}

resource "cloudflare_dns_record" "boss_test_xieyucheng_top_a" {
  comment                 = "opencode-boss-test (temporary, delete after test)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "boss-test.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 60
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_0" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "erp.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 300
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "le_xieyucheng_top_a" {
  comment                 = "opencode-le alias (diagnostic)"
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "le.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "omnara_xieyucheng_top_a" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "omnara.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 300
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_2" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "opencode.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "ops_oc_xieyucheng_top_a" {
  content                 = "155.248.188.63"
  data                    = null
  include_shadow_metadata = false
  name                    = "ops-oc.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 120
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_3" {
  content                 = "168.110.36.240"
  data                    = null
  include_shadow_metadata = false
  name                    = "proxy.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_4" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "team-agent.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 300
  type    = "A"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_6" {
  content                 = "cname.vercel-dns.com"
  data                    = null
  include_shadow_metadata = false
  name                    = "baby.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_7" {
  comment                 = "od:cfp:0962de0bfe35:9815b89902de"
  content                 = "od-new-generation-default-scenario-39f033fc-968.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "benchmarktable.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_8" {
  comment                 = "od:cfp:cdcd0750f421:6558869227a3"
  content                 = "od-benchmark-e3b7805b-292.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "benchmark.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_9" {
  comment                 = "od:cfp:976964260fd8:4a042f516a69"
  content                 = "od-cloudflare-homelab-5a70bf1d-ba6.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "cf-tunnel.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_10" {
  comment                 = "od:cfp:611b413a2c59:002ea842e9ec"
  content                 = "od-project-3e368bc1-7ba.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "eai-01.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_11" {
  comment                 = "od:cfp:9d4302036b47:37f666da0646"
  content                 = "od-project-af9320bb-bfe.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "kehui-a.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_12" {
  comment                 = "od:cfp:9d4302036b47:37f666da0646"
  content                 = "od-project-af9320bb-bfe.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "kehui-b.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_14" {
  comment                 = "od:cfp:b010f58f5a45:e736500335f3"
  content                 = "od-project-5377d351-fe5.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "tianlong.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_15" {
  comment                 = "od:cfp:95b22839077f:b218d5952bdc"
  content                 = "od-new-generation-default-scenario-e85a55a9-f5a.pages.dev"
  data                    = null
  include_shadow_metadata = false
  name                    = "todo.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "CNAME"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_16" {
  content                 = "verify_91805b22ed486baccbd64b847425c88e"
  data                    = null
  include_shadow_metadata = false
  name                    = "verification.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 600
  type    = "TXT"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "research_xieyucheng_top_aaaa" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "research.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_17" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "www.xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "xieyucheng_top_18" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "xieyucheng.top"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "f46e66f694af4a9e8f8830d0673822b9"
}

resource "cloudflare_dns_record" "yingxin_net_cn_0" {
  content                 = "120.77.76.20"
  data                    = null
  include_shadow_metadata = false
  name                    = "opencode.yingxin.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = false
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 300
  type    = "A"
  zone_id = "02cdd0bade03819592958c6ecb67cdd2"
}

resource "cloudflare_dns_record" "yingxin_net_cn_1" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "www.yingxin.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "02cdd0bade03819592958c6ecb67cdd2"
}

resource "cloudflare_dns_record" "yingxin_net_cn_2" {
  content                 = "100::"
  data                    = null
  include_shadow_metadata = false
  name                    = "yingxin.net.cn"
  priority                = null
  private_routing         = null
  proxied                 = true
  settings = {
    flatten_cname = false
    ipv4_only     = false
    ipv6_only     = false
  }
  tags    = []
  ttl     = 1
  type    = "AAAA"
  zone_id = "02cdd0bade03819592958c6ecb67cdd2"
}
