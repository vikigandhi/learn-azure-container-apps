// Learn Azure, Part 11: a container on Azure Container Apps that scales to zero.
@description('Full image name, e.g. ghcr.io/you/learn-azure-container-apps:<commit>')
param image string

@description('Shown on the page, so you can see which deployment is live')
param appVersion string = 'dev'

param location string = resourceGroup().location
param env string = 'dev'

var tags = {
  env: env
  series: 'learn-azure'
}

// The environment: a shared boundary for one or more container apps (networking, logs).
resource environment 'Microsoft.App/managedEnvironments@2025-07-01' = {
  name: 'cae-learnazure-${env}'
  location: location
  tags: tags
  properties: {
    workloadProfiles: [
      {
        name: 'Consumption'
        workloadProfileType: 'Consumption'
      }
    ]
  }
}

// The app itself.
resource app 'Microsoft.App/containerApps@2025-07-01' = {
  name: 'ca-hello-${env}'
  location: location
  tags: tags
  properties: {
    environmentId: environment.id
    workloadProfileName: 'Consumption'
    configuration: {
      ingress: {
        external: true
        targetPort: 8080
      }
    }
    template: {
      containers: [
        {
          name: 'hello'
          image: image
          resources: {
            cpu: json('0.25')
            memory: '0.5Gi'
          }
          env: [
            {
              name: 'APP_VERSION'
              value: appVersion
            }
          ]
        }
      ]
      scale: {
        minReplicas: 0
        maxReplicas: 2
      }
    }
  }
}

output url string = 'https://${app.properties.configuration.ingress.fqdn}'
