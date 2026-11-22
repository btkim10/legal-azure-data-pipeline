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

# Implementation
Logic App workflow consists of a scheduled recurrence trigger running nightly. The Oath 2.0 credentials including the client secret, client id and refresh tokens are retrieved from the Azure Vault. The legal reporting API's Oath endpoint sends an access token and refresh token when it receives the authenticated request from the logic app. A new refresh token will be set for the next scheduled trigger.

The logic app retrieves the password protected zip folder from the download URL provided by the Legal Reporting API endpoint and uploads it into a container in Azure Blob storage. 

An Azure function app had to be integrated into the Logic App workflow to decrypt and extract the password protected zip file because Azure Logic App does not provide a native action for this operation. 

Note: the scheduled trigger and zip file retrieval could have been implemented using Azure Function Apps but Azure Logic Apps was chosen because its visual workflow designer is easier to understand and communicate to non technical stakeholders. 

Azure Role Based Access Control is configured to ensure the Logic App's managed identity is granted permission to access the blob storage and containers.

To upload the file into an Azure Blob Storage container, the official azure-storage-blob SDK was used. To install the required package: 
`pip install azure-storage-blob azure-identity`

The storage blob contributor role was assigned to the Azure function app's system defined identity. 

# Testing and validation

# Technical decisions
Used Logic App to make a request 
# Reproduction instructions
