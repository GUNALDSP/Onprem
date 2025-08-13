output "success_message" {
  value       = "\n\nInstallation completed successfully!. Login to the portal using the following link ${local.adminPortalURL} \nComplete the post install configurations as per the following link \nhttps://docs.inforiver.com/inforiver-enterprise-on-prem/deployment/azure-ad-app-post-configuration\n\n"
  description = "Output message"
}