SELECT r.session_id,
       r.command Comando,
       CONVERT(NUMERIC(10, 2), r.percent_complete) AS 'Porcentaje',
       CONVERT(NUMERIC(10,2), r.total_elapsed_time / 1000.0 / 60.0) AS 'Tiempo transcurrido',
       CONVERT(VARCHAR(20), Dateadd(ms, r.estimated_completion_time, Getdate()),20) AS 'Estimado finalización',
       CONVERT(NUMERIC(10, 2), r.estimated_completion_time/1000.0/60.0) AS 'Minutos pendientes',
       CONVERT(NUMERIC(10,2), r.estimated_completion_time/1000.0/60.0/60.0) AS 'Horas pendientes'
FROM  sys.dm_exec_requests r
--/*
WHERE r.command IN (
         'RESTORE VERIFYON', 'RESTORE DATABASE',
         'BACKUP DATABASE','RESTORE LOG','BACKUP LOG', 
         'RESTORE HEADERON', 'DbccFilesCompact')
--*/

/*
13:00 hrs Proceso: bkp database
         CREATE PROCEDURE dbo.TempGetStateItemExclusive3             @id         tSessionId,             @itemShort  tSessionItemShort OUTPUT,             @locked     bit OUTPUT,             @lockAge    int OUTPUT,             @lockCookie int OUTPUT,             @actionFlags int OUTPUT         AS             DECLARE @textptr AS tTextPtr             DECLARE @length AS int             DECLARE @now AS datetime             DECLARE @nowLocal AS datetime              SET @now = GETUTCDATE()             SET @nowLocal = GETDATE()                          UPDATE [ASPState].dbo.ASPStateTempSessions             SET Expires = DATEADD(n, Timeout, @now),                  LockDate = CASE Locked                     WHEN 0 THEN @now                     ELSE LockDate                     END,                 LockDateLocal = CASE Locked                     WHEN 0 THEN @nowLocal                     ELSE LockDateLocal                     END,                 @lockAge = CASE Locked                     WHEN 0 THEN 0                     ELSE DATEDIFF(second, LockDate, @now)                     END,                 @lockCookie = LockCookie = CASE Locked                     WHEN 0 THEN LockCookie + 1                     ELSE LockCookie                     END,                 @itemShort = CASE Locked                     WHEN 0 THEN SessionItemShort                     ELSE NULL                     END,                 @textptr = CASE Locked                     WHEN 0 THEN TEXTPTR(SessionItemLong)                     ELSE NULL                     END,                 @length = CASE Locked                     WHEN 0 THEN DATALENGTH(SessionItemLong)                     ELSE NULL                     END,                 @locked = Locked,                 Locked = 1,                  /* If the Uninitialized flag (0x1) if it is set,                    remove it and return InitializeItem (0x1) in actionFlags */                 Flags = CASE                     WHEN (Flags & 1) <> 0 THEN (Flags & ~1)                     ELSE Flags                     END,                 @actionFlags = CASE                     WHEN (Flags & 1) <> 0 THEN 1                     ELSE 0                     END             WHERE SessionId = @id             IF @length IS NOT NULL BEGIN                 READTEXT [ASPState].dbo.ASPStateTempSessions.SessionItemLong @textptr 0 @length             END              RETURN 0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   CREATE PROCEDURE pNLS_ConsultaEstadoReniec    AS    Select Activo from EstadoReniec                                                                                                                                                                                                                 
*/



SELECT blocking_session_id, wait_duration_ms, session_id
FROM sys.dm_os_waiting_tasks
WHERE blocking_session_id IS NOT NULL

SELECT t.text
FROM sys.dm_exec_connections c
CROSS APPLY sys.dm_exec_sql_text (c.most_recent_sql_handle) t
WHERE c.session_id = 216


--Sra. MARTHA GUTIERREZ AGUEDO

SELECT * FROM sys.dm_exec_requests WHERE blocking_session_id <> 0;

SELECT session_id, wait_duration_ms, wait_type, blocking_session_id 
FROM sys.dm_os_waiting_tasks WHERE blocking_session_id <> 0



SELECT session_id ,status ,blocking_session_id,
wait_type ,wait_time ,wait_resource ,transaction_id 
FROM sys.dm_exec_requests WHERE status = N'suspended';



  