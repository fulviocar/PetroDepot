using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;
using PetroDepot.Web.Services;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class CryptographyController(
    PasswordDemoService passwordService,
    SensitiveDataProtectionService dataProtectionService)
    : Controller
{
    private readonly SensitiveDataProtectionService _dataProtection = dataProtectionService;

    [HttpGet]
    public IActionResult Index()
    {
        return View(new PasswordDemoViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult CheckPassword(PasswordDemoViewModel model)
    {
        var valid = passwordService.ValidatePassword(
            model.Username,
            model.Password);

        model.Result = valid
            ? "Authentication successful."
            : "Invalid credentials.";

        return View("Index", model);
    }

    [HttpGet]
    public IActionResult ExposeStoredPassword()
    {
        return Content(
            passwordService.GetStoredPassword("operator1"),
            "text/plain");
    }

    [HttpGet]
    public IActionResult EncryptionDemo()
    {
        const string taxCode = "RSSMRA80A01F205X";

        var encrypted = _dataProtection.Protect(taxCode);
        var decrypted = _dataProtection.Unprotect(encrypted);

        return Json(new
        {
            OriginalValue = taxCode,
            ProtectedValue = encrypted,
            RecoveredValue = decrypted
        });
    }
}