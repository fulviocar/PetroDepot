
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class AccessControlController : Controller
{
    // Simulated transport documents
    private static readonly List<AccessDocument> Documents =
    [
        new AccessDocument
        {
            Id = 1,
            DocumentNumber = "DDT-2026-001",
            Plate = "AB123CD",
            DriverName = "Mario Rossi",
            Owner = "DepotOperator",
            Product = "Diesel",
            Status = "Pending"
        },
        new AccessDocument
        {
            Id = 2,
            DocumentNumber = "DDT-2026-002",
            Plate = "EF456GH",
            DriverName = "Luca Bianchi",
            Owner = "AnotherOperator",
            Product = "Petrol",
            Status = "Pending"
        },
        new AccessDocument
        {
            Id = 3,
            DocumentNumber = "DDT-2026-003",
            Plate = "IL789MN",
            DriverName = "Anna Verdi",
            Owner = "DepotOperator",
            Product = "Diesel",
            Status = "Approved"
        }
    ];

    // ==================================================
    // DOCUMENT LIST
    // ==================================================

    public IActionResult Index()
    {
        var currentUser = User.Identity?.Name;

        // Display documents assigned to the current user
        var documents = Documents
            .Where(d => d.Owner == currentUser)
            .ToList();

        return View(documents);
    }

    // ==================================================
    // IDOR DEMONSTRATION
    // ==================================================

    public IActionResult Details(int id)
    {
        // BAD: checks only whether the document exists.
        // It doesn't check whether the current user owns it.

        /*
        var document = Documents.FirstOrDefault(d => d.Id == id);

        if (document == null)
            return NotFound();

        return View(document);
        */

        // GOOD IMPLEMENTATION - COMMENTED OUT
        //
        var document = Documents.FirstOrDefault(
            d => d.Id == id &&
                 d.Owner == User.Identity!.Name);

        if (document == null)
            return NotFound();

        return View(document);
    }

    // ==================================================
    // PRIVILEGE ESCALATION DEMONSTRATION
    // ==================================================

    [HttpPost]
    [ValidateAntiForgeryToken]
    [Authorize(Roles = "Supervisor")]
    public IActionResult Approve(int id)
    {
        // BAD: any authenticated user can approve documents.
        // No supervisor role verification.

        var document = Documents.FirstOrDefault(d => d.Id == id);

        if (document == null)
            return NotFound();

        document.Status = "Approved";

        return RedirectToAction(nameof(Details), new { id });

        // GOOD IMPLEMENTATION - COMMENTED OUT
        //
        // [Authorize(Roles = "Supervisor")]
        //
        // The secure implementation must replace this action.
    }
}
