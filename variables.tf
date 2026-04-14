variable "subscription_id" {
  description = "Avatar Subscription ID"
  type        = string
  default     = "YOUR_SUBSCRIPTION_ID_HERE"
}

variable "tenant_id" {
  description = "Azure Tenant ID"
  type        = string
  default     = "YOUR_TENANT_ID_HERE"
}

variable "client_id" {
  description = "Azure Client ID (Service Principal)"
  type        = string
  default     = "YOUR_CLIENT_ID_HERE"
}

variable "client_secret" {
  description = "Azure Client Secret (Service Principal)"
  type        = string
  default     = "YOUR_CLIENT_SECRET_HERE"
}

variable "location" {
  description = "Azure Region"
  type        = string
  default     = "East US"
}

variable "vm_admin_password" {
  description = "Password for the VM admin user"
  type        = string
  default     = "P@ssw0rd1234!"
  sensitive   = true
}

variable "azuread_domain_name" {
  description = "The primary domain name of your Azure AD tenant (e.g., contoso.onmicrosoft.com)"
  type        = string
  default     = "YOUR_TENANT_DOMAIN.onmicrosoft.com"
}
