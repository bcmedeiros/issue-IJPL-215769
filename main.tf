module "m1" {
  source = "./libs/m"
}

module "m2" {
  source = "./libs/m"
}

locals {
  map = {
    "m1": module.m1,
    "m2": module.m1,
  }
}

resource "terraform_data" "this" {
  for_each = local.map
  input    = each.value.o1 # false positive error
}

output "m1_out" {
  value = local.map["m1"].o1 # also false positive error
}