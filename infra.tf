resource "jamfpro_category" "root_cat" {
    name = "root_cat"
  
}
resource "jamfpro_category" "root_cat_2" {
    name = "root_cat_2"
  
  
}


// this is new
resource "jamfpro_category" "root_cat_3" {
    name = "root_cat_3"
  
}

// This is new
output "cat_output_id" {
  value = jamfpro_category.root_cat_3.id
}

//