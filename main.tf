terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

resource "random_id" "test" {
  byte_length = 8
  # Added comment to test PR edge validation
}

output "random_value" {
  value = random_id.test.hex
}