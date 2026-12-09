# Dedicated service account created for writing to the driver KYC bucket.
#
# Note: Cloud Run (`ambigo-server`) currently uses the default Compute Engine
# service account (`var.cloud_run_service_account` =
# 559193701066-compute@developer.gserviceaccount.com). When ready to harden
# further, attach a dedicated least-privilege runtime SA here and update
# `var.cloud_run_service_account`.

resource "google_service_account" "ambigo_driver_docs_writer" {
  account_id   = "ambigo-driver-docs-writer"
  display_name = "Ambigo Driver Docs Writer"
  description  = "Service account with write access to ambigo-driver-docs bucket"
  project      = var.project_id
}
