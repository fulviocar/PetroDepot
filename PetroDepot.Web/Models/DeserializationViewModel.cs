namespace PetroDepot.Web.Models;

public sealed class DeserializationViewModel
{
    public string Json { get; set; } = """
    {
      "DocumentNumber": "DDT-2026-010",
      "Plate": "AB123CD",
      "DriverName": "Mario Rossi",
      "Product": "Diesel",
      "Quantity": 25000
    }
    """;

    public string? Result { get; set; }
    public string? Error { get; set; }
}