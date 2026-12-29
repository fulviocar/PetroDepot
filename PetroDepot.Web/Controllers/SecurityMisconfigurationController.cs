using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class SecurityMisconfigurationController : Controller
{
    [HttpGet]
    public IActionResult Index()
    {
        return View();
    }

    [HttpGet]
    public IActionResult TriggerError()
    {
        // Deliberately generates an exception.
        throw new InvalidOperationException(
            "Database connection failed. " +
            "Server: petrodb.internal.local; " +
            "Database: PetroDepotProduction");
    }

    /*
    [HttpGet]
    public IActionResult Configuration()
    {
        // VULNERABLE:
        // Exposes internal application configuration.

        var configuration = HttpContext.RequestServices
            .GetRequiredService<IConfiguration>();

        return Json(new
        {
            Environment = Environment.GetEnvironmentVariable(
                "ASPNETCORE_ENVIRONMENT"),

            ConnectionString =
                configuration.GetConnectionString("DefaultConnection"),

            InternalApiUrl =
                configuration["InternalApi:BaseUrl"]
        });
    }
    */

    [HttpGet]
    public IActionResult Configuration()
    {
        return Json(new
        {
            Application = "PetroDepot",
            Status = "Operational"
        });
    }

}