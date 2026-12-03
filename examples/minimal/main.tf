# The smallest correct call: one API, kept enabled if the entry is ever removed. A consumer sources
# the module by tag:
#   source  = "CatylAI/project-services/google"
#   version = "0.1.0"
module "services" {
  source = "../.."

  context = {
    tenant      = "acme"
    environment = "uat"
    component   = "agents"
    repo        = "agents-infra"
  }
  name       = "apis"
  project_id = "acme-uat"
  services = {
    iam = { service = "iam.googleapis.com" }
  }
}
