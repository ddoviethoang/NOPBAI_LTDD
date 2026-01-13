using BarberBooking.Api.Data;
using BarberBooking.Api.DTOs;
using BarberBooking.Api.DTOs.BarberBooking.Api.DTOs;
using BarberBooking.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace BarberBooking.Api.Controllers
{
    [ApiController]
    [Route("api/auth")]
    public class AuthController : ControllerBase
    {
        private readonly AppDbContext _context;

        public AuthController(AppDbContext context)
        {
            _context = context;
        }

        // ================== LOGIN ==================
        [HttpPost("login")]
        public IActionResult Login([FromBody] LoginRequestDto request)
        {
            var user = _context.Users.FirstOrDefault(u =>
                u.Email == request.Email &&
                u.PasswordHash == request.Password
            );

            if (user == null)
                return Unauthorized("Sai email hoặc mật khẩu");

            string? barberId = null;
            string? barbershopId = null;

            // 🔥 CHỈ BARBER MỚI CÓ SHOP
            if (user.Role == "Barber")
            {
                var barber = _context.Barbers
                    .FirstOrDefault(b => b.UserId == user.Id);

                barberId = barber?.Id;
                barbershopId = barber?.BarbershopId;
            }

            return Ok(new
            {
                user.Id,
                user.Email,
                user.Name,
                user.Role,
                barberId,
                barbershopId
            });
        }

        // ================== REGISTER ==================
        [HttpPost("register")]
        public IActionResult Register([FromBody] RegisterRequestDto request)
        {
            if (_context.Users.Any(u => u.Email == request.Email))
                return BadRequest("Email đã tồn tại");

            if (string.IsNullOrEmpty(request.Role))
                return BadRequest("Role is required");

            var user = new User
            {
                Id = Guid.NewGuid().ToString(),
                Email = request.Email,
                PasswordHash = request.Password,
                Name = request.Name,
                Role = request.Role
            };

            _context.Users.Add(user);
            _context.SaveChanges();

            // 🔥 REGISTER BARBER (chưa gán shop hoặc gán sau)
            if (request.Role == "Barber")
            {
                var barber = new Barber
                {
                    Id = Guid.NewGuid().ToString(),
                    Name = request.Name,
                    UserId = user.Id,
                    BarbershopId = null // gán sau
                };

                _context.Barbers.Add(barber);
                _context.SaveChanges();
            }

            // 🔥 REGISTER BARBERSHOP (KHÔNG USERID)
            if (request.Role == "Barbershop")
            {
                var shop = new Barbershop
                {
                    Id = Guid.NewGuid().ToString(),
                    Name = request.Name
                };

                _context.Barbershops.Add(shop);
                _context.SaveChanges();
            }

            return Ok(new
            {
                user.Id,
                user.Email,
                user.Name,
                user.Role
            });
        }
    }
}
