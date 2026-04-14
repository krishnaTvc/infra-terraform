output "vm_public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "user_devops_user1_upn" {
  value = azuread_user.devops-user1.user_principal_name
}

output "user_devops_user2_upn" {
  value = azuread_user.devops-user2.user_principal_name
}
