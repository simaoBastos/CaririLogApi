using Microsoft.AspNetCore.Mvc;
namespace CaririLogApi.Controllers;

[ApiController]
[Route("/")]
public class StatusController : ControllerBase
{
    private readonly IConfiguration _config;
    public StatusController(IConfiguration config)
    {
        _config = config;
    }
    [HttpGet]
    public IActionResult GetStatus()
    {
        // Lê a variável de ambiente 'AMBIENTE'; se não existir, assume 'Desenvolvimento'
        var ambiente = _config["AMBIENTE"] ?? "Desenvolvimento";
        return Ok(new
        {
            sistema = "CaririLog API (.NET 10)",
            status = "Online via Docker",
            ambiente = ambiente,
            servidor = Environment.MachineName
        });
    }
}