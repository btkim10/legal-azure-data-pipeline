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
Logic App workflow consists of a scheduled trigger that will run nightly that will send a request out to the legal management platform's reporting API endpoint. The client ID and client Secret are stored in an Azure Vault. The logic app is set up with a role S

# Testing and validation

# Technical decisions
Used Logic App to make a request 
# Reproduction instructions
