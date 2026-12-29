using Microsoft.AspNetCore.Identity;

namespace PetroDepot.Web.Services;

public sealed class DemoUser
{
    public string Username { get; set; } = "";
    public string PasswordHash { get; set; } = "";
}

public class PasswordDemoService
{
    private readonly PasswordHasher<DemoUser> _hasher = new();

    private readonly Dictionary<string, DemoUser> _users;

    public PasswordDemoService()
    {
        var operator1 = new DemoUser
        {
            Username = "operator1"
        };

        operator1.PasswordHash = _hasher.HashPassword(
            operator1,
            "PetroDepot123!");

        _users = new Dictionary<string, DemoUser>
        {
            [operator1.Username] = operator1
        };
    }

    public bool ValidatePassword(
        string username,
        string password)
    {
        if (!_users.TryGetValue(username, out var user))
            return false;

        var result = _hasher.VerifyHashedPassword(
            user,
            user.PasswordHash,
            password);

        return result != PasswordVerificationResult.Failed;
    }

    public string GetStoredPassword(string username)
    {
        return _users.TryGetValue(username, out var user)
            ? user.PasswordHash
            : "User not found";
    }
}