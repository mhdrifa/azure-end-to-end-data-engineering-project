IF EXISTS (
    SELECT * FROM sys.database_scoped_credentials
    WHERE name = 'https://rifadatalake2026.dfs.core.windows.net/gold/SalesLT/SalesOrderHeader/'
)
    DROP DATABASE SCOPED CREDENTIAL [https://rifadatalake2026.dfs.core.windows.net/gold/SalesLT/SalesOrderHeader/];

CREATE DATABASE SCOPED CREDENTIAL [https://rifadatalake2026.dfs.core.windows.net/gold/SalesLT/SalesOrderHeader/]
WITH IDENTITY = 'SHARED ACCESS SIGNATURE',
SECRET = 'sv=2026-02-06&ss=bfqt&srt=co&sp=rwdlacupxyx&se=2026-11-29T00:57:38Z&st=2026-11-28T16:42:38Z&spr=https&sig=hwEqPU3sPREVH50VaVhvhzmRQMK32K25GZZMeGOHLDuI%3D';


SELECT TOP 10 * FROM dbo.SalesOrderHeader;