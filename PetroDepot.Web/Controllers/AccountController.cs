using System.Security.Claims;
using System.Net.Http.Json;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[AllowAnonymous]
public class AccountController(
    IHttpClientFactory httpClientFactory)
    : Controller
{
    [HttpGet]
    public IActionResult Login()
    {
        return View(new ApiLoginViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Login(
        ApiLoginViewModel model,
        CancellationToken cancellationToken)
    {
        if (!ModelState.IsValid)
            return View(model);

        var client =
            httpClientFactory.CreateClient("PetroDepotApi2");

        try
        {
            var response = await client.PostAsJsonAsync(
                "/api/auth/login",
                new
                {
                    model.Username,
                    model.Password
                },
                cancellationToken);

            if (response.StatusCode ==
                System.Net.HttpStatusCode.Unauthorized)
            {
                model.Error = "Invalid username or password.";
                return View(model);
            }

            response.EnsureSuccessStatusCode();

            var login = await response.Content
                .ReadFromJsonAsync<ApiLoginResponse>(
                    cancellationToken: cancellationToken);

            if (login == null ||
                string.IsNullOrWhiteSpace(login.AccessToken) ||
                string.IsNullOrWhiteSpace(login.Username) ||
                string.IsNullOrWhiteSpace(login.Role))
            {
                model.Error = "Invalid authentication response.";
                return View(model);
            }

            // Store the API token server-side.
            await HttpContext.Session.LoadAsync(cancellationToken);

            HttpContext.Session.Clear();

            HttpContext.Session.SetString(
                "ApiAccessToken",
                login.AccessToken);

            // Create the MVC authentication identity.
            var claims = new[]
            {
                new Claim(ClaimTypes.Name, login.Username),
                new Claim(ClaimTypes.Role, login.Role)
            };

            var identity = new ClaimsIdentity(
                claims,
                CookieAuthenticationDefaults.AuthenticationScheme);

            var principal = new ClaimsPrincipal(identity);

            await HttpContext.SignInAsync(
                CookieAuthenticationDefaults.AuthenticationScheme,
                principal,
                new AuthenticationProperties
                {
                    IsPersistent = false,
                    ExpiresUtc = login.ExpiresAt
                });

            return RedirectToAction("Index", "Home");
        }
        catch (HttpRequestException)
        {
            model.Error =
                "PetroDepot API is currently unavailable.";

            return View(model);
        }
        catch (TaskCanceledException)
            when (!cancellationToken.IsCancellationRequested)
        {
            model.Error =
                "The authentication service timed out.";

            return View(model);
        }
    }

    [Authorize]
    [HttpPost]
    [ValidateAntiForgeryToken]
    public async Task<IActionResult> Logout()
    {
        HttpContext.Session.Clear();

        await HttpContext.SignOutAsync(
            CookieAuthenticationDefaults.AuthenticationScheme);

        return RedirectToAction(nameof(Login));
    }

    private sealed class ApiLoginResponse
    {
        public string AccessToken { get; set; } = "";

        public string TokenType { get; set; } = "";

        public DateTimeOffset ExpiresAt { get; set; }

        public string Username { get; set; } = "";

        public string Role { get; set; } = "";
    }
}