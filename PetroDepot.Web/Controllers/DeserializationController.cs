using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Newtonsoft.Json;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class DeserializationController : Controller
{
    [HttpGet]
    public IActionResult Index()
    {
        return View(new DeserializationViewModel());
    }

    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult Import(DeserializationViewModel model)
    {
        try
        {
            // VULNERABLE: JSON controls the CLR type
            // that Json.NET will instantiate.
            /*
            var settings = new JsonSerializerSettings
            {
                TypeNameHandling = TypeNameHandling.All
            };

            object? imported =
                JsonConvert.DeserializeObject<object>(
                    model.Json, settings);

            model.Result = imported == null
                ? "No object was created."
                : $"Deserialized CLR type: {imported.GetType().FullName}";
            */

            // SECURE ALTERNATIVE:
            // Deserialize into a specific DTO using System.Text.Json.
            var options = new System.Text.Json.JsonSerializerOptions
            {
                UnmappedMemberHandling =
        System.Text.Json.Serialization.JsonUnmappedMemberHandling.Disallow
            };

            var importedDocument =
                System.Text.Json.JsonSerializer.Deserialize<
                    TransportDocumentImport>(model.Json, options);

            if (importedDocument == null)
                throw new System.Text.Json.JsonException("Invalid document.");

            if (string.IsNullOrWhiteSpace(importedDocument.DocumentNumber) ||
                string.IsNullOrWhiteSpace(importedDocument.Plate) ||
                importedDocument.Quantity <= 0)
            {
                throw new System.Text.Json.JsonException(
                    "Document validation failed.");
            }

            model.Result =
                $"Imported document: {importedDocument.DocumentNumber}";
        }
        catch (Exception ex)
        {
            model.Error = ex.Message;
        }

        return View("Index", model);
    }
}