namespace PetroDepot.Web.Services;

public class LogisticsProviderService
{
    // VULNERABLE: Credentials embedded in source code.

    private const string ApiUsername = "petrodepot_admin";

    private const string ApiPassword = "PetroDepot-Secret-2026";

    private const string ApiKey =
        "PD-API-KEY-DEMO-123456789";

    public string GetConfiguration()
    {
        return
            $"Username: {ApiUsername}\n" +
            $"Password: {ApiPassword}\n" +
            $"API Key: {ApiKey}";
    }

    /*
    // SECURE ALTERNATIVE:
    // Read secrets from IConfiguration, backed by
    // environment variables or a secrets manager.

    private readonly IConfiguration _configuration;

    public LogisticsProviderService(IConfiguration configuration)
    {
        _configuration = configuration;
    }

    public string GetConfiguration()
    {
        return "Logistics provider configuration loaded.";
    }
    */
}