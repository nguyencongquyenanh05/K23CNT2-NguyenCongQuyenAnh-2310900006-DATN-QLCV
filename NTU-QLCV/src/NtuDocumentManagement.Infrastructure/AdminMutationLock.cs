using System.Data;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Storage;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Infrastructure;

// Serialize account/role administration across instances, including the last-manager check.
internal static class AdminMutationLock
{
    public static async Task AcquireAsync(AppDbContext db, CancellationToken ct)
    {
        await using var command = db.Database.GetDbConnection().CreateCommand();
        command.Transaction = db.Database.CurrentTransaction!.GetDbTransaction();
        command.CommandText = "DECLARE @result int; EXEC @result = sys.sp_getapplock @Resource=@resource, @LockMode='Exclusive', @LockOwner='Transaction', @LockTimeout=15000; SELECT @result;";
        var p = command.CreateParameter(); p.ParameterName="@resource"; p.DbType=DbType.String; p.Value="NTU:Administration"; command.Parameters.Add(p);
        if (Convert.ToInt32(await command.ExecuteScalarAsync(ct)) < 0) throw new BusinessException("Quyền quản trị đang được cập nhật. Vui lòng thử lại sau vài giây.");
    }
}
