namespace PetroDepot.Web.Models;

public sealed class HomeViewModel
{
    public bool? ApiAvailable { get; set; }
    public string? ApiMessage { get; set; }

    public string? PlateSearch { get; set; }

    public string? SearchError { get; set; }

    public List<VehicleTripViewModel> Trips { get; set; } = [];
}

public sealed record VehicleTripViewModel(
    int Id,
    string Plate,
    string DriverName,
    string DocumentNumber,
    string Product);