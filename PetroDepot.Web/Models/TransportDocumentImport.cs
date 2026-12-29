namespace PetroDepot.Web.Models;

public class TransportDocumentImport
{
    public string DocumentNumber { get; set; } = "";
    public string Plate { get; set; } = "";
    public string DriverName { get; set; } = "";
    public string Product { get; set; } = "";
    public decimal Quantity { get; set; }
}

// A second, unrelated class used only to demonstrate
// that the JSON can request an unexpected CLR type.
public class InternalDepotSettings
{
    public string InternalCode { get; set; } = "";
    public bool MaintenanceMode { get; set; }
}