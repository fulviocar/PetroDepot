namespace PetroDepot.Web.Models;

public sealed class AuthorizationTestResult
{
    public string TestName { get; set; } = "";

    public string Endpoint { get; set; } = "";

    public int StatusCode { get; set; }

    public string StatusDescription { get; set; } = "";

    public string Response { get; set; } = "";
}

public sealed class AuthorizationLabViewModel
{
    public string Username { get; set; } = "";

    public string Role { get; set; } = "";

    public List<AuthorizationTestResult> Results { get; set; } = [];
}