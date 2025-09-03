


//docker image tage that is hosted locally or git repo
variable "image_ref" {
  description = "Repo name for docker/git image"
  default = "docker/welcome-to-docker:latest"
}

/*
data "azurerm_subscription" "sub" {
subscription_id = data.azurerm_subscription.id
}
*/




/*
resource "azurerm_container_registry" "container_reg" {
  resource_group_name = var.resource_group_name
  location = var.location
  name = "ContainerReg"
  sku = "Standard"
  admin_enabled = true
  
  
}
*/



// version 1 
/*
resource "azurerm_container_app" "con_app" {
  name                         = "example-app"
  container_app_environment_id = azurerm_container_app_environment.container_app_env.id
  resource_group_name          = var.resource_group_name
  revision_mode                = "Single"

  identity {
    
  }

 secret {
    name  = "secretname"
    value = var.subsription_client_secret
  }
  registry {
    server               = "server"
    username             = var.subsription_client_id
    password_secret_name = "secretname"
  }
  template {
      container {
          name = "web-app-container-application"
         image = "${azurerm_container_registry.container_reg.login_server}/${var.image_ref}:latest"
     cpu    = "0.5"
        memory = "1.5"
  }
    }
  }


*/

/*
resource "azurerm_container_app_environment" "container_app_env" {
  
  resource_group_name = var.resource_group_name
  location = var.location
  name = "containerAppEnv"
  logs_destination           = "log-analytics"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_workspace.id

}


resource "azurerm_container_app_environment" "cae" {
  name                       = "my-environment"
  location                   =  var.location
  resource_group_name        = var.resource_group_name
  logs_destination           = "log-analytics"
  log_analytics_workspace_id = azurerm_log_analytics_workspace.log_workspace.id
}
*/


//version 2 
 /*
resource "azurerm_container_group" "Container_group" {
  name = "Container_group"
  resource_group_name = var.resource_group_name
  location = var.location

  
  
  os_type = "Linux"

  container {
    name = "web-app-container-application"
    image = "${azurerm_container_registry.container-reg.login_server}/${var.image_ref}:latest"
     cpu    = "0.5"
        memory = "1.5"

        ports {
            port     = 8080
            protocol = "TCP"
        }
  }

 image_registry_credential {
  server = azurerm_container_registry.container-reg.login_server
  username = azurerm_container_registry.container-reg.username
  password = azurerm_container_registry.container-reg.admin_password

 }
 
 

}


resource "azurerm_container_group" "Container_group" {
  name                = "Container-group"
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_address_type     = "Public"
  dns_name_label      = "aci-label"
  os_type             = "Linux"

  container {
    name   = "hello-world"
    image  = "mcr.microsoft.com/azuredocs/aci-helloworld:latest"
    cpu    = "0.5"
    memory = "1.5"

    ports {
      port     = 443
      protocol = "TCP"
    }
  }

  container {
    name   = "sidecar"
    image  = "mcr.microsoft.com/azuredocs/aci-tutorial-sidecar"
    cpu    = "0.5"
    memory = "1.5"
  }

  tags = {
    environment = "testing"
  }
}
*/