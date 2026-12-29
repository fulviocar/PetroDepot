
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class DocumentsController : Controller
{
    private readonly string _documentsPath;

    public DocumentsController(IWebHostEnvironment environment)
    {
        _documentsPath = Path.Combine(
            environment.ContentRootPath,
            "Documents");
    }

    // Display available transport documents
    public IActionResult Index()
    {
        var documents = Directory
            .GetFiles(_documentsPath, "*.txt")
            .Select(Path.GetFileName)
            .ToList();

        return View(documents);
    }

    // ==================================================
    // VULNERABLE IMPLEMENTATION
    // ==================================================

    public IActionResult Download(string fileName)
    {
        // BAD: user-controlled filename is directly
        // combined with the document directory.

        /*
        var filePath = Path.Combine(
            _documentsPath,
            fileName);

        if (!System.IO.File.Exists(filePath))
            return NotFound();

        var content = System.IO.File.ReadAllBytes(filePath);

        return File(
            content,
            "text/plain",
            Path.GetFileName(filePath));
        */

        // ==================================================
        // SECURE IMPLEMENTATION - COMMENTED OUT
        // ==================================================
        //
        var fileNameOnly = Path.GetFileName(fileName);

        var filePath = Path.GetFullPath(
            Path.Combine(_documentsPath, fileNameOnly));

        var documentsRoot = Path.GetFullPath(_documentsPath)
            + Path.DirectorySeparatorChar;

        if (!filePath.StartsWith(
                documentsRoot,
                StringComparison.OrdinalIgnoreCase))
        {
            return BadRequest("Invalid document path.");
        }

        if (!System.IO.File.Exists(filePath))
            return NotFound();

        var content = System.IO.File.ReadAllBytes(filePath);

        return File(content, "text/plain", fileNameOnly);
    }
}
