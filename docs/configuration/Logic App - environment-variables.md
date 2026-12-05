# Logic App Environment Variables

## Resource Information

| Property       | Value                                           |
| -------------- | ----------------------------------------------- |
| Resource       | ASLA                                            |
| Type           | Logic App (Standard)                            |
| Resource Group | ASDB1                                           |
| Region         | Australia East                                  |
| Configuration  | Settings → Environment variables → App settings |

## Application Settings

| Setting                                           | Purpose                                                      | Rebuild Notes                                       |      |
| ------------------------------------------------- | ------------------------------------------------------------ | --------------------------------------------------- | ---- |
| `APP_KIND`                                        | Identifies the application as a workflow application.        | Azure normally configures this during creation.     |      |
| `APPLICATIONINSIGHTS_CONNECTION_STRING`           | Connects the Logic App to Application Insights.              | Reconfigure for the new monitoring resource.        |      |
| `AzureBlob_connectionString`                      | Authenticates the Blob Storage connector.                    | Expected Storage Account: `asbs`                    |      |
| `AzureFunctionsJobHost__extensionBundle__id`      | Identifies the Functions extension bundle.                   | Microsoft.Azure.Functions.ExtensionBundle.Workflows |      |
| `AzureFunctionsJobHost__extensionBundle__version` | Specifies the extension bundle version range.                | [1.*, 2.0.0)                                        |      |
| `AzureWebJobsStorage`                             | Provides storage for the Logic App runtime.                  | Storage Account: `asdb196a2`                        |      |
| `FUNCTIONS_EXTENSION_VERSION`                     | Specifies the Azure Functions runtime host version.          | ~4                                                  |      |
| `FUNCTIONS_INPROC_NET8_ENABLED`                   | Enables .NET 8 in-process support.                           | 1                                                   |      |
| `FUNCTIONS_WORKER_RUNTIME`                        | Specifies the application worker runtime.                    | dotnet                                              |      |
| `keyVault_VaultUri`                               | Identifies the Key Vault endpoint.                           | https://actionstepkeys.vault.azure.net/             |      |
| `LOGIC_APPS_CUSTOMCODE_DOTNETVERSION`             | Specifies the .NET version for supported custom code.        | net10.0                                             |      |
| `LOGIC_APPS_POWERSHELL_VERSION`                   | Configures the PowerShell runtime version for supported operations. | 7.4                                                 |      |
| `WEBSITE_CONTENTAZUREFILECONNECTIONSTRING`        | Connects the Logic App to Azure Files for application content. | asdb196a2                                           |      |
| `WEBSITE_CONTENTSHARE`                            | Identifies the Azure Files share containing application content. | `asla869b`                                          |      |
| `WEBSITE_NODE_DEFAULT_VERSION`                    | Specifies the default Node.js version for applicable App Service operations. | ~20                                                 |      |
| `Workflows.Myworkflow.FlowState`                  | Controls the enabled or disabled state of the workflow named `Myworkflow` | Enabled                                             |      |

## External Connections

| Connection | Resource                    | Authentication                   |
| ---------- | --------------------------- | -------------------------------- |
| AzureBlob  | Expected: `asbs`            | Storage connection string        |
| sql        | `asdbserver` / `asdatabase` | System-assigned managed identity |
| keyVault   | `ActionstepKeys`            | System-assigned managed identity |

## Configuration Verification Checklist

- Confirm the Storage Account for `AzureWebJobsStorage`.
- Confirm the Storage Account for `AzureBlob_connectionString`.
- Confirm the Azure Files share name in `WEBSITE_CONTENTSHARE`.
- Confirm the Key Vault URI.
- Record the non-sensitive runtime version settings.
- Check the value of `Workflows.Myworkflow.FlowState`.
- Document the Logic App's managed identity permissions.
- Recreate the required connection strings and secrets securely.

## Security

Do not commit storage account keys, connection strings, OAuth tokens or client secrets to Git.

Record configuration names and non-sensitive values only. Restore sensitive values through an approved secret-management process.



## Managed Identity Permissions

Do not commit 

