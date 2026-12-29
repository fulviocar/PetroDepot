
namespace PetroDepot.Web.Models;

public class DeviceDiagnosticViewModel
{
    public string IpAddress { get; set; } = "";

    public string? Result { get; set; }

    public string? Error { get; set; }
}
