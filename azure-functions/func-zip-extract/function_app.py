import azure.functions as func
import logging
import os
import io
import pyzipper
import requests
import json
from pathlib import PurePosixPath
from azure.keyvault.secrets import SecretClient
from azure.identity import DefaultAzureCredential
from azure.storage.blob import BlobServiceClient

app = func.FunctionApp(http_auth_level=func.AuthLevel.FUNCTION)

@app.route(route="import_zip")
def import_zip(req: func.HttpRequest) -> func.HttpResponse:
        
    logging.info("Getting the zip file")
    # Get the zip file from the API
    try:
        vault_url = os.environ["KEY_VAULT_URL"]

    # Retrieve credentials from Azure Key Vault:
        credential = DefaultAzureCredential()
        client = SecretClient(vault_url=vault_url, credential=credential)

        client_secret = client.get_secret("clientsecret")
        client_id = client.get_secret("clientid")
        refresh_token = client.get_secret("refreshtoken")

    #refresh token 
        refresh_token_url = "https://api.example.com/api/oauth/token"
        redirect_uri = os.environ.get("REDIRECT_URI")

    # retrieve new access token using refresh token:
        refresh_token_payload = {
            "grant_type": "refresh_token",
            "client_id": client_id.value,
            "client_secret": client_secret.value,
            "refresh_token": refresh_token.value,
            "redirect_uri": redirect_uri
        }

        token_response = requests.post(refresh_token_url, data=refresh_token_payload, 
        timeout = 30)

    # error handling for token response
        token_response.raise_for_status()
        token_data = token_response.json()

        access_token = token_data["access_token"]
        new_refresh_token = token_data["refresh_token"]

    # Save new refresh token in Azure Key Vault:
        client.set_secret(
            "refreshtoken",
            new_refresh_token
        )

        base_url = token_data["api_endpoint"].rstrip("/")
        reporting_url = f"{base_url}/reports"

        res = requests.get(
            reporting_url,
            headers={
                "Authorization": f"Bearer {access_token}",
                "Accept": "application/vnd.api+json"
            },
            timeout=60
        )
    # error handling for reporting response
        res.raise_for_status()
        download_url = res.json()["dataExporterReportUrl"]

        logging.info("Download URL: %s", download_url)

        # Download the ZIP file
        zip_response = requests.get(download_url, timeout=120)
    # error handling for downloading the zip file
        zip_response.raise_for_status()

    # Connect to Azure Blob Storage
        storage_account = os.environ["STORAGE_ACCOUNT_NAME"]
        container_name = os.environ["BLOB_CONTAINER_NAME"]
        zip_filename = os.environ["ZIP_FILE_NAME"]

        blob_service_client = BlobServiceClient(
            account_url=f"https://{storage_account}.blob.core.windows.net",
            credential=credential
        )

        blob_client = blob_service_client.get_blob_client(
            container=container_name,
            blob=zip_filename
        )

        # Upload the encrypted ZIP without decrypting it
        blob_client.upload_blob(
            zip_response.content,
            overwrite=True
        )
        return func.HttpResponse(
            json.dumps({
                "status": "success",
                "message": "Encrypted ZIP uploaded successfully"
            }),
            status_code=200,
            mimetype="application/json"
        )
            
    except Exception:
        logging.info("Failed to import ZIP")
        return func.HttpResponse("something went wrong", status_code=500)

@app.route(route="decrypt_zip")
def decrypt_zip(req: func.HttpRequest) -> func.HttpResponse:

    logging.info("Starting ZIP extraction.")

    try:
        storage_account = os.environ["STORAGE_ACCOUNT_NAME"]
        container_name = os.environ["BLOB_CONTAINER_NAME"]
        zip_filename = os.environ["ZIP_FILE_NAME"]
        vault_url = os.environ["KEY_VAULT_URL"]

        account_url = (
            f"https://{storage_account}.blob.core.windows.net"
        )

        credential = DefaultAzureCredential()

        blob_service_client = BlobServiceClient(
            account_url=account_url,
            credential=credential
        )

        blob_client = blob_service_client.get_blob_client(
            container=container_name,
            blob=zip_filename
        )
        # Retrieve zip password from Azure Key Vault:
        client = SecretClient(vault_url=vault_url, credential=credential)
        zip_password = client.get_secret("zip-password").value

        # Check ZIP file
        properties = blob_client.get_blob_properties()

        logging.info(
            "ZIP file found. Size: %s bytes",
            properties.size
        )

        # Download ZIP into memory
        zip_data = blob_client.download_blob().readall()

        extracted_count = 0
        total_extracted = 0
        max_file_size = 250 * 1024 * 1024
        max_total_size = 500 * 1024 * 1024

        # Open encrypted ZIP
        with pyzipper.AESZipFile(io.BytesIO(zip_data)) as zip_file:

            zip_file.setpassword(zip_password.encode("utf-8"))

            for file_info in zip_file.infolist():

                if file_info.is_dir():
                    continue

                # Validate file paths
                path = PurePosixPath(file_info.filename)

                if (
                    path.is_absolute()
                    or ".." in path.parts
                    or "\\" in file_info.filename
                    or ":" in file_info.filename
                ):
                    raise ValueError("Unsafe ZIP entry path")

                if file_info.file_size > max_file_size:
                    raise ValueError("ZIP entry exceeds size limit")

                if total_extracted + file_info.file_size > max_total_size:
                    raise ValueError("ZIP exceeds extraction size limit")

                # Decrypt and extract file
                file_content = zip_file.read(file_info)

                total_extracted += len(file_content)

                # Upload extracted file
                output_blob_name = (
                    f"extracted/{path.as_posix()}"
                )

                output_blob_client = (
                    blob_service_client.get_blob_client(
                        container=container_name,
                        blob=output_blob_name
                    )
                )

                output_blob_client.upload_blob(
                    file_content,
                    overwrite=True
                )

                extracted_count += 1

                logging.info(
                    "Extracted file: %s",
                    output_blob_name
                )

        return func.HttpResponse(
            json.dumps({
                "status": "success",
                "files_extracted": extracted_count
            }),
            status_code=200,
            mimetype="application/json"
        )

    except Exception:

        logging.exception(
            "Failed to decrypt or extract ZIP."
        )
        return func.HttpResponse(
            json.dumps({
                "status": "error",
                "message": "Failed to decrypt or extract ZIP."
            }),
            status_code=500,
            mimetype="application/json"
        )
