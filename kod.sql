SELECT 
    database_name AS [Veritabanı],
    backup_finish_date AS [Yedekleme Zamanı],
    CAST(backup_size / 1024 / 1024 AS DECIMAL(10, 2)) AS [Boyut (MB)],
    physical_device_name AS [Dosya Yolu]
FROM msdb.dbo.backupset bs
JOIN msdb.dbo.backupmediafamily bmf ON bs.media_set_id = bmf.media_set_id
WHERE database_name = 'AdventureWorks2022'
ORDER BY backup_finish_date DESC;