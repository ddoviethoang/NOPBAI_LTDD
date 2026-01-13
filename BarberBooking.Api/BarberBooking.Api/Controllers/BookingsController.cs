using BarberBooking.Api.Data;
using BarberBooking.Api.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace BarberBooking.Api.Controllers
{
    [ApiController]
    [Route("api/bookings")]
    public class BookingsController : ControllerBase
    {
        private readonly AppDbContext _context;

        public BookingsController(AppDbContext context)
        {
            _context = context;
        }

        // ===== GET: api/bookings/by-user/{userId} =====
        [HttpGet("by-user/{userId}")]
        public IActionResult GetBookingsByUser(string userId)
        {
            var bookings = _context.Bookings
                .Include(b => b.User)
                .Include(b => b.Barber)
                .Include(b => b.Service)
                .Include(b => b.Barbershop)
                .Where(b => b.UserId == userId)
                .OrderBy(b => b.BookingTime)
                .Select(b => new
                {
                    b.Id,
                    b.UserId,
                    UserName = b.User.Name,      // ✅ sửa từ HoVaTen
                    b.BarberId,
                    BarberName = b.Barber.Name,
                    b.ServiceId,
                    ServiceName = b.Service.Name,
                    b.BarbershopId,
                    BarbershopName = b.Barbershop.Name,
                    b.BookingTime,
                    b.Status,
                    b.AiHairstyleSuggestion
                })
                .ToList();

            return Ok(bookings);
        }

        // ===== GET: api/bookings/by-barber/{barberId} =====
        [HttpGet("by-barber/{barberId}")]
        public IActionResult GetBookingsByBarber(string barberId)
        {
            var bookings = _context.Bookings
                .Include(b => b.User)
                .Include(b => b.Barber)
                .Include(b => b.Service)
                .Include(b => b.Barbershop)
                .Where(b => b.BarberId == barberId)
                .OrderBy(b => b.BookingTime)
                .Select(b => new
                {
                    b.Id,
                    b.UserId,
                    UserName = b.User.Name,      // ✅ sửa từ HoVaTen
                    b.BarberId,
                    BarberName = b.Barber.Name,
                    b.ServiceId,
                    ServiceName = b.Service.Name,
                    b.BarbershopId,
                    BarbershopName = b.Barbershop.Name,
                    b.BookingTime,
                    b.Status,
                    b.AiHairstyleSuggestion
                })
                .ToList();

            return Ok(bookings);
        }

        // ===== POST: api/bookings =====
        [HttpPost]
        public IActionResult CreateBooking([FromBody] Booking booking)
        {
            booking.Id ??= Guid.NewGuid().ToString();
            booking.Status ??= "pending";

            _context.Bookings.Add(booking);
            _context.SaveChanges();

            var fullBooking = _context.Bookings
                .Include(b => b.User)
                .Include(b => b.Barber)
                .Include(b => b.Service)
                .Include(b => b.Barbershop)
                .FirstOrDefault(b => b.Id == booking.Id);

            if (fullBooking == null) return NotFound("Booking not found after creation");

            return Ok(new
            {
                fullBooking.Id,
                fullBooking.UserId,
                UserName = fullBooking.User.Name, // ✅ sửa từ HoVaTen
                fullBooking.BarberId,
                BarberName = fullBooking.Barber.Name,
                fullBooking.ServiceId,
                ServiceName = fullBooking.Service.Name,
                fullBooking.BarbershopId,
                BarbershopName = fullBooking.Barbershop.Name,
                fullBooking.BookingTime,
                fullBooking.Status,
                fullBooking.AiHairstyleSuggestion
            });
        }

        // ===== PUT: api/bookings/{id}/confirm =====
        [HttpPut("{id}/confirm")]
        public IActionResult ConfirmBooking(string id, [FromQuery] string actorId, [FromQuery] string role)
        {
            var booking = _context.Bookings.FirstOrDefault(b => b.Id == id);
            if (booking == null) return NotFound();

            if (role == "Barber" && booking.BarberId != actorId)
                return Forbid();

            if (role == "User" && booking.UserId != actorId)
                return Forbid();

            booking.Status = "confirmed";
            _context.SaveChanges();

            return Ok(booking);
        }

        // ===== PUT: api/bookings/{id}/cancel =====
        [HttpPut("{id}/cancel")]
        public IActionResult CancelBooking(string id, [FromQuery] string actorId, [FromQuery] string role)
        {
            var booking = _context.Bookings.FirstOrDefault(b => b.Id == id);
            if (booking == null) return NotFound();

            if (role == "User" && booking.UserId != actorId)
                return Forbid();
            if (role == "Barber" && booking.BarberId != actorId)
                return Forbid();

            booking.Status = "cancelled";
            _context.SaveChanges();

            return Ok(booking);
        }

        // ===== DELETE: api/bookings/{id} =====
        [HttpDelete("{id}")]
        public IActionResult DeleteBooking(string id)
        {
            var booking = _context.Bookings.FirstOrDefault(b => b.Id == id);
            if (booking == null)
                return NotFound("Booking not exist");

            if (booking.Status != "cancelled")
                return BadRequest($"Booking status = {booking.Status}, must be cancelled");

            _context.Bookings.Remove(booking);
            _context.SaveChanges();

            return NoContent();
        }
    }
}
