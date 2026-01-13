// Controllers/ServicesController.cs
using BarberBooking.Api.Models;
using Microsoft.AspNetCore.Mvc;

[ApiController]
[Route("api/[controller]")]
public class ServicesController : ControllerBase
{
    private readonly IServiceRepository _repository;

    public ServicesController(IServiceRepository repository)
    {
        _repository = repository;
    }

    [HttpGet]
    public async Task<ActionResult<List<Service>>> GetServices()
    {
        var services = await _repository.GetAllAsync();
        return Ok(services);
    }

    [HttpGet("{id}")]
    public async Task<ActionResult<Service>> GetService(string id)
    {
        var service = await _repository.GetByIdAsync(id);
        if (service == null) return NotFound();
        return Ok(service);
    }
}
