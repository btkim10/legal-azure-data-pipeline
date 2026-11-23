# Automated SQL reporting data Azure Pipeline
Data pipeline for raw sql file decryption and ingestion into Databricks

Project Overview:
Designing and implementing an automated data engineering pipeline for ingesting and processing data exported as a raw sql file.

Automate the process of extracting a password protected zip folder and store the file in a data lake, reconstruct the tables in a staging database and create a linked service to Databricks for cleaning and preparing data using a Medallion Architecture.

This repository contains only synthetic sanitized legal and financial data to simulate the structure and processing requirements of a reporting export without exposing confidential company data.

# Engineering Problem

The legal management system delivers reporting data as a SQL script containing table definitions and data insertion statements. The problem is that although the SQL file contains structured relational information, it is just a raw static sql file and it cannot be directly queried. 

The system provides REST API endpoints with data accessible in JSON format, however, the data is high level and lacks granular detail. 

Manually downloading and extracting these reports is repetitive and make data ingestion difficult to maintain. 

The objective is to create a repeatable process automating file ingestion/extraction via a scheduled trigger and reconstruct relational tables in an Azure SQL database. The data will then be cleaned and transformed for analysis. 

# Project Deliverable

The primary deliverable is an automated data ingestion and processing pipeline, supported by infrastructure definitions, Python scripts, SQL code, synthetic test data and technical documentation.

# Architecture
![Azure Data Pipeline](docs/images/Data%20Factory%20Pipeline%20Diagram.png)


> [!NOTE]
>
> The production workflow used Azure Logic Apps to schedule and orchestrate API requests and data retrieval (see the paragraph below underneath the heading "Logic App"). For the portfolio implementation, this functionality was moved to Azure Functions to minimise the number of Azure resources required. 

##### Azure Function App

A system-assigned managed identity is enabled on the Function App and granted the appropriate Azure RBAC permissions to access Azure Blob Storage and its containers without requiring storage account keys (roles: Storage Blob Data Contributor and Storage Blob Data Reader were assigned to the Azure Function App's system assigned identity)

Azure Key Vault was used to securely store the external API's OAuth 2.0 client ID, client secret and refresh token. The Function App retrieves these credentials from Key Vault to request a new access token and a new refresh token from the OAuth token endpoint. The access token is then used to authenticate requests to the reporting API, while the replacement refresh token is stored in a Key Vault for subsequent token refresh requests.

The legal reporting endpoint response structure is defined: 

```
{
    "access_token": "eyJ0eXAiOiJKV1Qi...",
    "token_type": "bearer",
    "expires_in": 28800,
    "api_endpoint": "https://<legalplatform>.com/api/",
    "orgkey": "legalfirm",
    "refresh_token": "OWFjYTExZDk1OW..."
}
```

The legal practice management platform (third party api provider) recommends using the api_endpoint returned rather than using the endpoint hard coded in the Azure Function App's environment variables. 

To upload the file into an Azure Blob Storage container, the official azure-storage-blob SDK was used. 
To install the required package: 
`pip install azure-storage-blob azure-identity`

The storage blob contributor role was assigned to the Azure function app's system defined identity. 

##### Logic App workflow

The Azure Logic App workflow uses a **Recurrence trigger** to execute every 24 hours. It retrieves the OAuth 2.0 credentials, including the client ID, client secret and refresh token, from the Azure Key Vault.

These credentials are used to request a new access token from the API's OAuth token endpoint. The Logic App then sends an authenticated HTTP request to the Legal Reporting API endpoint, including the access token in the Authorization header.

The Reporting API returns a json response containing a download URL for the generated SQL data export. 

The Logic App invokes a Python-based Azure Function to decrypt and extract the password-protected ZIP archive, as this functionality is not natively supported by Logic Apps.

The sql file is downloaded from the provided URL and saved as a blob in Azure Blob Storage.

Azure role-based access control (Azure RBAC) was configured, assigning the following roles: Storage Blob Data Contributor and Storage Blob Data Reader to the Logic App's managed identity allowing permission to read and write to the required containers in Azure Blob Storage. 

# Testing and validation

# Technical decisions

Used Logic App to make a request 

# Reproduction instructions
