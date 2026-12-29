
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.Data.Sqlite;
using Microsoft.IdentityModel.Tokens;
using PetroDepot.Api.Models;
using PetroDepot.Api.Security;
using System.Security.Claims;
using System.Text;
using System.Threading.RateLimiting;

var builder = WebApplication.CreateBuilder(args);

// Configure SQLite database
var databasePath = Path.Combine(
    builder.Environment.ContentRootPath,
    "petrodepot.db");

var connectionString = new SqliteConnectionStringBuilder
{
    DataSource = databasePath
}.ToString();

builder.Services.AddSingleton(
    new DepotDatabase(connectionString));

/*
builder.Services
    .AddAuthentication("Demo")
    .AddScheme<AuthenticationSchemeOptions, DemoAuthenticationHandler>(
        "Demo", options => { });
*/

var jwtSigningKey =
    builder.Configuration["Jwt:SigningKey"]
    ?? throw new InvalidOperationException(
        "JWT signing key is not configured.");

var jwtIssuer =
    builder.Configuration["Jwt:Issuer"]!;

var jwtAudience =
    builder.Configuration["Jwt:Audience"]!;

var signingKeyBytes =
    Convert.FromBase64String(jwtSigningKey);

if (signingKeyBytes.Length < 32)
{
    throw new InvalidOperationException(
        "JWT signing key must contain at least 256 bits.");
}

builder.Services.AddSingleton<DemoUserStore>();
builder.Services.AddSingleton<JwtTokenService>();

builder.Services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.MapInboundClaims = false;

        options.TokenValidationParameters =
            new TokenValidationParameters
            {
                ValidateIssuer = true,
                ValidIssuer = jwtIssuer,

                ValidateAudience = true,
                ValidAudience = jwtAudience,

                ValidateIssuerSigningKey = true,
                IssuerSigningKey =
                    new SymmetricSecurityKey(signingKeyBytes),

                ValidateLifetime = true,
                ClockSkew = TimeSpan.FromSeconds(30),

                NameClaimType = "name",
                RoleClaimType = "role"
            };
    });

// builder.Services.AddAuthorization();

builder.Services.AddAuthorization(options =>
{
    options.AddPolicy("DepotManagement", policy =>
    {
        policy.RequireAuthenticatedUser();

        policy.RequireRole("Supervisor");

        policy.RequireClaim(
            "department",
            "Management");
    });
});

builder.Services.AddRateLimiter(options =>
{
    options.RejectionStatusCode =
        StatusCodes.Status429TooManyRequests;

    // GLOBAL LIMITER
    // Applies to all endpoints.
    // Authenticated users get independent limits.
    // Anonymous requests are partitioned by IP address.

    options.GlobalLimiter =
        PartitionedRateLimiter.Create<HttpContext, string>(
            context =>
            {
                var username = context.User.Identity?.Name;

                var partitionKey =
                    !string.IsNullOrWhiteSpace(username)
                        ? $"user:{username}"
                        : $"ip:{context.Connection.RemoteIpAddress}";

                return RateLimitPartition.GetFixedWindowLimiter(
                    partitionKey,
                    _ => new FixedWindowRateLimiterOptions
                    {
                        PermitLimit = 120,
                        Window = TimeSpan.FromMinutes(1),
                        QueueLimit = 0,
                        AutoReplenishment = true
                    });
            });

    // LOGIN LIMITER
    // Maximum 5 login requests per IP per minute.

    options.AddPolicy("Login", context =>
    {
        var ip = context.Connection.RemoteIpAddress?.ToString()
                 ?? "unknown";

        return RateLimitPartition.GetFixedWindowLimiter(
            ip,
            _ => new FixedWindowRateLimiterOptions
            {
                PermitLimit = 5,
                Window = TimeSpan.FromMinutes(1),
                QueueLimit = 0,
                AutoReplenishment = true
            });
    });

    // AUTHENTICATED API LIMITER
    // Maximum 10 requests per authenticated user per minute.
    // Intentionally restrictive for our demonstration.

    options.AddPolicy("AuthenticatedApi", context =>
    {
        var username = context.User.Identity?.Name ?? "unknown";

        return RateLimitPartition.GetFixedWindowLimiter(
            username,
            _ => new FixedWindowRateLimiterOptions
            {
                PermitLimit = 10,
                Window = TimeSpan.FromMinutes(1),
                QueueLimit = 0,
                AutoReplenishment = true
            });
    });

    // SENSITIVE OPERATIONS
    // Maximum 5 requests per authenticated user per minute.

    options.AddPolicy("SensitiveOperation", context =>
    {
        var username = context.User.Identity?.Name ?? "unknown";

        return RateLimitPartition.GetFixedWindowLimiter(
            username,
            _ => new FixedWindowRateLimiterOptions
            {
                PermitLimit = 5,
                Window = TimeSpan.FromMinutes(1),
                QueueLimit = 0,
                AutoReplenishment = true
            });
    });

    // CUSTOM REJECTION RESPONSE

    options.OnRejected = async (context, cancellationToken) =>
    {
        context.HttpContext.Response.ContentType =
            "application/json";

        await context.HttpContext.Response.WriteAsJsonAsync(
            new
            {
                Error = "Too many requests.",
                Message = "Please wait before trying again."
            },
            cancellationToken);
    };
});

/*
builder.Services.AddCors(options =>
{
    options.AddPolicy("AllowEverything", policy =>
    {
        policy
            .AllowAnyOrigin()
            .AllowAnyMethod()
            .AllowAnyHeader();
    });
});
*/

var allowedOrigins =
    builder.Configuration
        .GetSection("Cors:AllowedOrigins")
        .Get<string[]>() ?? [];

builder.Services.AddCors(options =>
{
    options.AddPolicy("PetroDepotCors", policy =>
    {
        policy
            .WithOrigins(allowedOrigins)
            .WithMethods("GET", "POST")
            .WithHeaders("Authorization", "Content-Type")
            .SetPreflightMaxAge(TimeSpan.FromMinutes(10));
    });
});

var app = builder.Build();

// app.UseCors("AllowEverything");
app.UseCors("PetroDepotCors");

app.UseAuthentication();

app.UseRateLimiter();

app.UseAuthorization();

// Initialize database and sample data
var database = app.Services.GetRequiredService<DepotDatabase>();
await database.InitializeAsync();

app.UseHttpsRedirection();

// Existing API status endpoint
app.MapGet("/api/status", () =>
    Results.Ok(new
    {
        Status = "OK",
        Message = "PetroDepot API is running."
    }));

// SQL INJECTION LAB
/*
app.MapGet("/api/trips/search",
    async (string plate, DepotDatabase db) =>
    {
        var trips = await db.SearchTripsVulnerableAsync(plate);
        return Results.Ok(trips);
    });
*/

// ======================================================
// SECURE IMPLEMENTATION
// Intentionally commented out for training purposes.
// Replace the vulnerable endpoint with this version
// when demonstrating the remediation.
//
app.MapGet("/api/trips/search",
    async (string plate, DepotDatabase db) =>
{
    var trips = await db.SearchTripsSafeAsync(plate);
    return Results.Ok(trips);
});
// ======================================================


// ======================================================
// XSS LAB - ARRIVAL NOTIFICATIONS
// ======================================================

// VULNERABLE IMPLEMENTATION
app.MapPost("/api/arrivals", async (
    ArrivalNotification notification,
    DepotDatabase db) =>
{
    var id = await db.AddArrivalVulnerableAsync(notification);

    return Results.Ok(new { Id = id });
});

// Retrieve arrival notifications
app.MapGet("/api/arrivals", async (DepotDatabase db) =>
{
    return Results.Ok(await db.GetArrivalsAsync());
});

// ======================================================
// SECURE IMPLEMENTATION
// Intentionally commented out for training.
//
// app.MapPost("/api/arrivals", async (
//     ArrivalNotification notification,
//     DepotDatabase db) =>
// {
//     var id = await db.AddArrivalSafeAsync(notification);
//     return Results.Ok(new { Id = id });
// });
// ======================================================

// Public endpoint
app.MapGet("/api/security/public", () =>
{
    return Results.Ok(new
    {
        Message = "This endpoint is publicly accessible."
    });
});

// Authentication required
/*
app.MapGet("/api/security/authenticated", (ClaimsPrincipal user) =>
{
    return Results.Ok(new
    {
        Message = "Authentication successful.",
        Username = user.Identity?.Name,
        IsAuthenticated = user.Identity?.IsAuthenticated
    });
})
.RequireAuthorization();
*/

app.MapGet("/api/security/authenticated", (
    ClaimsPrincipal user) =>
{
    return Results.Ok(new
    {
        Message = "JWT authentication successful.",
        Username = user.Identity?.Name,
        IsAuthenticated = user.Identity?.IsAuthenticated
    });
})
.RequireAuthorization()
.RequireRateLimiting("AuthenticatedApi");

// Supervisor role required
/*
app.MapGet("/api/security/supervisor", (ClaimsPrincipal user) =>
{
    return Results.Ok(new
    {
        Message = "Welcome, Supervisor.",
        Username = user.Identity?.Name,
        Role = "Supervisor"
    });
})
.RequireAuthorization(policy =>
    policy.RequireRole("Supervisor"));
*/

app.MapGet("/api/security/supervisor", (
    ClaimsPrincipal user) =>
{
    return Results.Ok(new
    {
        Message = "Welcome, Supervisor.",
        Username = user.Identity?.Name
    });
})
.RequireAuthorization(policy =>
    policy.RequireRole("Supervisor"))
.RequireRateLimiting("SensitiveOperation");

app.MapGet("/api/security/me", (
    ClaimsPrincipal user) =>
{
    return Results.Ok(new
    {
        Username = user.Identity?.Name,
        Roles = user.FindAll("role")
            .Select(c => c.Value),
        Subject = user.FindFirst("sub")?.Value
    });
})
.RequireAuthorization()
.RequireRateLimiting("AuthenticatedApi");

/*
app.MapPost("/api/auth/login", (
    LoginRequest request,
    DemoUserStore userStore,
    JwtTokenService tokenService) =>
{
    var user = userStore.ValidateCredentials(
        request.Username,
        request.Password);

    if (user == null)
    {
        return Results.Unauthorized();
    }

    var (token, expiresAt) =
        tokenService.CreateToken(user);

    return Results.Ok(new
    {
        AccessToken = token,
        TokenType = "Bearer",
        ExpiresAt = expiresAt
    });
})
.AllowAnonymous();
*/

app.MapPost("/api/auth/login", (
    LoginRequest request,
    DemoUserStore userStore,
    JwtTokenService tokenService) =>
{
    var user = userStore.ValidateCredentials(
        request.Username,
        request.Password);

    if (user == null)
    {
        return Results.Unauthorized();
    }

    var (token, expiresAt) =
        tokenService.CreateToken(user);

    return Results.Ok(new
    {
        AccessToken = token,
        TokenType = "Bearer",
        ExpiresAt = expiresAt,
        Username = user.Username,
        Role = user.Role
    });
})
.AllowAnonymous()
.RequireRateLimiting("Login");

// CLAIMS-BASED AUTHORIZATION
app.MapGet("/api/security/claims/depot-operations",
    (ClaimsPrincipal user) =>
    {
        return Results.Ok(new
        {
            Message = "Depot Operations access granted.",
            Username = user.Identity?.Name,
            Department = user.FindFirst("department")?.Value
        });
    })
.RequireAuthorization(policy =>
    policy.RequireClaim("department", "DepotOperations"))
.RequireRateLimiting("AuthenticatedApi");


// POLICY-BASED AUTHORIZATION
app.MapGet("/api/security/policy/depot-management",
    (ClaimsPrincipal user) =>
    {
        return Results.Ok(new
        {
            Message = "Depot Management policy satisfied.",
            Username = user.Identity?.Name,
            Role = user.FindFirst("role")?.Value,
            Department = user.FindFirst("department")?.Value
        });
    })
.RequireAuthorization("DepotManagement");

app.Run();
public sealed record VehicleTrip(
    int Id,
    string Plate,
    string DriverName,
    string DocumentNumber,
    string Product);

public sealed class DepotDatabase(string connectionString)
{
    public async Task InitializeAsync()
    {
        await using var connection =
            new SqliteConnection(connectionString);

        await connection.OpenAsync();

        await using var command = connection.CreateCommand();

        command.CommandText = """
            CREATE TABLE IF NOT EXISTS VehicleTrips (
                Id INTEGER PRIMARY KEY,
                Plate TEXT NOT NULL,
                DriverName TEXT NOT NULL,
                DocumentNumber TEXT NOT NULL,
                Product TEXT NOT NULL
            );

            CREATE TABLE IF NOT EXISTS ArrivalNotifications (
                Id INTEGER PRIMARY KEY AUTOINCREMENT,
                Plate TEXT NOT NULL,
                DriverName TEXT NOT NULL,
                Message TEXT NOT NULL,
                ArrivalDate TEXT NOT NULL
            );

            INSERT OR IGNORE INTO VehicleTrips
                (Id, Plate, DriverName, DocumentNumber, Product)
            VALUES
                (1, 'AB123CD', 'Mario Rossi',
                    'DDT-2026-001', 'Diesel'),
                (2, 'EF456GH', 'Luca Bianchi',
                    'DDT-2026-002', 'Petrol'),
                (3, 'IL789MN', 'Anna Verdi',
                    'DDT-2026-003', 'Diesel');
            """;

        await command.ExecuteNonQueryAsync();
    }



    // ================================================
    // SECURE IMPLEMENTATION
    // ================================================

    public async Task<List<VehicleTrip>>
        SearchTripsSafeAsync(string plate)
    {
        var trips = new List<VehicleTrip>();

        await using var connection =
            new SqliteConnection(connectionString);

        await connection.OpenAsync();

        await using var command = connection.CreateCommand();

        command.CommandText = """
            SELECT Id, Plate, DriverName, DocumentNumber, Product
            FROM VehicleTrips
            WHERE Plate = $plate
            """;

        // Parameterized query
        command.Parameters.AddWithValue("$plate", plate);

        await using var reader =
            await command.ExecuteReaderAsync();

        while (await reader.ReadAsync())
        {
            trips.Add(ReadTrip(reader));
        }

        return trips;
    }

    private static VehicleTrip ReadTrip(SqliteDataReader reader)
    {
        return new VehicleTrip(
            reader.GetInt32(0),
            reader.GetString(1),
            reader.GetString(2),
            reader.GetString(3),
            reader.GetString(4));
    }


    public async Task<int> AddArrivalVulnerableAsync(
        ArrivalNotification notification)
    {
        await using var connection =
            new SqliteConnection(connectionString);

        await connection.OpenAsync();

        await using var command = connection.CreateCommand();

        // Parameterized SQL: database-level protection.
        // Notice that this does NOT prevent XSS.
        command.CommandText = """
        INSERT INTO ArrivalNotifications
            (Plate, DriverName, Message, ArrivalDate)
        VALUES
            ($plate, $driver, $message, $date);

        SELECT last_insert_rowid();
        """;

        command.Parameters.AddWithValue("$plate", notification.Plate);
        command.Parameters.AddWithValue("$driver", notification.DriverName);
        command.Parameters.AddWithValue("$message", notification.Message);
        command.Parameters.AddWithValue("$date", DateTime.UtcNow.ToString("O"));

        var result = await command.ExecuteScalarAsync();

        return Convert.ToInt32(result);
    }

    // SECURE ALTERNATIVE
    // The SQL operation is identical because SQL parameterization
    // is already being used. XSS protection must be applied when
    // the data is displayed, not by changing this database method.
    //
    // public async Task<int> AddArrivalSafeAsync(
    //     ArrivalNotification notification)
    // {
    //     return await AddArrivalVulnerableAsync(notification);
    // }

    public async Task<List<ArrivalNotificationView>> GetArrivalsAsync()
    {
        var arrivals = new List<ArrivalNotificationView>();

        await using var connection =
            new SqliteConnection(connectionString);

        await connection.OpenAsync();

        await using var command = connection.CreateCommand();

        command.CommandText = """
        SELECT Id, Plate, DriverName, Message, ArrivalDate
        FROM ArrivalNotifications
        ORDER BY Id DESC
        """;

        await using var reader = await command.ExecuteReaderAsync();

        while (await reader.ReadAsync())
        {
            arrivals.Add(new ArrivalNotificationView(
                reader.GetInt32(0),
                reader.GetString(1),
                reader.GetString(2),
                reader.GetString(3),
                reader.GetString(4)));
        }

        return arrivals;
    }

}
public sealed record ArrivalNotification(
    string Plate,
    string DriverName,
    string Message);

public sealed record ArrivalNotificationView(
    int Id,
    string Plate,
    string DriverName,
    string Message,
    string ArrivalDate);