
using Microsoft.AspNetCore.Mvc;

namespace PetroDepot.Web.Controllers;

public class InternalTestController : Controller
{
    [HttpGet("/internal/depot-status")]
    public IActionResult DepotStatus()
    {
        // Allow access only from the local machine.
        if (HttpContext.Connection.RemoteIpAddress is not { } address ||
            !System.Net.IPAddress.IsLoopback(address))
        {
            return Forbid();
        }

        return Json(new
        {
            Service = "PetroDepot Internal Monitoring",
            Environment = "Development",
            TankLevel = "78%",
            ValveController = "Online",
            Message = "Internal resource successfully accessed."
        });
    }
}
