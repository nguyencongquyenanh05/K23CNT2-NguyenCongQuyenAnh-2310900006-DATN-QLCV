using Microsoft.EntityFrameworkCore;
using NtuDocumentManagement.Infrastructure;

namespace NtuDocumentManagement.Web.Services;

public class SchoolInfo(AppDbContext db)
{
    public async Task<string> NameAsync() => await db.Settings.AsNoTracking().Where(s => s.Key == "SchoolName").Select(s => s.Value).FirstOrDefaultAsync() ?? "Trường Đại học Nguyễn Trãi";
}
