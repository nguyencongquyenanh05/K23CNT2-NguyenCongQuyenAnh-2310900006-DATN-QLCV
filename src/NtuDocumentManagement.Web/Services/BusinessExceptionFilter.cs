using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.Filters;
using NtuDocumentManagement.Domain;

namespace NtuDocumentManagement.Web.Services;

public class BusinessExceptionFilter : IExceptionFilter
{
    public void OnException(ExceptionContext context)
    {
        if (context.Exception is not BusinessException) return;
        context.Result = new ViewResult { ViewName = "~/Views/Account/Denied.cshtml", StatusCode = 403 }; context.ExceptionHandled = true;
    }
}
