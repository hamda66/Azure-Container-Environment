
// Log workspace for container

resource "azurerm_log_analytics_workspace" "log_workspace" {

    resource_group_name = azurerm_resource_group.app_service_rg.name
    location = var.location
    name = "log-workspace-containers"

    sku = "PerGB2018"
    retention_in_days = 90
  
}

## Environment for Container

resource "azapi_resource" "container_app_environment" {
    type      = "Microsoft.App/managedEnvironments@2022-03-01"
    parent_id = azurerm_resource_group.app_service_rg.id
    location = var.location
    name = "Azure-app-environment"

    body = {
        properties = {
            appLogsConfiguration = {
                destination = "Log-analytics"
                logAnalyticsConfiguration = {
                    customerId = azurerm_log_analytics_workspace.log_workspace.workspace_id
                    sharedKey = azurerm_log_analytics_workspace.log_workspace.primary_shared_key
                }
            }
        }
    }
}

// Container App

resource "azapi_resource" "Container_app" {
    type = "Microsoft.App/containerApps@2025-01-01"
    parent_id = azurerm_resource_group.app_service_rg.id
    location = var.location
    name = "cointainer-app"

    // schema_validation_enabled = false
    

  
    body =  {
        properties = {
            managedEnvironmentId = azapi_resource.container_app_environment.id
        
         configuration = {
            ingress = {
                external = true
                targetPort = 80
            }
         }
       

         template = {
            containers = [{

                name = "web"
                image = "nginx"

                resources = {
                    cpu = 0.5
                    memory = "1.00Gi"
                }

             }
             ]
             scale = {
                minReplicas = 2
                maxReplicas = 20
             }

        }

        }
        
    }

    
  
}