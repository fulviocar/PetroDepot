using System.Net;
using System.Security.Claims;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class AuthorizationLabController(
    IHttpClientFactory httpClientFactory)
    : Controller
{
    [HttpGet]
    public async Task<IActionResult> Index(
        CancellationToken cancellationToken)
    {
        var model = new AuthorizationLabViewModel
        {
            Username = User.Identity?.Name ?? "Unknown",
            Role = User.FindFirst(ClaimTypes.Role)?.Value ?? "Unknown"
        };

        var client =
            httpClientFactory.CreateClient("PetroDepotApi2");

        await ExecuteTest(
            client,
            model,
            "Claims-based authorization",
            "/api/security/claims/depot-operations",
            cancellationToken);

        await ExecuteTest(
            client,
            model,
            "Role-based authorization",
            "/api/security/supervisor",
            cancellationToken);

        await ExecuteTest(
            client,
            model,
            "Policy-based authorization",
            "/api/security/policy/depot-management",
            cancellationToken);

        await ExecuteTest(
            client,
            model,
            "Existing business endpoint - Trip search",
            "/api/trips/search?plate=AB123CD",
            cancellationToken);

        return View(model);
    }

    private static async Task ExecuteTest(
        HttpClient client,
        AuthorizationLabViewModel model,
        string testName,
        string endpoint,
        CancellationToken cancellationToken)
    {
        try
        {
            using var response = await client.GetAsync(
                endpoint,
                cancellationToken);

            var content = await response.Content.ReadAsStringAsync(
                cancellationToken);

            model.Results.Add(new AuthorizationTestResult
            {
                TestName = testName,
                Endpoint = endpoint,
                StatusCode = (int)response.StatusCode,
                StatusDescription = response.StatusCode.ToString(),
                Response = content
            });
        }
        catch (HttpRequestException)
        {
            model.Results.Add(new AuthorizationTestResult
            {
                TestName = testName,
                Endpoint = endpoint,
                StatusDescription = "Connection error",
                Response = "Unable to communicate with PetroDepot.Api."
            });
        }
        catch (TaskCanceledException)
            when (!cancellationToken.IsCancellationRequested)
        {
            model.Results.Add(new AuthorizationTestResult
            {
                TestName = testName,
                Endpoint = endpoint,
                StatusDescription = "Timeout",
                Response = "The API request timed out."
            });
        }
    }
}