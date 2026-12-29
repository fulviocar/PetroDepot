
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class ExternalDocumentsController(
    IHttpClientFactory httpClientFactory,
    ILogger<ExternalDocumentsController> logger) : Controller
{
    [HttpGet]
    public IActionResult Index()
    {
        return View(new ExternalDocumentViewModel());
    }

    /*
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Fetch(
        ExternalDocumentViewModel model,
        CancellationToken cancellationToken)
    {
        // ==================================================
        // VULNERABLE IMPLEMENTATION
        // ==================================================

        try
        {
            // The server blindly trusts the supplied URL.
            var client = httpClientFactory.CreateClient();

            client.Timeout = TimeSpan.FromSeconds(5);

            var response = await client.GetAsync(
                model.Url,
                cancellationToken);

            response.EnsureSuccessStatusCode();

            model.Content = await response.Content.ReadAsStringAsync(
                cancellationToken);
        }
        catch (Exception ex) when (
            ex is HttpRequestException or
            TaskCanceledException or
            UriFormatException)
        {
            logger.LogWarning(ex, "Document retrieval failed.");

            model.Error = "Unable to retrieve the document.";
        }

        return View("Index", model);

        // ==================================================
        // SECURE IMPLEMENTATION - COMMENTED OUT
        // ==================================================
        //
        // See section 8 for the secure implementation.
    }
    */


    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Fetch(
        ExternalDocumentViewModel model,
        CancellationToken cancellationToken)
    {
        // ==================================================
        // SECURE IMPLEMENTATION
        // ==================================================

        // 1. Validate URL format.
        if (!Uri.TryCreate(
                model.Url,
                UriKind.Absolute,
                out var uri))
        {
            model.Error = "Invalid URL.";
            return View("Index", model);
        }

        // 2. Accept only HTTPS.
        if (uri.Scheme != Uri.UriSchemeHttps)
        {
            model.Error = "Only HTTPS URLs are allowed.";
            return View("Index", model);
        }

        // 3. Allow only the approved logistics provider.
        var allowedHost = "documents.logistics-provider.example";

        if (!string.Equals(
                uri.Host,
                allowedHost,
                StringComparison.OrdinalIgnoreCase))
        {
            model.Error = "Destination host is not authorized.";
            return View("Index", model);
        }

        // 4. Reject non-standard ports and embedded credentials.
        if (uri.Port != 443 ||
            !string.IsNullOrEmpty(uri.UserInfo))
        {
            model.Error = "Invalid destination.";
            return View("Index", model);
        }

        try
        {
            // 5. Disable automatic redirects.
            using var handler = new SocketsHttpHandler
            {
                AllowAutoRedirect = false
            };

            using var client = new HttpClient(handler)
            {
                Timeout = TimeSpan.FromSeconds(5)
            };

            using var response = await client.GetAsync(
                uri,
                HttpCompletionOption.ResponseHeadersRead,
                cancellationToken);

            // Do not follow redirects to another destination.
            if ((int)response.StatusCode is >= 300 and < 400)
            {
                model.Error = "Redirects are not allowed.";
                return View("Index", model);
            }

            response.EnsureSuccessStatusCode();

            // Limit the response size.
            const int maxSize = 1024 * 1024;

            if (response.Content.Headers.ContentLength > maxSize)
            {
                model.Error = "Document exceeds the maximum size.";
                return View("Index", model);
            }

            var bytes = await response.Content.ReadAsByteArrayAsync(
                cancellationToken);

            if (bytes.Length > maxSize)
            {
                model.Error = "Document exceeds the maximum size.";
                return View("Index", model);
            }

            model.Content = System.Text.Encoding.UTF8.GetString(bytes);
        }
        catch (Exception ex) when (
            ex is HttpRequestException or
            TaskCanceledException)
        {
            logger.LogWarning(ex, "Document retrieval failed.");
            model.Error = "Unable to retrieve the document.";
        }

        return View("Index", model);
    }

}
