import pyzipper

with pyzipper.AESZipFile(
    "dummy_database.zip",
    "w",
    compression=pyzipper.ZIP_DEFLATED,
    encryption=pyzipper.WZ_AES,
) as zf:
    zf.setpassword(b"testPassword123!")
    zf.write("dummy_database.sql", arcname="dummy_database.sql")