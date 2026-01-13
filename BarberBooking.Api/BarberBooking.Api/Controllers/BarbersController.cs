using BarberBooking.Api.Data;
using BarberBooking.Api.DTOs;
using BarberBooking.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace BarberBooking.Api.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class BarbersController : ControllerBase
    {
        private readonly AppDbContext _context;

        public BarbersController(AppDbContext context)
        {
            _context = context;
        }

        // GET: api/barbers
        [HttpGet]
        public async Task<ActionResult<IEnumerable<object>>> GetAll()
        {
            // Trả về tất cả barber, đảm bảo không null
            var barbers = await _context.Barbers
                .AsNoTracking()
                .Select(b => new
                {
                    id = b.Id,
                    name = b.Name,
                    imageUrl = b.ImageUrl ?? "", // tránh null
                    rating = b.Rating,
                    barbershopId = b.BarbershopId,
                    specialties = b.Specialties ?? new List<string>()
                })
                .ToListAsync();

            return Ok(barbers);
        }

        // GET: api/barbers/by-shop/{barbershopId}
        [HttpGet("by-shop/{barbershopId}")]
        public async Task<ActionResult<IEnumerable<object>>> GetByShop(string barbershopId)
        {
            var barbers = await _context.Barbers
                .AsNoTracking()
                .Where(b => b.BarbershopId == barbershopId)
                .Select(b => new
                {
                    id = b.Id,
                    name = b.Name,
                    imageUrl = b.ImageUrl ?? "",
                    rating = b.Rating,
                    barbershopId = b.BarbershopId,
                    specialties = b.Specialties ?? new List<string>()
                })
                .ToListAsync();

            if (barbers.Count == 0)
                return Ok(barbers); // kể cả khi rỗng


            return Ok(barbers);
        }

        // GET: api/barbers/shops-with-barbers
        [HttpGet("shops-with-barbers")]
        public async Task<IActionResult> GetShopsWithBarbers()
        {
            var barbers = await _context.Barbers
                .AsNoTracking()
                .GroupBy(b => b.BarbershopId)
                .ToDictionaryAsync(g => g.Key, g => g.Select(b => b.Id).ToList());

            var shops = await _context.Barbershops
                .AsNoTracking()
                .Select(shop => new
                {
                    id = shop.Id,
                    name = shop.Name,
                    address = shop.Address,
                    imageUrl = shop.ImageUrl ?? "",
                    rating = shop.Rating ?? 0,
                    barberIds = barbers.ContainsKey(shop.Id) ? barbers[shop.Id] : new List<string>()
                })
                .ToListAsync();

            return Ok(shops);
        }
        // GET: api/barbers/{barberId}/profile
        // GET: api/barbers/{barberId}/profile
        [HttpGet("{barberId}/profile")]
        public async Task<ActionResult<BarberProfileDto>> GetBarberProfile(string barberId)
        {
            var barber = await _context.Barbers
                .Include(b => b.Barbershop)
                .Include(b => b.User) // ✅ Thêm dòng này
                .AsNoTracking()
                .FirstOrDefaultAsync(b => b.Id == barberId);

            if (barber == null)
                return NotFound("Barber not found");

            var dto = new BarberProfileDto
            {
                Id = barber.Id,
                Name = barber.User?.Name ?? barber.Name, // ✅ Nếu có User thì lấy tên thật
                ImageUrl = barber.ImageUrl,
                Rating = barber.Rating,
                BarbershopId = barber.BarbershopId,
                BarbershopName = barber.Barbershop?.Name,
                Specialties = barber.Specialties
            };

            return Ok(dto);
        }
        // PUT: api/barbers/{barberId}/assign-shop?barbershopId=xxx
        [HttpPut("{barberId}/assign-shop")]
        public async Task<IActionResult> AssignBarberToShop(string barberId, [FromQuery] string barbershopId)
        {
            var barber = await _context.Barbers.FirstOrDefaultAsync(b => b.Id == barberId);
            if (barber == null)
                return NotFound("Barber not found");

            var shop = await _context.Barbershops.FirstOrDefaultAsync(s => s.Id == barbershopId);
            if (shop == null)
                return NotFound("Barbershop not found");

            barber.BarbershopId = barbershopId;
            await _context.SaveChangesAsync();

            return Ok(new
            {
                barber.Id,
                barber.Name,
                barber.BarbershopId,
                BarbershopName = shop.Name
            });
        }


    }
}
