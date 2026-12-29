
namespace PetroDepot.Web.Models;

public sealed class AccessDocument
{
    public int Id { get; set; }

    public string DocumentNumber { get; set; } = "";

    public string Plate { get; set; } = "";

    public string DriverName { get; set; } = "";

    public string Owner { get; set; } = "";

    public string Product { get; set; } = "";

    public string Status { get; set; } = "Pending";
}
