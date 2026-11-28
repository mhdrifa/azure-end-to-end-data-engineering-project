SELECT name, credential_identity
FROM sys.database_scoped_credentials
WHERE name LIKE '%SalesOrderHeader%';