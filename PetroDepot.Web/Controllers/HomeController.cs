using System.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

public class HomeController(IHttpClientFactory httpClientFactory, ILogger<HomeController> logger) : Controller
{
    public IActionResult Index()
    {
        return View(new HomeViewModel());
    }

    [HttpPost]
    // [ValidateAntiForgeryToken]
    public async Task<IActionResult> CheckApi(CancellationToken cancellationToken)
    {
        var model = new HomeViewModel();

        try
        {
            var client = httpClientFactory.CreateClient("PetroDepotApi");
            using var response = await client.GetAsync("api/status", cancellationToken);
            response.EnsureSuccessStatusCode();

            var status = await response.Content.ReadFromJsonAsync<ApiStatusResponse>(cancellationToken);
            model.ApiMessage = status?.Message ?? "The API responded, but returned no message.";
            model.ApiAvailable = true;
        }
        catch (Exception ex) when (ex is HttpRequestException or TaskCanceledException)
        {
            logger.LogWarning(ex, "Could not reach the PetroDepot API.");
            model.ApiMessage = "The API is currently unavailable. Check that PetroDepot.Api is running.";
            model.ApiAvailable = false;
        }

        return View("Index", model);
    }

    [ResponseCache(Duration = 0, Location = ResponseCacheLocation.None, NoStore = true)]
    public IActionResult Error() => View(new ErrorViewModel
    {
        RequestId = Activity.Current?.Id ?? HttpContext.TraceIdentifier
    });

    [HttpPost]
    // [ValidateAntiForgeryToken]
    public async Task<IActionResult> SearchTrips(
    HomeViewModel model,
    CancellationToken cancellationToken)
    {
        model.PlateSearch = model.PlateSearch?.Trim();

        if (string.IsNullOrWhiteSpace(model.PlateSearch))
        {
            model.SearchError = "Enter a vehicle plate.";
            return View("Index", model);
        }

        try
        {
            var client = httpClientFactory.CreateClient("PetroDepotApi");

            var plate = Uri.EscapeDataString(model.PlateSearch);

            model.Trips =
                await client.GetFromJsonAsync<List<VehicleTripViewModel>>(
                    $"api/trips/search?plate={plate}",
                    cancellationToken) ?? [];
        }
        catch (HttpRequestException)
        {
            model.SearchError = "Could not contact the PetroDepot API.";
        }

        return View("Index", model);
    }
}

public sealed record ApiStatusResponse(string Status, string Message);
