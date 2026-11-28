USE degolddatabas;
GO

CREATE OR ALTER PROC CreateSQLServerlessView_AllRows
    @ViewName NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @statement NVARCHAR(MAX);
    DECLARE @SafeViewName NVARCHAR(128) = QUOTENAME(@ViewName);
    DECLARE @BulkPath NVARCHAR(1000) =
        N'https://rifadatalake2026.dfs.core.windows.net/gold/SalesLT/' + @ViewName + N'/*.parquet';

    SET @statement =
        N'CREATE OR ALTER VIEW ' + @SafeViewName + N' AS
        SELECT *
        FROM OPENROWSET(
            BULK ' + QUOTENAME(@BulkPath, '''') + N',
            FORMAT = ''PARQUET''
        ) AS [result];';

    EXEC sp_executesql @statement;
END;
GO