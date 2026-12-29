using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Services;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class SensitiveDataController(
    LogisticsProviderService logisticsProviderService,
    IConfiguration configuration)
    : Controller
{
    [HttpGet]
    public IActionResult Index()
    {
        return View();
    }

    [HttpGet]
    public IActionResult ExposeCredentials()
    {
        // VULNERABLE: Returns credentials to the browser.
        return Content(
            logisticsProviderService.GetConfiguration(),
            "text/plain");
    }

    [HttpGet]
    public IActionResult ExposeConnectionString()
    {
        // VULNERABLE:
        // Returns a database connection string to the client.

        var connectionString =
            configuration.GetConnectionString("PetroDepot");

        return Content(
            connectionString ?? "Not configured",
            "text/plain");
    }

    /*
    [HttpGet]
    public IActionResult ExposeDriverData()
    {
        // VULNERABLE:
        // Returns unnecessary personal information.

        var driver = new DriverRecord
        {
            Plate = "AB123CD",
            DriverName = "Mario Rossi",
            PhoneNumber = "+39 333 1234567",
            Email = "mario.rossi@example.test",
            HomeAddress = "Via Roma 10, Milano",
            TaxCode = "RSSMRA80A01F205X",
            DrivingLicenceNumber = "MI1234567",
            DocumentNumber = "DDT-2026-001"
        };

        return Json(driver);
    }
    */

    [HttpGet]
    public IActionResult ExposeDriverData()
    {
        var driver = new DriverRecord
        {
            Plate = "AB123CD",
            DriverName = "Mario Rossi",
            PhoneNumber = "+39 333 1234567",
            Email = "mario.rossi@example.test",
            HomeAddress = "Via Roma 10, Milano",
            TaxCode = "RSSMRA80A01F205X",
            DrivingLicenceNumber = "MI1234567",
            DocumentNumber = "DDT-2026-001"
        };

        var result = new DriverArrivalViewModel(
            driver.Plate,
            driver.DriverName,
            driver.DocumentNumber);

        return Json(result);
    }
}

public sealed class DriverRecord
{
    public string Plate { get; set; } = "";
    public string DriverName { get; set; } = "";
    public string PhoneNumber { get; set; } = "";
    public string Email { get; set; } = "";
    public string HomeAddress { get; set; } = "";
    public string TaxCode { get; set; } = "";
    public string DrivingLicenceNumber { get; set; } = "";
    public string DocumentNumber { get; set; } = "";
}