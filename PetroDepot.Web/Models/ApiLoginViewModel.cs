using System.ComponentModel.DataAnnotations;

namespace PetroDepot.Web.Models;

public sealed class ApiLoginViewModel
{
    [Required]
    public string Username { get; set; } = "";

    [Required]
    [DataType(DataType.Password)]
    public string Password { get; set; } = "";

    public string? Error { get; set; }
}