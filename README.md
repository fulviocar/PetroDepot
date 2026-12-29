# PetroDepot

Minimal .NET 10 solution for the Cybersecurity for Developers training.

## Projects
- `PetroDepot.Web`: ASP.NET Core MVC application.
- `PetroDepot.Api`: ASP.NET Core Minimal Web API.

## Run
Use two terminals from the solution directory:

```bash
dotnet run --project PetroDepot.Api
```

```bash
dotnet run --project PetroDepot.Web
```

Open `https://localhost:7000` and select **Check Web API connection**.
The Web project calls `https://localhost:7001/api/status` using a named `HttpClient`.

If you change the API URL or ports, update `ApiSettings:BaseUrl` in `PetroDepot.Web/appsettings.json` and the API launch profile accordingly.

This is a deliberately small training baseline. It does not connect to real depot systems, cameras, valves, or field instrumentation.
