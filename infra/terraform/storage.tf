# Driver KYC document bucket (protected from accidental deletion).
# Note: public_access_prevention currently matches live state ("inherited");
# setting it to "enforced" explicitly blocks any accidental public bucket ACLs.

resource "google_storage_bucket" "ambigo_driver_docs" {
  name                        = "ambigo-driver-docs"
  project                     = var.project_id
  location                    = "US-EAST1"
  storage_class               = "STANDARD"
  uniform_bucket_level_access = true
  public_access_prevention    = "inherited"
  force_destroy               = false

  soft_delete_policy {
    retention_duration_seconds = 0
  }

  lifecycle {
    prevent_destroy = true
    ignore_changes  = [encryption]
  }
}
