terraform {
  required_providers {
    random = {
      source = "hashicorp/random"
    }
  }
}

resource "random_integer" "num" {
  min = 1
  max = 100
}

output "random_value" {
  value = random_integer.num.result
}