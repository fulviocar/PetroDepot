
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using System.Diagnostics;
using System.Net;
using PetroDepot.Web.Models;

namespace PetroDepot.Web.Controllers;

[Authorize]
public class DeviceDiagnosticsController : Controller
{
    public IActionResult Index()
    {
        return View(new DeviceDiagnosticViewModel());
    }


    [HttpPost]
    [ValidateAntiForgeryToken]
    public IActionResult Check(DeviceDiagnosticViewModel model)
    {
        // ==================================================
        // VULNERABLE IMPLEMENTATION
        // ==================================================

        // We use echo only, to demonstrate shell interpretation.
        // The user input is concatenated into a shell command.

        /*
        string command;

        ProcessStartInfo startInfo;

        if (OperatingSystem.IsWindows())
        {
            command = $"echo Device diagnostic: {model.IpAddress}";

            startInfo = new ProcessStartInfo
            {
                FileName = "cmd.exe",
                Arguments = $"/c {command}",
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                CreateNoWindow = true
            };
        }
        else
        {
            command = $"echo Device diagnostic: {model.IpAddress}";

            startInfo = new ProcessStartInfo
            {
                FileName = "/bin/sh",
                Arguments = $"-c \"{command}\"",
                UseShellExecute = false,
                RedirectStandardOutput = true,
                RedirectStandardError = true,
                CreateNoWindow = true
            };
        }

        using var process = Process.Start(startInfo)!;

        model.Result = process.StandardOutput.ReadToEnd();

        process.WaitForExit();
        */

        // ==================================================
        // SECURE IMPLEMENTATION - COMMENTED OUT
        // ==================================================
        //
        if (!IPAddress.TryParse(
                model.IpAddress, out var address))
        {
            model.Error = "Invalid IP address.";
            return View("Index", model);
        }

        var executable = OperatingSystem.IsWindows()
            ? "ping"
            : "ping";

        var secureStartInfo = new ProcessStartInfo
        {
            FileName = executable,
            UseShellExecute = false,
            RedirectStandardOutput = true,
            RedirectStandardError = true,
            CreateNoWindow = true
        };

        secureStartInfo.ArgumentList.Add(
            OperatingSystem.IsWindows() ? "-n" : "-c");

        secureStartInfo.ArgumentList.Add("1");

        secureStartInfo.ArgumentList.Add(address.ToString());

        using var secureProcess = new Process
        {
            StartInfo = secureStartInfo
        };

        secureProcess.Start();

        model.Result =
            secureProcess.StandardOutput.ReadToEnd();

        secureProcess.WaitForExit();

        return View("Index", model);
    }

}
