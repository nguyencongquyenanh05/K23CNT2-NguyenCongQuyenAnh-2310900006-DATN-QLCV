using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc.ModelBinding.Metadata;

namespace NtuDocumentManagement.Web.Services;

public class VietnameseValidation : IValidationMetadataProvider
{
    public void CreateValidationMetadata(ValidationMetadataProviderContext context)
    {
        foreach (var attribute in context.ValidationMetadata.ValidatorMetadata.OfType<ValidationAttribute>())
        {
            if (attribute.ErrorMessage != null || attribute.ErrorMessageResourceName != null) continue;
            attribute.ErrorMessage = attribute switch { RequiredAttribute => "Trường này là bắt buộc.", StringLengthAttribute s => $"Nhập tối đa {s.MaximumLength} ký tự.", MinLengthAttribute m => $"Nhập tối thiểu {m.Length} ký tự.", RangeAttribute r => $"Giá trị phải từ {r.Minimum} đến {r.Maximum}.", EmailAddressAttribute => "Email không hợp lệ.", _ => "Giá trị không hợp lệ." };
        }
    }
}
