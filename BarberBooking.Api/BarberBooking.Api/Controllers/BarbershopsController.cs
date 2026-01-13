using BarberBooking.Api.Data;
using BarberBooking.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace BarberBooking.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class BarbershopsController : ControllerBase
    {
        private readonly AppDbContext _context;

        public BarbershopsController(AppDbContext context)
        {
            _context = context;
        }

        [HttpGet]
        public async Task<ActionResult<IEnumerable<Barbershop>>> GetBarbershops()
        {
            var shops = await _context.Barbershops.ToListAsync();
            return Ok(shops);
        }
    }
}
