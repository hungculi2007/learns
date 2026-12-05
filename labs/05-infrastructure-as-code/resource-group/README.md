# Resource Group Templates

This directory contains subscription-scoped Bicep and ARM JSON templates for creating an Azure resource group. The deploying identity needs permission to create resource groups in the target subscription.

## Parameters

| Parameter | Required | Description |
| --- | --- | --- |
| `resourceGroupName` | Yes | Name for the resource group |
| `location` | No | Azure region; defaults to the subscription deployment location |
| `tags` | No | Tags to apply; defaults to an empty object |

## Deploy the Bicep template

Sign in and select the target subscription before validating or deploying:

```sh
az login
az account set --subscription "<subscription-id>"
```

Validate the template:

```sh
az deployment sub validate \
  --name create-resource-group \
  --location eastus \
  --template-file main.bicep \
  --parameters resourceGroupName=rg-learns-dev location=eastus
```

Deploy it:

```sh
az deployment sub create \
  --name create-resource-group \
  --location eastus \
  --template-file main.bicep \
  --parameters resourceGroupName=rg-learns-dev location=eastus
```

Replace the example resource group name and region with values appropriate for your subscription. The deployment location is where Azure stores deployment metadata; the `location` parameter sets the resource group's region.

## Deploy the ARM JSON template

The ARM template is [`main.json`](./main.json). Validate it:

```sh
az deployment sub validate \
  --name create-resource-group \
  --location eastus \
  --template-file main.json \
  --parameters resourceGroupName=rg-learns-dev location=eastus
```

Deploy it:

```sh
az deployment sub create \
  --name create-resource-group \
  --location eastus \
  --template-file main.json \
  --parameters resourceGroupName=rg-learns-dev location=eastus
```
