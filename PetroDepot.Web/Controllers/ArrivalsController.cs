
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

public class ArrivalsController(
    IHttpClientFactory httpClientFactory,
    ILogger<ArrivalsController> logger) : Controller
{
    [HttpGet]
    public async Task<IActionResult> Index(
        string? search,
        CancellationToken cancellationToken)
    {
        var model = new ArrivalViewModel
        {
            SearchMessage = search
        };

        try
        {
            var client = httpClientFactory.CreateClient("PetroDepotApi");

            model.Arrivals =
                await client.GetFromJsonAsync<List<ArrivalItemViewModel>>(
                    "api/arrivals",
                    cancellationToken) ?? [];
        }
        catch (HttpRequestException ex)
        {
            logger.LogWarning(ex, "Could not retrieve arrivals.");
            model.Error = "Could not contact the API.";
        }

        return View(model);
    }

    [HttpPost]
    // [ValidateAntiForgeryToken]
    public async Task<IActionResult> Register(
        ArrivalViewModel model,
        CancellationToken cancellationToken)
    {
        try
        {
            var client = httpClientFactory.CreateClient("PetroDepotApi");

            var notification = new
            {
                model.Plate,
                model.DriverName,
                model.Message
            };

            using var response = await client.PostAsJsonAsync(
                "api/arrivals",
                notification,
                cancellationToken);

            response.EnsureSuccessStatusCode();

            return RedirectToAction(nameof(Index));
        }
        catch (HttpRequestException ex)
        {
            logger.LogWarning(ex, "Could not register arrival.");
            model.Error = "Could not contact the API.";
            return View("Index", model);
        }
    }
}
