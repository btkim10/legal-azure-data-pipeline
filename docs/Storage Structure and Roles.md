Storage Structure and Roles

**Blob Name: asbs**

**Container: asbscontainer**

Name
asbscontainer
Url https://asbs.blob.core.windows.net/asbscontainer
Last modified
09/11/2026, 12:23:03 pm
ETag
0x8DF3E0000079EE9
Lease status
Unlocked
Lease state
Available
Lease duration
-
ENCRYPTION SCOPE
$account-encryption-key
Version-level immutability support
Disabled

**Datalake Name: asdlgen2**

**Container: sql**

- Name

  sql

- Url 

  https://asdlgen2.blob.core.windows.net/sql

- Last modified

  13/11/2026, 5:30:08 pm

- ETag

  0x8DF414F8FD7E4B2

- Lease status

  Unlocked

- Lease state

  Available

- Lease duration

  \-

- ENCRYPTION SCOPE

  $account-encryption-key

- Version-level immutability support

  Disabled



| Storage Account | Associated resource                        | Purpose                                                      |
| --------------- | ------------------------------------------ | ------------------------------------------------------------ |
| `asdb187a6`     | Function App `func-actionstep-zip-extract` | Function deployment storage. Also contains Azure Functions runtime containers. |
| `asdb1baa7`     | Function App `actionstepstagingdb`         | Function deployment storage.                                 |
| `asdb196a2`     | Logic App `ASLA`                           | Likely Logic App runtime storage, including workflow state, queues and Azure Files. |
| `asbs`          | Container for pipeline zip file            | Contains `asbscontainer` for pipeline files, plus separate Logic App runtime resources. |
| `asdlgen2`      | Dedicated Azure Data Lake Gen2             | Contains the `sql` container for pipeline data storage.      |