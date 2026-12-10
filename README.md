# Automated SQL reporting data Azure Pipeline
Data pipeline for raw sql file decryption and ingestion into Databricks

Project Overview:
Designing and implementing an automated data engineering pipeline for ingesting and processing data exported as a raw sql file.

Automate the process of extracting a password protected zip folder and store the file in a data lake, reconstruct the tables in a staging database and create a linked service to Databricks for cleaning and preparing data using a Medallion Architecture.

# Engineering Problem

The legal management system delivers reporting data as a SQL script containing table definitions and data insertion statements. The problem is that although the SQL file contains structured relational information, it is just a raw static sql file and it cannot be directly queried. 

The system provides REST API endpoints with data accessible in JSON format, however, the data is high level and lacks granular detail. 

Manually downloading and extracting these reports is repetitive and make data ingestion difficult to maintain. 

The objective is to create a repeatable process automating file ingestion/extraction via a scheduled trigger and reconstruct relational tables in an Azure SQL database. The data will then be cleaned and transformed for analysis. 

# Project Deliverable
The primary deliverable is an automated data ingestion and processing pipeline, supported by infrastructure definitions, Python scripts, SQL code, synthetic test data and technical documentation.

# Architecture

![architecture_diagram](docs/images/architecture_diagram.png)
```mermaid
flowchart LR
    subgraph ADF["Azure Data Factory (Schedule Trigger)"]
        direction LR
        F1["Azure Function<br/>import_zip"] --> F2["Azure Function<br/>decrypt_zip"]
        F2 --> CP["Copy Activity<br/>Blob → ADLS Gen2"]
    end

    KV[("Azure Key Vault<br/>AES Passphrase")] -.->|"Managed Identity"| F2
    BLOB[("Azure Blob Storage<br/>Encrypted .zip")] <--> F1
    BLOB --> F2
    CP --> ADLS[("ADLS Gen2<br/>extracted/*.sql")]

    subgraph DBX["Azure Databricks (Unity Catalog)"]
        direction LR
        B["Bronze<br/>Raw Delta Tables"] --> S["Silver<br/>Cleansed & Typed"] --> G["Gold<br/>Billing & WIP KPIs"]
    end

    ADLS -->|"File Arrival Trigger"| B
```
> The architecture used in production incorporated Logic Apps. See "The logic app workflow" below.

# Data Factory Pipeline
![data_factory](docs/images/data_factory_orchestration.png)
> Azure Data Factory handles the pipeline orchestration. The first activity is an Azure Function route that authenticates against the legal software's reporting endpoint to retrieve a JSON payload containing a temporary download URL, then executes a GET request to that URL to download the AES password-protected zip archive. The next route in the function app decrypts it in memory, and extracts the raw .sql database dump to a blob storage before the file is dropped into an Azure Data Lake Gen2 (ADLS Gen2). See adf/ingest_pipeline.json for the exported json definition. Azure Data Bricks handles the extraction, transformation and loading (ETL) of the data.

### Schedule and Event driven pipeline
![data_factory](docs/images/medallion_etl.png)
The Azure function is scheduled to run every night at 11:59pm, resulting in the arrival of the raw sql file in the ADLS Gen2 which triggers the Databricks Medallion pipeline without manual intervention.

### Data Governance / Authentication
Unity Catalogue is the centralized data governance and metadata management service within Azure Databricks governing access to the external cloud storage object (ADLS Gen2) through Storage Credentials and External Locations.

Azure Data Factory (ADF) is enabled a System-Managed identity (Enterprise Application) which is registered as a Service Principal in the Databricks workspace, and the ADF's linked service to Databricks is configured to authenticate using ADF's System-Managed identity. This provides the ADF with authenticated access to Azure Databricks.

The External Location defining the path to the external storage is configured by entering the relevant blob storage account details and the storage container name: abfss://<container_name>@<blob_storage_account_name>.dfs.core.windows.net/

##### Azure Functions
Azure Function App's system assigned managed identity is granted the appropriate Azure RBAC permissions to access Azure Blob Storage and its containers. The roles are Storage Blob Data Contributor and Storage Blob Data Reader were assigned to the Azure Function App's system assigned identity.

The Azure Key Vault is used to store the external API's OAuth 2.0 client id, client secret and refresh token. These credentials are retrieved from the vault to request a new access token and a new refresh token from the OAuth token endpoint. The access token is used to authenticate the requests to the reporting API, while the replacement refresh token is stored in a Key Vault for subsequent token refresh requests. 

The legal reporting endpoint response structure is defined: 

```
{
    "access_token": "eyJ0eXAiOiJKV1Qi...",
    "token_type": "bearer",
    "expires_in": 28800,
    "api_endpoint": "https://example.com/api/",
    "orgkey": "legalfirm",
    "refresh_token": "OWFjYTExZDk1OW..."
}
```
The legal practice management platform (third party api provider) recommends using the api_endpoint returned rather than using the endpoint hard coded in the Azure Function App's environment variables. 

To upload the file into an Azure Blob Storage container, the official azure-storage-blob SDK was used. 

To install the required package: 
`pip install azure-storage-blob azure-identity`

## Configuraton
The environment variables for the Azure Function App. 
## Environment Configurations
| Variable             | Description                                 |
| ---------------------| ------------------------------------------- |
| KEY_VAULT_URL        | The URL to Azure key vault                  |
| REDIRECT_URI         | The redirect URI for token refresh requests |
| STORAGE_ACCOUNT_NAME | The name of the blob storage                |
| BLOB_CONTAINER_NAME  | The name of the container                   |
| ZIP_FILE_NAME        | The name of the zip file                    |

## Key Vault Secrets
The client secret, id and refresh tokens are stored in the Azure Key Vault for authentication and rotation of OAuth tokens via Managed Identity:

| Variable Name | Description                                                                                               |
| ------------- | ----------------------------------------------------------------------------------------------------------|
| clientid      | Client id sent to request for a new access tokenOauth token endpoint                                      |
| clientsecret  | Client secret authenticating the new access token and refresh token request from the Oauth token endpoint |
| refresh token | Refresh token returned by the endpoint                                                                    |
| zip-password  | The password of the zip file                                                                              |

# Considerations
Validation of file paths to prevent unsafe zip entry paths and prevention of decompression bombs by bounding memory usage.

# Sanitization and Sample Output
This repository contains only synthetic data, sanitized API endpoints and credentials to simulate the structure and processing requirements of a reporting export.

# Technical decisions
The production workflow used Azure Logic Apps to schedule and orchestrate API requests and data retrieval (see the paragraph below underneath the heading "Logic App"). This github repo combines the functionality into an Azure Function to minimise the number of Azure resources required. 

*** Note: The legal software's standard REST API endpoints provides pre-calculated JSON payloads with hidden calculations. For full visibility of the data and flexibility to write business logic a request is made to the reporting endpoint which returns a JSON pointer containing a temporary pre-signed URL which contains the complete raw .sql dump packaged insided a password protected zip archive.

##### The Logic App Workflow: 
![Azure Data Pipeline Logic App](docs/images/architecture_diagram_logic_app.png)

The Azure Logic App workflow uses a **Recurrence trigger** which executes every 24 hours. It retrieves the OAuth 2.0 credentials, including the client ID, client secret and refresh token, from the Azure Key Vault.

These credentials are used to request a new access token from the API's OAuth token endpoint. The Logic App then sends an authenticated HTTP request to the Legal Reporting API endpoint, including the access token in the Authorization header.

The Reporting API returns a json response containing a download URL for the generated SQL data export. 

The Logic App invokes a Python-based Azure Function to decrypt and extract the password-protected ZIP archive, as this functionality is not natively supported by Logic Apps.

The sql file is downloaded from the provided URL and saved as a blob in Azure Blob Storage.

Azure role-based access control (Azure RBAC) was configured with the role of Storage Blob Data Contributor and Storage Blob Data Reader to the Logic App's managed identity allowing permission to read and write to the required containers in Azure Blob Storage. 



