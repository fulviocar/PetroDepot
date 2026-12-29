namespace PetroDepot.Web.Models;

public sealed class PasswordDemoViewModel
{
    public string Username { get; set; } = "operator1";

    public string Password { get; set; } = "";

    public string? Result { get; set; }
}