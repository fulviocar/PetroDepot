using Microsoft.AspNetCore.Identity;
using PetroDepot.Api.Models;

namespace PetroDepot.Api.Security;

public sealed class DemoUserStore
{
    private readonly PasswordHasher<DemoUser> _hasher = new();

    private readonly Dictionary<string, DemoUser> _users;

    public DemoUserStore(IConfiguration configuration)
    {
        _users = new Dictionary<string, DemoUser>(
            StringComparer.OrdinalIgnoreCase);

        AddUser(configuration, "mario.rossi", "Operator");
        AddUser(configuration, "luca.supervisor", "Supervisor");
    }

    private void AddUser(
        IConfiguration configuration,
        string username,
        string role)
    {
        var password = configuration[
            $"DemoUsers:{username}:Password"];

        if (string.IsNullOrWhiteSpace(password))
        {
            throw new InvalidOperationException(
                $"Missing development password for {username}.");
        }

        var user = new DemoUser
        {
            Username = username,
            Role = role
        };

        user.PasswordHash = _hasher.HashPassword(
            user, password);

        _users.Add(username, user);
    }

    public DemoUser? ValidateCredentials(
        string username,
        string password)
    {
        if (!_users.TryGetValue(username, out var user))
            return null;

        var result = _hasher.VerifyHashedPassword(
            user,
            user.PasswordHash,
            password);

        return result == PasswordVerificationResult.Failed
            ? null
            : user;
    }
}