
namespace PetroDepot.Web.Models;

public class ArrivalViewModel
{
    public string Plate { get; set; } = "";

    public string DriverName { get; set; } = "";

    public string Message { get; set; } = "";

    public string? SearchMessage { get; set; }

    public string? Error { get; set; }

    public List<ArrivalItemViewModel> Arrivals { get; set; } = [];
}

public sealed record ArrivalItemViewModel(
    int Id,
    string Plate,
    string DriverName,
    string Message,
    string ArrivalDate);
