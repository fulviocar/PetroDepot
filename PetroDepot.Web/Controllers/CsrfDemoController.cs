
using System.Security.Claims;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace PetroDepot.Web.Controllers;

public class CsrfDemoController : Controller
{
    // Simulated valve state
    private static string _valveStatus = "Closed";

    public IActionResult Index()
    {
        ViewBag.ValveStatus = _valveStatus;
        ViewBag.User = User.Identity?.Name;

        return View();
    }

    // Simulated operator login
    [AllowAnonymous]
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Login()
    {
        var claims = new List<Claim>
        {
            new Claim(ClaimTypes.Name, "DepotOperator"),
            new Claim(ClaimTypes.Role, "Operator")
            // new Claim(ClaimTypes.Role, "Supervisor")
        };

        var identity = new ClaimsIdentity(
            claims,
            CookieAuthenticationDefaults.AuthenticationScheme);

        var principal = new ClaimsPrincipal(identity);

        await HttpContext.SignInAsync(
            CookieAuthenticationDefaults.AuthenticationScheme,
            principal);

        return RedirectToAction(nameof(Index));
    }

    // ==================================================
    // VULNERABLE IMPLEMENTATION
    // ==================================================

    [Authorize]
    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult OpenValve(string valveId)
    {
        _valveStatus = "Open";
        return RedirectToAction(nameof(Index));
    }

    // ==================================================
    // SECURE IMPLEMENTATION
    // Uncomment this attribute when fixing the issue.
    //
    // [ValidateAntiForgeryToken]
    //
    // The secure version must replace the vulnerable
    // action, not coexist with it.
    // ==================================================
}
