using System.Data;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;
// SQL Server-specific locking stays within Infrastructure. The lock is owned by
// the database transaction, works across application instances, and is released
// automatically on commit/rollback. No process-local semaphore is used.
public static class SqlServerNumberLock
{
    public static async Task AcquireAsync(AppDbContext db, CancellationToken ct)
    {
        await using var command = db.Database.GetDbConnection().CreateCommand();
        command.Transaction = db.Database.CurrentTransaction!.GetDbTransaction();
        command.CommandText = "DECLARE @result int; EXEC @result = sys.sp_getapplock @Resource = @resource, @LockMode = 'Exclusive', @LockOwner = 'Transaction', @LockTimeout = 15000; SELECT @result;";
        var parameter = command.CreateParameter(); parameter.ParameterName = "@resource"; parameter.DbType = DbType.String; parameter.Value = "NTU:DocumentNumberAllocation"; command.Parameters.Add(parameter);
        var result = Convert.ToInt32(await command.ExecuteScalarAsync(ct));
        if (result < 0) throw new BusinessException("Sổ văn bản đang được cấp số. Vui lòng thử lại sau vài giây.");
    }
}
