using Microsoft.AspNetCore.DataProtection;

namespace PetroDepot.Web.Services;

public class SensitiveDataProtectionService
{
    private readonly IDataProtector _protector;

    public SensitiveDataProtectionService(
        IDataProtectionProvider provider)
    {
        _protector = provider.CreateProtector(
            "PetroDepot.DriverSensitiveData.v1");
    }

    public string Protect(string value)
    {
        return _protector.Protect(value);
    }

    public string Unprotect(string protectedValue)
    {
        return _protector.Unprotect(protectedValue);
    }
}