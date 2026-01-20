resource "jamfpro_category" "iam_cat" {
    name = "iam_cat"
  
}

# Read remote state from another Terraform Cloud workspace

data "terraform_remote_state" "root_ws" {
  backend = "remote"

  config = {
    organization = "jl-test-org"
    workspaces = {
      name = "terraform-trigger-test"
    }
  }
}


// This is new
resource "jamfpro_category" "iam_cat_2" {
    name = "iam_cat_${data.terraform_remote_state.root_ws.outputs.cat_output_id}"  
}
