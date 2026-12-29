using Microsoft.AspNetCore.Authentication.Cookies;
using Microsoft.AspNetCore.DataProtection;
using PetroDepot.Web.Services;

var builder = WebApplication.CreateBuilder(args);

builder.Services.AddScoped<LogisticsProviderService>();
builder.Services.AddSingleton<PasswordDemoService>();

// builder.Services.AddDataProtection();

builder.Services
    .AddDataProtection()
    .SetApplicationName("PetroDepot")
    .PersistKeysToFileSystem(
        new DirectoryInfo("C:\\Users\\fulvi\\Desktop\\2027\\CyberSecurityUmana\\dev\\keymaterials\\petrodepot-keys"));

builder.Services.AddSingleton<SensitiveDataProtectionService>();

builder.Services.AddControllersWithViews();

// The Web application calls the API server-to-server using HttpClient.
builder.Services.AddHttpClient("PetroDepotApi", client =>
{
    var baseAddress = builder.Configuration["ApiSettings:BaseUrl"]
        ?? throw new InvalidOperationException("API base URL is not configured.");

    client.BaseAddress = new Uri(baseAddress);
    client.Timeout = TimeSpan.FromSeconds(5);
});

builder.Services.AddTransient<SessionBearerTokenHandler>();

builder.Services
    .AddHttpClient("PetroDepotApi2", (serviceProvider, client) =>
    {
        var configuration =
            serviceProvider.GetRequiredService<IConfiguration>();

        var baseUrl = configuration["Api:BaseUrl"]
            ?? throw new InvalidOperationException(
                "PetroDepotApi BaseUrl is not configured.");

        client.BaseAddress = new Uri(baseUrl);
        client.Timeout = TimeSpan.FromSeconds(15);
    })
    .AddHttpMessageHandler<SessionBearerTokenHandler>();

/*
builder.Services
    .AddAuthentication(
        CookieAuthenticationDefaults.AuthenticationScheme)
    .AddCookie(options =>
    {
        options.Cookie.Name = "PetroDepot.Auth";

        options.Cookie.HttpOnly = true;

        // VULNERABLE CONFIGURATION
        // options.Cookie.SameSite = SameSiteMode.None;

        // Required when SameSite=None
        options.Cookie.SecurePolicy = CookieSecurePolicy.Always;

        // SECURE ALTERNATIVE
        options.Cookie.SameSite = SameSiteMode.Lax;

        // options.LoginPath = "/CsrfDemo/Index";
    });
*/

builder.Services
    .AddAuthentication(
        CookieAuthenticationDefaults.AuthenticationScheme)
    .AddCookie(options =>
    {
        options.Cookie.Name = "PetroDepot.Auth";
        options.Cookie.HttpOnly = true;
        options.Cookie.SecurePolicy = CookieSecurePolicy.Always;
        options.Cookie.SameSite = SameSiteMode.Lax;

        options.LoginPath = "/Account/Login";
        options.AccessDeniedPath = "/Home/AccessDenied";
    });

builder.Services.AddAuthorization();

builder.Services.AddDistributedMemoryCache();

builder.Services.AddSession(options =>
{
    options.Cookie.Name = "PetroDepot.Session";
    options.Cookie.HttpOnly = true;
    options.Cookie.SecurePolicy = CookieSecurePolicy.Always;
    options.Cookie.SameSite = SameSiteMode.Lax;

    options.IdleTimeout = TimeSpan.FromMinutes(10);
    options.Cookie.IsEssential = true;
});

builder.Services.AddHttpContextAccessor();

var app = builder.Build();

if (!app.Environment.IsDevelopment())
{
    app.UseExceptionHandler("/Home/Error");
    app.UseHsts();
} 
else {
    app.UseDeveloperExceptionPage();
}

// VULNERABLE DEMONSTRATION:
// Detailed exception information exposed in every environment.
// app.UseDeveloperExceptionPage();

app.UseHttpsRedirection();
app.UseStaticFiles();

// HTTP Security Headers
app.Use(async (context, next) =>
{
    context.Response.Headers["X-Content-Type-Options"] = "nosniff";

    context.Response.Headers["Referrer-Policy"] =
        "strict-origin-when-cross-origin";

    context.Response.Headers["Permissions-Policy"] =
        "camera=(), microphone=(), geolocation=()";

    context.Response.Headers["X-Frame-Options"] = "DENY";

    context.Response.Headers["Content-Security-Policy"] =
        "default-src 'self'; " +
        "script-src 'self'; " +
        "style-src 'self'; " +
        "img-src 'self' data:; " +
        "font-src 'self'; " +
        "connect-src 'self'; " +
        "object-src 'none'; " +
        "base-uri 'self'; " +
        "form-action 'self'; " +
        "frame-ancestors 'none'";

    await next();
});

app.UseRouting();

app.UseSession();

app.UseAuthentication();

app.UseAuthorization();

app.MapControllerRoute(
    name: "default",
    pattern: "{controller=Home}/{action=Index}/{id?}");

app.Run();
