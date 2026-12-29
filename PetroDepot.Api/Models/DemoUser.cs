namespace PetroDepot.Api.Models;

public sealed class DemoUser
{
    public string Username { get; set; } = "";

    public string Role { get; set; } = "";

    public string PasswordHash { get; set; } = "";
}