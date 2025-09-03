/*
resource "azurerm_service_plan" "service_plan" {
  name = "Service_plan"
  resource_group_name = var.resource_group_name
  location = var.location

  app_service_environment_id = azurerm_app_service_environment_v3.app_Environment.id

  sku_name = "B1"
  os_type = "Linux"

}


## Reasoning for using version 3 of app service environment: 
# There are no networking dependencies on the customer's virtual network. 
# You can secure all inbound and outbound traffic and route outbound traffic as you want.

resource "azurerm_app_service_environment_v3" "app_Environment" {
  name = "AppEnvironment"
  resource_group_name = var.resource_group_name

  subnet_id = azurerm_virtual_network.Main_VNET.id

}

resource "x_wazurerm_linueb_app" "Linux_web_app" {
  name = "Linux-web-app"
  resource_group_name = var.resource_group_name
  location = var.location

  service_plan_id = azurerm_service_plan.service_plan.id

    site_config {
      application_stack {
        // docker_image_name = "docker/welcome-to-docker"
       // docker_registry_url = azurerm_container_group.Container_group.container[0].image

        docker_image = "docker/welcome-to-docker"
        docker_image_tag = azurerm_container_group.Container_group.container[0].image
        
      }

    }

}

*/