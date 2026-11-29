using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using NtuDocumentManagement.Application;
using NtuDocumentManagement.Web.Models;
using NtuDocumentManagement.Web.Services;

namespace NtuDocumentManagement.Web.Controllers;

[Authorize]
public class HomeController(IDocumentService documents, ActorAccessor actors) : Controller
{
    public async Task<IActionResult> Index(DocumentFilter filter, CancellationToken ct) { var a = await actors.GetAsync(User); filter.Year ??= DateTime.UtcNow.AddHours(7).Year; return View(new DashboardModel(await documents.DashboardAsync(a, filter, ct), filter, await documents.LookupsAsync(a, ct: ct), a)); }
    [AllowAnonymous] public IActionResult Status(int code) { Response.StatusCode = code; ViewBag.Code = code; return View("Error"); }
    [AllowAnonymous, IgnoreAntiforgeryToken] public IActionResult Error() { Response.StatusCode = 500; ViewBag.Code = 500; return View(); }
}
