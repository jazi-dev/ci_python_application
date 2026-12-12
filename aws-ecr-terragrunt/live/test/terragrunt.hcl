include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../modules//ecr"
}

inputs = {
  environment              = "test"
  project_name             = "education"
  ecr_image_tag_mutability = "IMMUTABLE"
  ecr_images_to_keep       = 5
  ecr_force_delete         = false
}